-- WRP Builder prototype 0.1 — client (StarterPlayerScripts.WRP_BuildClient, LocalScript)
-- Children: BuildCamera, BuildUI (ModuleScripts).
-- B or the "Bangun" button switches between walking and build mode. In build mode:
--   1 Taruh (place from the catalog)   2 Pindah (move)   3 Hapus (delete own objects)   4 Tebang (fell nature)
--   R rotate 15°, X cancel, WASD/arrows pan, Q/E orbit, wheel zoom, right-drag orbit, middle-drag pan.
-- The server checks every action; this script only shows previews.
-- Status: PROPOSED (2026-12-14).

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")

local player = Players.LocalPlayer
local Build = RS:WaitForChild("WRP_Build")
local Config = require(Build:WaitForChild("BuildConfig"))
local Rules = require(Build:WaitForChild("BuildRules"))
local Request = Build:WaitForChild("BuildRequest")
local Focus = Build:WaitForChild("BuildFocus")
local Catalog = Build:WaitForChild("Catalog")
local CameraMod = require(script:WaitForChild("BuildCamera"))
local UIMod = require(script:WaitForChild("BuildUI"))

local World = workspace:WaitForChild("WRP_World")
local Built = World:WaitForChild("PlayerBuilt")
local Placed = Built:WaitForChild("Objects")
local Natural = World:WaitForChild("WorldEnvironment"):WaitForChild("Vegetation"):WaitForChild("NaturalOnLand")

local Z = Config.StartZone
local cam = CameraMod.new(Config.Camera, { x0 = Z.x0 - 120, x1 = Z.x1 + 120, z0 = Z.z0 - 120, z1 = Z.z1 + 60 })
local ui = UIMod.new(Config, player:WaitForChild("PlayerGui"))

local DEBUG = false -- true: print build events to the Output window while testing
local function log(...)
	if DEBUG then
		print("[WRP_Build]", ...)
	end
end

---------------------------------------------------------------------------------------------
-- Input actions (keyboard and gamepad); mouse and touch gestures are read in BuildCamera
---------------------------------------------------------------------------------------------
local function make(class: string, props, parent: Instance)
	local o = Instance.new(class)
	for k, v in props do
		o[k] = v
	end
	o.Parent = parent
	return o
end

local always = make("InputContext", { Name = "WRP_BuildToggle", Priority = 1, Sink = false, Enabled = true }, script)
local toggleAction = make("InputAction", { Name = "ToggleBuild", Type = Enum.InputActionType.Bool }, always)
make("InputBinding", { KeyCode = Enum.KeyCode.B }, toggleAction)
make("InputBinding", { KeyCode = Enum.KeyCode.ButtonY }, toggleAction)

local ctx = make("InputContext", { Name = "WRP_Build", Priority = 2, Sink = true, Enabled = false }, script)
local panAction = make("InputAction", { Name = "Pan", Type = Enum.InputActionType.Direction2D }, ctx)
make("InputBinding", { Up = Enum.KeyCode.W, Down = Enum.KeyCode.S, Left = Enum.KeyCode.A, Right = Enum.KeyCode.D }, panAction)
make("InputBinding", { Up = Enum.KeyCode.Up, Down = Enum.KeyCode.Down, Left = Enum.KeyCode.Left, Right = Enum.KeyCode.Right }, panAction)
make("InputBinding", { KeyCode = Enum.KeyCode.Thumbstick1 }, panAction)
local orbitAction = make("InputAction", { Name = "Orbit", Type = Enum.InputActionType.Direction1D }, ctx)
make("InputBinding", { Up = Enum.KeyCode.Q, Down = Enum.KeyCode.E }, orbitAction)
make("InputBinding", { Up = Enum.KeyCode.ButtonL1, Down = Enum.KeyCode.ButtonR1 }, orbitAction)
local rotateAction = make("InputAction", { Name = "Rotate", Type = Enum.InputActionType.Bool }, ctx)
make("InputBinding", { KeyCode = Enum.KeyCode.R }, rotateAction)
local cancelAction = make("InputAction", { Name = "Cancel", Type = Enum.InputActionType.Bool }, ctx)
make("InputBinding", { KeyCode = Enum.KeyCode.X }, cancelAction)
make("InputBinding", { KeyCode = Enum.KeyCode.ButtonB }, cancelAction)
local modeKeys = { place = Enum.KeyCode.One, move = Enum.KeyCode.Two, delete = Enum.KeyCode.Three, fell = Enum.KeyCode.Four }
local modeActions = {}
for mode, key in modeKeys do
	local a = make("InputAction", { Name = "Mode_" .. mode, Type = Enum.InputActionType.Bool }, ctx)
	make("InputBinding", { KeyCode = key }, a)
	modeActions[mode] = a
