-- WRP Builder prototype 0.2 — client (StarterPlayerScripts.WRP_BuildClient, LocalScript)
-- Children: BuildCamera, BuildUI (ModuleScripts).
-- No tool modes. B or "Bangun" enters build mode, then:
--   * Pick a card in the catalog: the object follows the pointer. Click to place it, or hold the
--     button and drag to aim it first. R turns it (tap 45°, hold to turn smoothly), T shows another
--     shape. Right click, X or "Batal" stops placing; clicking the same card again does too.
--   * Click an object on the land: a small menu shows Pindah, ↺ ↻ and Hapus (own objects) or
--     Tebang (natural plants). Dragging an object moves it at once. R turns it, Delete removes it.
--   * Touch: tap the land to choose a spot, turn with ↺ ↻, then ✓ Pasang.
-- The server checks every action; this script only shows previews.
-- Status: PROPOSED (2026-12-14).

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local UIS = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local GuiService = game:GetService("GuiService")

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
local ROT = Config.Rotate
local cam = CameraMod.new(Config.Camera, { x0 = Z.x0 - 120, x1 = Z.x1 + 120, z0 = Z.z0 - 120, z1 = Z.z1 + 60 })
local ui = UIMod.new(Config, player:WaitForChild("PlayerGui"))

local DEBUG = false -- true: print build events to the Output window while testing
local function log(...)
	if DEBUG then
		print("[WRP_Build]", ...)
	end
end

---------------------------------------------------------------------------------------------
-- Input actions (keyboard and gamepad); mouse and touch are read through UserInputService
---------------------------------------------------------------------------------------------
local function make(class: string, props, parent: Instance)
	local o = Instance.new(class)
	for k, v in props do
		o[k] = v
	end
	o.Parent = parent
	return o
end

local function action(ctx: InputContext, name: string, kind: Enum.InputActionType, bindings)
	local a = make("InputAction", { Name = name, Type = kind }, ctx)
	for _, b in bindings do
		make("InputBinding", b, a)
	end
	return a
end

local always = make("InputContext", { Name = "WRP_BuildToggle", Priority = 1, Sink = false, Enabled = true }, script)
local toggleAction = action(always, "ToggleBuild", Enum.InputActionType.Bool, { { KeyCode = Enum.KeyCode.B }, { KeyCode = Enum.KeyCode.ButtonY } })

local ctx = make("InputContext", { Name = "WRP_Build", Priority = 2, Sink = true, Enabled = false }, script)
local panAction = action(ctx, "Pan", Enum.InputActionType.Direction2D, {
	{ Up = Enum.KeyCode.W, Down = Enum.KeyCode.S, Left = Enum.KeyCode.A, Right = Enum.KeyCode.D },
	{ Up = Enum.KeyCode.Up, Down = Enum.KeyCode.Down, Left = Enum.KeyCode.Left, Right = Enum.KeyCode.Right },
	{ KeyCode = Enum.KeyCode.Thumbstick1 },
})
local orbitAction = action(ctx, "Orbit", Enum.InputActionType.Direction1D, {
	{ Up = Enum.KeyCode.Q, Down = Enum.KeyCode.E },
	{ Up = Enum.KeyCode.ButtonL1, Down = Enum.KeyCode.ButtonR1 },
})
local rotateAction = action(ctx, "Rotate", Enum.InputActionType.Bool, { { KeyCode = Enum.KeyCode.R } })
local variantAction = action(ctx, "Variant", Enum.InputActionType.Bool, { { KeyCode = Enum.KeyCode.T } })
local cancelAction = action(ctx, "Cancel", Enum.InputActionType.Bool, { { KeyCode = Enum.KeyCode.X }, { KeyCode = Enum.KeyCode.ButtonB } })
local removeAction = action(ctx, "Remove", Enum.InputActionType.Bool, { { KeyCode = Enum.KeyCode.Delete }, { KeyCode = Enum.KeyCode.Backspace } })

local function typing(): boolean
	return UIS:GetFocusedTextBox() ~= nil
end

---------------------------------------------------------------------------------------------
-- Catalog groups: one card per kind of object, its variants are the shapes
---------------------------------------------------------------------------------------------
local Groups = {} -- [category] = { { key, name, variants = { Model }, size } }