end

---------------------------------------------------------------------------------------------
-- State
---------------------------------------------------------------------------------------------
local S = {
	on = false,
	mode = "place",
	category = Config.Categories[1].id,
	item = nil :: string?,
	yaw = 0,
	scale = 1,
	random = true,
	ghost = nil :: Model?,
	ghostHL = nil :: Highlight?,
	ghostId = nil :: string?,
	carrying = nil :: Model?, -- move mode: the object being moved
	hover = nil :: Model?,
	hoverKind = nil :: string?,
	busy = false,
	pointer = nil :: Vector2?, -- last pointer position (mouse or tap), viewport space
	naturals = {} :: { Model },
}

local terrainParams = RaycastParams.new()
terrainParams.FilterType = Enum.RaycastFilterType.Include
terrainParams.FilterDescendantsInstances = { workspace.Terrain }
terrainParams.IgnoreWater = false

local pickParams = RaycastParams.new()
pickParams.FilterType = Enum.RaycastFilterType.Exclude

local hoverHL = make("Highlight", {
	Name = "WRP_BuildHover", FillTransparency = 0.8, OutlineTransparency = 0, DepthMode = Enum.HighlightDepthMode.Occluded, Enabled = false,
}, workspace.CurrentCamera)

local ring = make("Part", {
	Name = "WRP_BuildRing", Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false,
	Shape = Enum.PartType.Cylinder, Material = Enum.Material.Neon, Transparency = 1, Size = Vector3.new(0.15, 4, 4),
}, workspace.CurrentCamera)

local function itemsOf(cat: string): { Model }
	local f = Catalog:FindFirstChild(cat)
	local list = if f then f:GetChildren() else {}
	table.sort(list, function(a, b)
		return (a:GetAttribute("Order") or 0) < (b:GetAttribute("Order") or 0)
	end)
	return list
end

local function findItem(id: string?): Model?
	if not id then
		return nil
	end
	for _, f in Catalog:GetChildren() do
		local m = f:FindFirstChild(id)
		if m then
			return m
		end
	end
	return nil
end

local function refreshNaturals()
	local list = {}
	for _, d in Natural:GetDescendants() do
		if d:IsA("Model") and d:GetAttribute("NaturalId") and d:GetAttribute("Editable") then
			table.insert(list, d)
		end
	end
	S.naturals = list
end

local function rollRandom()
	if S.random then
		S.yaw = math.random() * math.pi * 2
		S.scale = 0.9 + math.random() * 0.22
	else
		S.scale = 1
	end
end

---------------------------------------------------------------------------------------------
-- Ghost preview
---------------------------------------------------------------------------------------------
local function clearGhost()
	if S.ghost then
		S.ghost:Destroy()
	end
	S.ghost, S.ghostHL, S.ghostId = nil, nil, nil
	ring.Transparency = 1
	ui:SetTag(nil)
end

local function makeGhost(source: Model, scale: number)
	clearGhost()
	local g = source:Clone()
	for _, d in g:GetDescendants() do
		if d:IsA("BasePart") then
			d.Anchored, d.CanCollide, d.CanQuery, d.CanTouch, d.CastShadow = true, false, false, false, false
		elseif d:IsA("LuaSourceContainer") or d:IsA("Highlight") then
			d:Destroy()
		end
	end
	if scale ~= 1 then
		g:ScaleTo(g:GetScale() * scale)
	end
	S.ghostHL = make("Highlight", {
		FillTransparency = 0.85, OutlineTransparency = 0.1, DepthMode = Enum.HighlightDepthMode.Occluded,
	}, g)
	g.Parent = workspace.CurrentCamera
	S.ghost = g
	log("ghost", g.Name)