local function buildGroups()
	for _, c in Config.Categories do
		local f = Catalog:FindFirstChild(c.id)
		local byKey, list = {}, {}
		if f then
			for _, m in f:GetChildren() do
				local key = m:GetAttribute("Group") or m.Name
				local g = byKey[key]
				if not g then
					g = { key = key, name = m:GetAttribute("GroupName") or key, variants = {}, size = 0 }
					byKey[key] = g
					table.insert(list, g)
				end
				table.insert(g.variants, m)
				g.size = math.max(g.size, m:GetAttribute("Height") or 0)
			end
		end
		for _, g in list do
			table.sort(g.variants, function(a, b)
				return (a:GetAttribute("Variant") or 0) < (b:GetAttribute("Variant") or 0)
			end)
		end
		table.sort(list, function(a, b) -- small to large
			return a.size < b.size
		end)
		Groups[c.id] = list
	end
end
buildGroups()

local function findGroup(key: string)
	for _, list in Groups do
		for _, g in list do
			if g.key == key then
				return g
			end
		end
	end
	return nil
end

---------------------------------------------------------------------------------------------
-- State
---------------------------------------------------------------------------------------------
local S = {
	on = false,
	state = "idle", -- "idle" | "place" | "selected"
	category = Config.Categories[1].id,
	group = nil, -- catalog group being placed
	variant = 1,
	scale = 1,
	carrying = nil :: Model?, -- existing object being moved (state "place")
	carryKind = nil :: string?,
	dragCarry = false, -- the move was started by dragging; releasing the button drops it
	yaw = 0,
	ghost = nil :: Model?,
	ghostHL = nil :: Highlight?,
	aim = nil, -- { anchor: Vector3, screen: Vector2, turning: boolean } while the button is held
	press = nil, -- { m, kind, screen } button held on an object (becomes a drag when moved)
	pending = nil :: Vector3?, -- touch: spot chosen, waiting for ✓
	selected = nil :: Model?,
	selectedKind = nil :: string?,
	rotHold = nil, -- { dir, t0 } rotate key or button held while placing
	busy = false,
	naturals = {} :: { Model },
}

local terrainParams = RaycastParams.new()
terrainParams.FilterType = Enum.RaycastFilterType.Include
terrainParams.FilterDescendantsInstances = { workspace.Terrain }
terrainParams.IgnoreWater = false

local pickParams = RaycastParams.new()
pickParams.FilterType = Enum.RaycastFilterType.Exclude

local P = Config.UI
local hoverHL = make("Highlight", {
	Name = "WRP_BuildHover", FillTransparency = 1, OutlineTransparency = 0.25, OutlineColor = P.text,
	DepthMode = Enum.HighlightDepthMode.Occluded, Enabled = false,
}, workspace.CurrentCamera)
local selHL = make("Highlight", {
	Name = "WRP_BuildSelected", FillTransparency = 0.82, OutlineTransparency = 0, FillColor = P.accent, OutlineColor = P.accent,
	DepthMode = Enum.HighlightDepthMode.Occluded, Enabled = false,
}, workspace.CurrentCamera)
local ring = make("Part", {
	Name = "WRP_BuildRing", Anchored = true, CanCollide = false, CanQuery = false, CanTouch = false, CastShadow = false,
	Shape = Enum.PartType.Cylinder, Material = Enum.Material.Neon, Transparency = 1, Size = Vector3.new(0.15, 4, 4),
}, workspace.CurrentCamera)

local function jitter(): number
	return 1 + (math.random() * 2 - 1) * Config.ScaleJitter
end

local function nameOf(m: Model?, kind: string?): string
	if not m then
		return ""
	end
	if kind == "natural" then
		return (Config.NaturalNames[m:GetAttribute("NaturalKind")] or "Tumbuhan") .. " (alami)"
	end
	return m:GetAttribute("GroupName") or m.Name
end

---------------------------------------------------------------------------------------------
-- Boxes for picking. Foliage is not queryable (clicks reach the ground), so an object is also
-- found when the pointer ray passes through its bounding box. Boxes are kept relative to the
-- pivot, so they stay right after the object is moved or turned.
---------------------------------------------------------------------------------------------
local boxes = setmetatable({}, { __mode = "k" })

local function boxOf(m: Model): (CFrame?, Vector3?)
	local b = boxes[m]
	if not b then
		local ok, cf, size = pcall(m.GetBoundingBox, m)
		if not ok or size.Magnitude < 0.1 then
			return nil, nil
		end
		b = { rel = m:GetPivot():ToObjectSpace(cf), size = size }
		boxes[m] = b
	end
	return m:GetPivot() * b.rel, b.size
end

local function rayBox(o: Vector3, d: Vector3, cf: CFrame, size: Vector3): number?
	local lo, ld, h = cf:PointToObjectSpace(o), cf:VectorToObjectSpace(d), size / 2
	local tmin, tmax = 0, math.huge
	for _, axis in { "X", "Y", "Z" } do
		local oo, dd, hh = lo[axis], ld[axis], h[axis]
		if math.abs(dd) < 1e-6 then
			if oo < -hh or oo > hh then
				return nil
			end
		else
			local t1, t2 = (-hh - oo) / dd, (hh - oo) / dd
			if t1 > t2 then
				t1, t2 = t2, t1
			end
			tmin, tmax = math.max(tmin, t1), math.min(tmax, t2)
			if tmin > tmax then
				return nil
			end
		end
	end
	return tmin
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

local function rayFrom(screen: Vector2): (Vector3, Vector3)
	local r = workspace.CurrentCamera:ViewportPointToRay(screen.X, screen.Y)
	return r.Origin, r.Direction
end

local function groundUnder(screen: Vector2): RaycastResult?
	local o, d = rayFrom(screen)
	return workspace:Raycast(o, d * 3000, terrainParams)
end

local function pick(screen: Vector2): (Model?, string?)
	local o, d = rayFrom(screen)
	pickParams.FilterDescendantsInstances = { workspace.CurrentCamera, player.Character }
	local hit = workspace:Raycast(o, d * 3000, pickParams)
	if hit then
		local m, kind = ownerOf(hit.Instance)
		if m then
			return m, kind
		end
	end
	local limit = if hit then (hit.Position - o).Magnitude + 2 else 3000
	-- only objects standing within 30 studs of the ray's path over the ground are tested
	local e = o + d * math.min(limit, 1500)
	local ax, az, vx, vz = o.X, o.Z, e.X - o.X, e.Z - o.Z
	local len2 = math.max(vx * vx + vz * vz, 1e-3)
	local best, bestKind, bestT = nil, nil, limit
	local function test(m: Model, kind: string)
		local p = m:GetPivot().Position
		local t = math.clamp(((p.X - ax) * vx + (p.Z - az) * vz) / len2, 0, 1)
		local dx, dz = ax + t * vx - p.X, az + t * vz - p.Z
		if dx * dx + dz * dz > 900 then
			return
		end
		local cf, size = boxOf(m)
		if cf then
			local t = rayBox(o, d, cf, size)
			if t and t < bestT then
				best, bestKind, bestT = m, kind, t
			end
		end
	end
	for _, c in Placed:GetChildren() do
		if c:IsA("Model") then
			test(c, "placed")
		end
	end
	for _, c in S.naturals do
		if c.Parent then
			test(c, "natural")
		end
	end
	return best, bestKind
end

---------------------------------------------------------------------------------------------
-- Preview ("ghost")
---------------------------------------------------------------------------------------------
local function clearGhost()
	if S.ghost then
		S.ghost:Destroy()
	end
	S.ghost, S.ghostHL = nil, nil
	ring.Transparency = 1
end

local function rebuildGhost()
	clearGhost()
	local source = S.carrying or (S.group and S.group.variants[S.variant])
	if not source then
		return
	end
	local g = source:Clone()
	for _, d in g:GetDescendants() do
		if d:IsA("BasePart") then
			d.Anchored, d.CanCollide, d.CanQuery, d.CanTouch, d.CastShadow = true, false, false, false, false
		elseif d:IsA("LuaSourceContainer") or d:IsA("Highlight") then
			d:Destroy()
		end
	end
	if not S.carrying and S.scale ~= 1 then
		g:ScaleTo(g:GetScale() * S.scale)
	end
	S.ghostHL = make("Highlight", {
		FillTransparency = 0.85, OutlineTransparency = 0.1, DepthMode = Enum.HighlightDepthMode.Occluded,
	}, g)
	g:PivotTo(CFrame.new(0, -500, 0))
	g.Parent = workspace.CurrentCamera
	S.ghost = g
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