end

local function ghostRadius(): number
	local g = S.ghost
	if not g then
		return 0
	end
	local f = g:GetAttribute("Footprint")
	if f then
		return f * 0.3 * (if S.carrying then 1 else S.scale)
	end
	local _, size = g:GetBoundingBox()
	return math.max(size.X, size.Z) * 0.3
end

local function setGhostColour(ok: boolean)
	local c = if ok then Config.UI.ok else Config.UI.bad
	if S.ghostHL then
		S.ghostHL.FillColor, S.ghostHL.OutlineColor = c, c
	end
	ring.Color = c
end

---------------------------------------------------------------------------------------------
-- Picking objects (move, delete, fell)
---------------------------------------------------------------------------------------------
local function rayFrom(screen: Vector2)
	local r = workspace.CurrentCamera:ViewportPointToRay(screen.X, screen.Y)
	return r.Origin, r.Direction * 3000
end

local function ownerOf(inst: Instance?): (Model?, string?)
	while inst and inst ~= workspace do
		if inst:IsA("Model") then
			if inst.Parent == Placed then
				return inst, "placed"
			elseif inst:GetAttribute("NaturalId") and inst:GetAttribute("Editable") then
				return inst, "natural"
			end
		end
		inst = inst.Parent
	end
	return nil, nil
end

local function flatDist(a: Vector3, b: Vector3): number
	return Vector2.new(a.X - b.X, a.Z - b.Z).Magnitude
end

-- Foliage is not queryable (so clicks reach the ground), so after a miss look for the nearest
-- object around the ground point.
local function pick(screen: Vector2, want: string?): (Model?, string?)
	local o, d = rayFrom(screen)
	pickParams.FilterDescendantsInstances = { workspace.CurrentCamera, player.Character }
	local hit = workspace:Raycast(o, d, pickParams)
	if not hit then
		return nil, nil
	end
	local m, kind = ownerOf(hit.Instance)
	if m and (want == nil or want == kind) then
		return m, kind
	end
	local best, bestKind, bestD = nil, nil, math.huge
	if want ~= "natural" then
		for _, c in Placed:GetChildren() do
			if c:IsA("Model") then
				local dd = flatDist(c:GetPivot().Position, hit.Position)
				if dd < bestD and dd < 6 then
					best, bestKind, bestD = c, "placed", dd
				end
			end
		end
	end
	if want ~= "placed" then
		for _, c in S.naturals do
			if c.Parent then
				local dd = flatDist(c:GetPivot().Position, hit.Position)
				if dd < bestD and dd < 5 then
					best, bestKind, bestD = c, "natural", dd
				end
			end
		end
	end
	return best, bestKind
end

local function setHover(m: Model?, colour: Color3?)
	S.hover = m
	hoverHL.Adornee = m
	hoverHL.Enabled = m ~= nil
	if colour then
		hoverHL.FillColor, hoverHL.OutlineColor = colour, colour
	end
end

---------------------------------------------------------------------------------------------
-- Modes
---------------------------------------------------------------------------------------------
local function stopCarrying()
	if S.carrying then
		S.carrying = nil
	end
	clearGhost()
end

local function selectItem(id: string?)
	log("select", id)
	S.item = id
	ui:SetSelected(id)
	rollRandom()
	local t = findItem(id)
	if t and S.mode == "place" and S.on then
		makeGhost(t, S.scale)
	else
		clearGhost()
	end
end

local function setCategory(cat: string)
	S.category = cat
	local list = itemsOf(cat)
	ui:ShowItems(cat, list, nil)
	local keep = S.item and findItem(S.item)
	if keep and keep:GetAttribute("Category") == cat then
		selectItem(S.item)
	else
		selectItem(if list[1] then list[1]:GetAttribute("ItemId") else nil)
	end
end

local function setMode(mode: string)
	stopCarrying()
	setHover(nil)
	S.mode = mode
	ui:SetMode(mode)
	if mode == "place" then
		selectItem(S.item)
	end
end