local function hideGhost()
	if S.ghost then
		S.ghost:PivotTo(CFrame.new(0, -500, 0))
	end
	ring.Transparency = 1
end

---------------------------------------------------------------------------------------------
-- Screen state: bars and hints
---------------------------------------------------------------------------------------------
local function hints()
	if ui.touch then
		if S.state == "place" then
			return { { "Ketuk lahan", "pilih tempat" }, { "Tombol putar", "atur arah" }, { "✓", "pasang" } }
		elseif S.state == "selected" then
			return { { "Ketuk lahan kosong", "tutup" } }
		end
		return { { "Ketuk benda", "pilih" }, { "Dua jari", "geser, putar, zoom" } }
	end
	if S.state == "place" then
		if S.dragCarry then
			return { { "Lepas", "taruh di sini" }, { "R", "putar" }, { "Klik kanan", "batal" } }
		end
		local h = { { "Klik", "pasang" }, { "Tahan + geser", "atur arah" }, { "R", "putar" } }
		if S.group and #S.group.variants > 1 then
			table.insert(h, { "T", "bentuk lain" })
		end
		table.insert(h, { "Klik kanan", "batal" })
		return h
	elseif S.state == "selected" then
		local h = { { "Seret", "pindahkan" }, { "R", "putar" } }
		if S.selectedKind == "placed" then
			table.insert(h, { "Del", "hapus" })
		end
		table.insert(h, { "Klik kanan", "tutup" })
		return h
	end
	return { { "Klik", "pilih benda" }, { "Seret benda", "pindahkan" }, { "WASD", "geser kamera" }, { "Q E", "putar kamera" }, { "Roda", "zoom" } }
end

local function refresh()
	if not S.on then
		return
	end
	if S.state == "place" then
		ui:SetPlacing({
			title = if S.carrying then "Memindah: " .. nameOf(S.carrying, S.carryKind) else "Menaruh: " .. S.group.name,
			variants = if S.carrying then 1 else #S.group.variants,
			pending = ui.touch and S.pending ~= nil,
		})
		ui:ShowSelection(nil)
	elseif S.state == "selected" then
		ui:SetPlacing(nil)
		ui:ShowSelection({ name = nameOf(S.selected, S.selectedKind), natural = S.selectedKind == "natural" })
	else
		ui:SetPlacing(nil)
		ui:ShowSelection(nil)
	end
	ui:SetActiveGroup(if S.state == "place" and S.group then S.group.key else nil)
	ui:SetHints(hints())
end

---------------------------------------------------------------------------------------------
-- State changes
---------------------------------------------------------------------------------------------
local function resetPlacing()
	clearGhost()
	S.group, S.carrying, S.carryKind, S.dragCarry = nil, nil, nil, false
	S.aim, S.press, S.pending, S.rotHold = nil, nil, nil, nil
end

local function clearSelection()
	S.selected, S.selectedKind = nil, nil
	selHL.Adornee, selHL.Enabled = nil, false
end

local function setIdle()
	resetPlacing()
	clearSelection()
	S.state = "idle"
	log("idle")
	refresh()
end

local function select(m: Model, kind: string)
	local ok, why = Rules.CheckPoint(m:GetPivot().Position)
	if not ok then
		ui:Toast(why or "Tidak bisa diubah", "warn")
		return
	end
	resetPlacing()
	S.state, S.selected, S.selectedKind = "selected", m, kind
	selHL.FillColor, selHL.OutlineColor = P.accent, P.accent
	selHL.Adornee, selHL.Enabled = m, true
	log("select", m:GetFullName())
	refresh()
end