local function updateCount()
	ui:SetCount(#Placed:GetChildren(), Config.MaxObjects)
end

local function request(...): (boolean, string?)
	if S.busy then
		return false, nil
	end
	S.busy = true
	local ok, res, msg = pcall(Request.InvokeServer, Request, ...)
	S.busy = false
	if not ok then
		return false, "Koneksi ke server gagal"
	end
	return res == true, msg
end

---------------------------------------------------------------------------------------------
-- Clicks and taps
---------------------------------------------------------------------------------------------
local function groundUnder(screen: Vector2): RaycastResult?
	local o, d = rayFrom(screen)
	return workspace:Raycast(o, d, terrainParams)
end

local function activate(screen: Vector2)
	if not S.on then
		return
	end
	S.pointer = screen
	log("activate", S.mode, screen)
	if S.mode == "place" then
		local hit = groundUnder(screen)
		if not hit or not S.item then
			return
		end
		local ok, why = request("place", S.item, hit.Position.X, hit.Position.Z, S.yaw, S.scale)
		if ok then
			rollRandom()
			if S.ghost then
				local t = findItem(S.item)
				if t then
					makeGhost(t, S.scale)
				end
			end
		elseif why then
			ui:Toast(why)
		end
	elseif S.mode == "move" then
		if S.carrying then
			local hit = groundUnder(screen)
			if not hit then
				return
			end
			local target = S.carrying
			local ok, why = request("move", target, hit.Position.X, hit.Position.Z, S.yaw)
			if ok then
				stopCarrying()
			elseif why then
				ui:Toast(why)
			end
		else
			local m = pick(screen, nil)
			if m then
				local ok, why = Rules.CheckPoint(m:GetPivot().Position)
				if not ok then
					ui:Toast(why or "Tidak bisa dipindah")
					return
				end
				S.carrying = m
				local _, y = m:GetPivot():ToEulerAnglesYXZ()
				S.yaw = y
				makeGhost(m, 1)
				setHover(m, Config.UI.warn)
			end
		end
	elseif S.mode == "delete" then
		local m, kind = pick(screen, nil)
		if m and kind == "placed" then
			local ok, why = request("delete", m)
			if ok then
				setHover(nil)
				ui:Toast("Dihapus", "ok")
			elseif why then
				ui:Toast(why)
			end
		elseif m then
			ui:Toast("Pohon dan tanaman alami tidak dihapus. Pakai Tebang (4)", "warn")
		end
	elseif S.mode == "fell" then
		local m = pick(screen, "natural")
		if m then
			local ok, why = request("fell", m)
			if ok then
				setHover(nil)
				ui:Toast("Ditebang", "ok")
				local i = table.find(S.naturals, m)
				if i then
					table.remove(S.naturals, i)
				end
			elseif why then
				ui:Toast(why)
			end
		end
	end
end

UIS.InputBegan:Connect(function(input, gp)
	if gp or not S.on then
		return
	end
	if input.UserInputType == Enum.UserInputType.MouseButton1 then
		activate(UIS:GetMouseLocation())
	end
end)

UIS.TouchTapInWorld:Connect(function(pos, gp)
	if gp or not S.on then
		return
	end
	local inset = game:GetService("GuiService"):GetGuiInset()
	activate(pos + Vector2.new(0, inset.Y))
end)

---------------------------------------------------------------------------------------------
-- Per frame: preview and hover
---------------------------------------------------------------------------------------------
local lastFocus = Vector3.zero
local lastFocusSent = 0

RunService:BindToRenderStep("WRP_BuildPreview", Enum.RenderPriority.Camera.Value + 2, function()
	if not S.on then
		return
	end
	cam.pan = panAction:GetState()
	cam.orbit = orbitAction:GetState()
	local now = os.clock()
	local f = cam:GetFocus()
	if f and now - lastFocusSent > 0.4 and (f - lastFocus).Magnitude > 24 then
		lastFocus, lastFocusSent = f, now
		Focus:FireServer(f)
	end

	local touch = UIS.PreferredInput == Enum.PreferredInput.Touch
	local screen = if touch then S.pointer else UIS:GetMouseLocation()
	if not screen then
		return
	end

	if S.ghost then
		local hit = groundUnder(screen)
		if not hit then
			S.ghost:PivotTo(CFrame.new(0, -500, 0))
			ring.Transparency = 1
			ui:SetTag(nil)
			return
		end
		local pos = hit.Position
		S.ghost:PivotTo(CFrame.new(pos) * CFrame.Angles(0, S.yaw, 0))
		local r = ghostRadius()
		local ok, why = Rules.CheckFootprint(pos, r)
		setGhostColour(ok)
		ring.Size = Vector3.new(0.15, math.clamp(r, 1, 8) * 2, math.clamp(r, 1, 8) * 2)
		ring.CFrame = CFrame.new(pos + Vector3.new(0, 0.15, 0)) * CFrame.Angles(0, 0, math.rad(90))
		ring.Transparency = 0.45
		ui:SetTag(if ok then nil else why, screen, "bad")
		return
	end

	if S.mode == "move" or S.mode == "delete" or S.mode == "fell" then
		local want = if S.mode == "delete" then "placed" elseif S.mode == "fell" then "natural" else nil
		local m = pick(screen, want)
		if m then
			local colour = if S.mode == "move" then Config.UI.warn else Config.UI.bad
			setHover(m, colour)
			local label = if S.mode == "move" then "Klik untuk memindah" elseif S.mode == "delete" then "Klik untuk menghapus" else "Klik untuk menebang"
			ui:SetTag(if touch then nil else label, screen, if S.mode == "move" then "warn" else "bad")
		else
			setHover(nil)
			ui:SetTag(nil)
		end
	end
end)

---------------------------------------------------------------------------------------------
-- Entering and leaving build mode
---------------------------------------------------------------------------------------------
local function controls(): any
	local ok, pm = pcall(function()
		return require(player:WaitForChild("PlayerScripts"):WaitForChild("PlayerModule", 5))
	end)
	return if ok and pm then pm:GetControls() else nil
end

local function enter()
	if S.on then
		return
	end
	if not Rules.IsReady() then
		ui:Toast(Rules.Reasons.notReady, "warn")
		return
	end
	S.on = true
	log("enter")
	local c = controls()
	if c then
		c:Disable()
	end
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local focus = if root then root.Position else Vector3.new(-700, 16, 530)
	local look = workspace.CurrentCamera.CFrame.LookVector
	cam:Enter(focus, math.atan2(-look.X, -look.Z))
	ctx.Enabled = true
	refreshNaturals()
	ui:SetBuildMode(true)
	updateCount()
	setCategory(S.category)
	setMode(S.mode)
	Focus:FireServer(focus)
	lastFocus, lastFocusSent = focus, os.clock()
	log("enter done, item =", S.item, "ghost =", S.ghost and S.ghost.Name)
end

local function leave()
	if not S.on then
		return
	end
	S.on = false
	log("leave")
	stopCarrying()
	setHover(nil)
	ui:SetTag(nil)
	ctx.Enabled = false
	cam:Exit()
	ui:SetBuildMode(false)
	local c = controls()
	if c then
		c:Enable()
	end
	Focus:FireServer()
	log("leave done")
end

local function toggle()
	log("toggle, on =", S.on)
	if S.on then
		leave()
	else
		enter()
	end
end

toggleAction.Pressed:Connect(toggle)
rotateAction.Pressed:Connect(function()
	S.yaw += math.rad(15)
end)
cancelAction.Pressed:Connect(function()
	if S.carrying then
		stopCarrying()
		setHover(nil)
	elseif S.mode ~= "place" then
		setMode("place")
	end
end)
for mode, a in modeActions do
	a.Pressed:Connect(function()
		setMode(mode)
	end)
end

ui:On("toggle", toggle)
ui:On("mode", setMode)
ui:On("category", setCategory)
ui:On("item", selectItem)
ui:On("random", function()
	S.random = not S.random
	ui:SetRandom(S.random)
	if not S.random then
		S.yaw = 0
	end
	selectItem(S.item)
end)

Placed.ChildAdded:Connect(updateCount)
Placed.ChildRemoved:Connect(updateCount)
player.CharacterAdded:Connect(function()
	if S.on then
		leave()
	end
end)