local function startPlacing(group)
	resetPlacing()
	clearSelection()
	S.state, S.group = "place", group
	S.variant, S.scale = math.random(#group.variants), jitter()
	rebuildGhost()
	log("place", group.key)
	refresh()
end

local function startCarry(m: Model, kind: string, drag: boolean)
	local ok, why = Rules.CheckPoint(m:GetPivot().Position)
	if not ok then
		ui:Toast(why or "Tidak bisa dipindah", "warn")
		return
	end
	resetPlacing()
	clearSelection()
	S.state, S.carrying, S.carryKind, S.dragCarry = "place", m, kind, drag
	local _, y = m:GetPivot():ToEulerAnglesYXZ()
	S.yaw = y
	selHL.FillColor, selHL.OutlineColor = P.warn, P.warn
	selHL.Adornee, selHL.Enabled = m, true -- where it stands now
	rebuildGhost()
	log("carry", m:GetFullName(), drag)
	refresh()
end

local function cancel()
	if S.state == "place" then
		local m, kind = S.carrying, S.carryKind
		if m and m.Parent then
			select(m, kind)
		else
			setIdle()
		end
	elseif S.state == "selected" then
		setIdle()
	end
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

local function commit(pos: Vector3)
	local ok0, why0 = Rules.CheckFootprint(pos, ghostRadius())
	if not ok0 then
		ui:Toast(why0 or "Tidak bisa di sini")
		if S.dragCarry then
			cancel()
		end
		return
	end
	if S.carrying then
		local m, kind = S.carrying, S.carryKind
		local ok, why = request("move", m, pos.X, pos.Z, S.yaw)
		if ok then
			select(m, kind)
		else
			if why then
				ui:Toast(why)
			end
			if S.dragCarry then
				cancel()
			end
		end
	elseif S.group then
		local item = S.group.variants[S.variant]
		local ok, why = request("place", item.Name, pos.X, pos.Z, S.yaw, S.scale)
		if ok then
			-- ready for the next one: same direction, a new shape and size
			S.variant, S.scale, S.pending = math.random(#S.group.variants), jitter(), nil
			rebuildGhost()
			refresh()
		elseif why then
			ui:Toast(why)
		end
	end
end

local function turnSelected(dir: number)
	local m = S.selected
	if not m then
		return
	end
	local p = m:GetPivot()
	local _, y = p:ToEulerAnglesYXZ()
	local ok, why = request("move", m, p.Position.X, p.Position.Z, y - dir * math.rad(ROT.step))
	if not ok and why then
		ui:Toast(why)
	end
end

local function removeSelected(allowFell: boolean)
	local m, kind = S.selected, S.selectedKind
	if not m then
		return
	end
	if kind == "natural" then
		if not allowFell then
			ui:Toast("Tumbuhan alami ditebang lewat tombol Tebang", "warn")
			return
		end
		local ok, why = request("fell", m)
		if ok then
			local i = table.find(S.naturals, m)
			if i then
				table.remove(S.naturals, i)
			end
			setIdle()
			ui:Toast("Ditebang", "ok")
		elseif why then
			ui:Toast(why)
		end
	else
		local ok, why = request("delete", m)
		if ok then
			setIdle()
			ui:Toast("Dihapus", "ok")
		elseif why then
			ui:Toast(why)
		end
	end
end

-- Rotation: a tap turns one step, holding turns smoothly (placing only; a placed object turns
-- one step per tap because every turn is a server request).
local function rotDown(dir: number)
	if S.state == "place" then
		S.rotHold = { dir = dir, t0 = os.clock() }
	elseif S.state == "selected" then
		turnSelected(dir)
	end
end

local function rotUp(dir: number)
	local h = S.rotHold
	if h and h.dir == dir then
		if os.clock() - h.t0 < ROT.holdDelay then
			S.yaw -= dir * math.rad(ROT.step)
		end
		S.rotHold = nil
	end
end

local function nextVariant()
	if S.state == "place" and S.group and #S.group.variants > 1 then
		S.variant = S.variant % #S.group.variants + 1
		rebuildGhost()
	end
end

---------------------------------------------------------------------------------------------
-- Mouse and touch
---------------------------------------------------------------------------------------------
UIS.InputBegan:Connect(function(input, gp)
	if gp or not S.on or input.UserInputType ~= Enum.UserInputType.MouseButton1 then
		return
	end
	local mouse = UIS:GetMouseLocation()
	if S.state == "place" then
		local hit = groundUnder(mouse)
		if hit then
			S.aim = { anchor = hit.Position, screen = mouse, turning = false }
		end
	else
		local m, kind = pick(mouse)
		if m then
			S.press = { m = m, kind = kind, screen = mouse }
		elseif S.state == "selected" then
			setIdle()
		end
	end
end)

UIS.InputEnded:Connect(function(input)
	if not S.on or input.UserInputType ~= Enum.UserInputType.MouseButton1 then
		return
	end
	if S.aim then
		local a = S.aim
		S.aim = nil
		commit(a.anchor)
	elseif S.press then
		local p = S.press
		S.press = nil
		select(p.m, p.kind)
	elseif S.state == "place" and S.dragCarry then
		local mouse = UIS:GetMouseLocation()
		local hit = not ui:IsOverPanel(mouse) and groundUnder(mouse)
		if hit then
			commit(hit.Position)
		else
			cancel()
		end
	end
end)

UIS.TouchTapInWorld:Connect(function(pos, gp)
	if gp or not S.on then
		return
	end
	local screen = pos + Vector2.new(0, GuiService:GetGuiInset().Y)
	if S.state == "place" then
		local hit = groundUnder(screen)
		if hit then
			S.pending = hit.Position
			refresh()
		end
	else
		local m, kind = pick(screen)
		if m then
			select(m, kind)
		else
			setIdle()
		end
	end
end)

cam.OnRightClick = function()
	if S.on then
		cancel()
	end
end

---------------------------------------------------------------------------------------------
-- Every frame: camera input, previews, hover, the floating menu
---------------------------------------------------------------------------------------------
local lastFocus = Vector3.zero
local lastFocusSent = 0

RunService:BindToRenderStep("WRP_BuildPreview", Enum.RenderPriority.Camera.Value + 2, function(dt)
	if not S.on then
		return
	end
	if typing() then
		cam.pan, cam.orbit = Vector2.zero, 0
	else
		cam.pan, cam.orbit = panAction:GetState(), orbitAction:GetState()
	end
	local now = os.clock()
	local f = cam:GetFocus()
	if f and now - lastFocusSent > 0.4 and (f - lastFocus).Magnitude > 24 then
		lastFocus, lastFocusSent = f, now
		Focus:FireServer(f)
	end
	if S.rotHold and now - S.rotHold.t0 >= ROT.holdDelay then
		S.yaw -= S.rotHold.dir * math.rad(ROT.spinSpeed) * dt
	end

	local touch = ui.touch
	local mouse = if touch then nil else UIS:GetMouseLocation()
	local over = mouse ~= nil and ui:IsOverPanel(mouse)

	-- the menu follows its object
	if S.state == "selected" then
		local m = S.selected
		if not m or not m.Parent then
			setIdle()
		else
			local _, size = boxOf(m)
			local top = m:GetPivot().Position + Vector3.new(0, if size then math.min(size.Y, 10) else 4, 0)
			local v = workspace.CurrentCamera:WorldToViewportPoint(top)
			ui:PlaceSelection(Vector2.new(v.X, v.Y))
		end
	end

	-- a press on an object that moves becomes a drag
	if S.press and mouse and (mouse - S.press.screen).Magnitude > 10 then
		local p = S.press
		S.press = nil
		startCarry(p.m, p.kind, true)
	end

	if S.state == "place" and S.ghost then
		local pos: Vector3?
		if S.aim then
			pos = S.aim.anchor
			if mouse and (mouse - S.aim.screen).Magnitude > 10 then
				S.aim.turning = true
			end
			if S.aim.turning and mouse then
				local g = groundUnder(mouse)
				if g then
					local v = g.Position - pos
					if v.X * v.X + v.Z * v.Z > 0.25 then
						local y = math.atan2(-v.X, -v.Z)
						if UIS:IsKeyDown(Enum.KeyCode.LeftShift) or UIS:IsKeyDown(Enum.KeyCode.RightShift) then
							local s = math.rad(ROT.snap)
							y = math.floor(y / s + 0.5) * s
						end
						S.yaw = y
					end
				end
			end
		elseif touch then
			pos = S.pending
		elseif mouse and not over then
			local g = groundUnder(mouse)
			pos = g and g.Position
		end
		if not pos then
			hideGhost()
			ui:SetTag(nil)
			return
		end
		S.ghost:PivotTo(CFrame.new(pos) * CFrame.Angles(0, S.yaw, 0))
		local r = ghostRadius()
		local ok, why = Rules.CheckFootprint(pos, r)
		local c = if ok then P.ok else P.bad
		if S.ghostHL then
			S.ghostHL.FillColor, S.ghostHL.OutlineColor = c, c
		end
		local d = math.clamp(r, 1, 8) * 2
		ring.Color, ring.Size = c, Vector3.new(0.15, d, d)
		ring.CFrame = CFrame.new(pos + Vector3.new(0, 0.2, 0)) * CFrame.Angles(0, 0, math.rad(90))
		ring.Transparency = 0.45
		if mouse then
			if not ok then
				ui:SetTag(why, mouse, "bad")
			elseif S.aim and S.aim.turning then
				ui:SetTag(("Arah %d°"):format(math.floor(-math.deg(S.yaw) % 360 + 0.5) % 360), mouse, "ok")
			else
				ui:SetTag(nil)
			end
		end
		return
	end

	-- hover: outline the object under the pointer and name it
	if mouse and not over and not S.press then
		local m, kind = pick(mouse)
		if m and m ~= S.selected then
			hoverHL.Adornee, hoverHL.Enabled = m, true
			ui:SetTag(nameOf(m, kind), mouse, "info")
		else
			hoverHL.Adornee, hoverHL.Enabled = nil, false
			ui:SetTag(nil)
		end
	else
		hoverHL.Adornee, hoverHL.Enabled = nil, false
		ui:SetTag(nil)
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

local function updateCount()
	ui:SetCount(#Placed:GetChildren(), Config.MaxObjects)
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
	-- start a little inside the land, looking towards its middle (the spawn is at the entrance)
	local root = player.Character and player.Character:FindFirstChild("HumanoidRootPart")
	local focus = if root then root.Position else Vector3.new(-700, 16, 530)
	local mid = Vector3.new((Z.x0 + Z.x1) / 2, focus.Y, (Z.z0 + Z.z1) / 2)
	local toMid = mid - focus
	local yaw = 0
	if toMid.Magnitude > 1 then
		focus += toMid.Unit * math.min(70, toMid.Magnitude)
		yaw = math.atan2(-toMid.X, -toMid.Z)
	end
	cam:Enter(focus, yaw)
	ctx.Enabled = true
	refreshNaturals()
	ui:SetBuildMode(true)
	updateCount()
	ui:SetCategory(S.category, Groups[S.category], nil)
	setIdle()
	Focus:FireServer(focus)
	lastFocus, lastFocusSent = focus, os.clock()
end

local function leave()
	if not S.on then
		return
	end
	setIdle()
	S.on = false
	log("leave")
	hoverHL.Enabled = false
	ui:SetTag(nil)
	ctx.Enabled = false
	cam:Exit()
	ui:SetBuildMode(false)
	local c = controls()
	if c then
		c:Enable()
	end
	Focus:FireServer()
end

local function toggle()
	if typing() then
		return
	end
	if S.on then
		leave()
	else
		enter()
	end
end

toggleAction.Pressed:Connect(toggle)
rotateAction.Pressed:Connect(function()
	if not typing() then
		rotDown(1)
	end
end)
rotateAction.Released:Connect(function()
	rotUp(1)
end)
variantAction.Pressed:Connect(function()
	if not typing() then
		nextVariant()
	end
end)
cancelAction.Pressed:Connect(function()
	if not typing() then
		cancel()
	end
end)
removeAction.Pressed:Connect(function()
	if not typing() and S.state == "selected" then
		removeSelected(false)
	end
end)

ui:On("toggle", toggle)
ui:On("category", function(id)
	S.category = id
	ui:SetCategory(id, Groups[id], if S.state == "place" and S.group then S.group.key else nil)
end)
ui:On("group", function(key)
	if S.state == "place" and S.group and S.group.key == key then
		setIdle() -- the same card again: stop placing
	else
		local g = findGroup(key)
		if g then
			startPlacing(g)
		end
	end
end)
ui:On("rotDown", rotDown)
ui:On("rotUp", rotUp)
ui:On("variant", nextVariant)
ui:On("confirm", function()
	if S.pending then
		commit(S.pending)
	end
end)
ui:On("cancel", cancel)
ui:On("selMove", function()
	if S.selected then
		startCarry(S.selected, S.selectedKind, false)
	end
end)
ui:On("selRotate", turnSelected)
ui:On("selRemove", function()
	removeSelected(true)
end)
ui:On("selClose", setIdle)
ui:On("inputChanged", refresh)

Placed.ChildAdded:Connect(updateCount)
Placed.ChildRemoved:Connect(updateCount)
player.CharacterAdded:Connect(function()
	if S.on then
		leave()
	end
end)
