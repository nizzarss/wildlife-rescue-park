-- WRP Builder prototype 0.2 — server (ServerScriptService.WRP_BuildServer)
-- * builds the catalog in ReplicatedStorage from the Studio libraries (ServerStorage)
-- * computes the buildability grid of the open start zone and publishes it
-- * places, moves and deletes objects and fells natural trees on request, after checking them
-- Not in 0.1: saving, money and costs, friend permissions (everyone in the server can build).
-- Status: PROPOSED (2026-12-14).

local Players = game:GetService("Players")
local RS = game:GetService("ReplicatedStorage")
local SS = game:GetService("ServerStorage")
local RunService = game:GetService("RunService")

local Build = RS:WaitForChild("WRP_Build")
local Config = require(Build:WaitForChild("BuildConfig"))
local Rules = require(Build:WaitForChild("BuildRules"))

local World = workspace:WaitForChild("WRP_World")
local Built = World:WaitForChild("PlayerBuilt")
local Natural = World:WaitForChild("WorldEnvironment"):WaitForChild("Vegetation"):WaitForChild("NaturalOnLand")

local function folder(parent: Instance, name: string): Folder
	local f = parent:FindFirstChild(name)
	if not f then
		f = Instance.new("Folder")
		f.Name = name
		f.Parent = parent
	end
	return f :: Folder
end

local Placed = folder(Built, "Objects")
local Changes = folder(Built, "NaturalChanges")
Changes:SetAttribute("Notes", "Changes to natural objects (moved/felled), kept for saving later")

---------------------------------------------------------------------------------------------
-- 1. Catalog
---------------------------------------------------------------------------------------------
local Catalog = Build:FindFirstChild("Catalog")
if Catalog then
	Catalog:Destroy()
end
Catalog = Instance.new("Folder")
Catalog.Name = "Catalog"
local Items = {} -- id -> template

-- Every catalog item belongs to a group (one card in the catalog); the variants of a group are
-- the shapes of one pack. The client picks a variant, the server only checks that it exists.
local function addItem(model: Model, id: string, cat: string, group: string, groupName: string, variant: number)
	local t = model:Clone()
	t.Name = id
	local _, size = t:GetBoundingBox()
	for _, d in t:GetDescendants() do
		if d:IsA("BasePart") then
			d.Anchored = true
		end
	end
	t:SetAttribute("ItemId", id)
	t:SetAttribute("Category", cat)
	t:SetAttribute("Group", group)
	t:SetAttribute("GroupName", groupName)
	t:SetAttribute("Variant", variant)
	t:SetAttribute("Footprint", math.floor(math.max(size.X, size.Z) * 10) / 10)
	t:SetAttribute("Height", math.floor(size.Y * 10) / 10)
	t.Parent = folder(Catalog, cat)
	Items[id] = t
end

local hiddenVariants = 0
local NL = SS:FindFirstChild("WRP_NatureLibrary")
if NL then
	for _, m in NL:GetChildren() do
		local src = Config.Sources[m.Name]
		if m:IsA("Model") and src and not Config.HiddenSources[m.Name] then
			addItem(m, m.Name, src.cat, m.Name, src.name, 1)
		end
	end
end
local TP = SS:FindFirstChild("WRP_ThirdPartyLibrary")
if TP then
	for _, f in TP:GetChildren() do
		local src = Config.Sources[f.Name]
		if src and not Config.HiddenSources[f.Name] then
			local vars, biggest = {}, 0
			for _, m in f:GetChildren() do
				if m:IsA("Model") then
					local _, size = m:GetBoundingBox()
					local side = math.max(size.X, size.Y, size.Z)
					biggest = math.max(biggest, side)
					table.insert(vars, { m = m, side = side })
				end
			end
			table.sort(vars, function(a, b)
				return a.m.Name < b.m.Name
			end)
			local n = 0
			for _, v in vars do
				if v.side >= biggest * Config.MinVariantShare then
					n += 1
					addItem(v.m, v.m.Name, src.cat, f.Name, src.name, n)
					Items[v.m.Name]:SetAttribute("Credit", f:GetAttribute("Credit"))
				else
					hiddenVariants += 1
				end
			end
		end
	end
end
Build:SetAttribute("HiddenVariants", hiddenVariants)
Catalog.Parent = Build
local itemCount = 0
for _ in Items do
	itemCount += 1
end
Build:SetAttribute("CatalogItems", itemCount)

---------------------------------------------------------------------------------------------
-- 2. Buildability grid of the open start zone
---------------------------------------------------------------------------------------------
local terrainOnly = RaycastParams.new()
terrainOnly.FilterType = Enum.RaycastFilterType.Include
terrainOnly.FilterDescendantsInstances = { workspace.Terrain }
terrainOnly.IgnoreWater = false

local function groundAt(x: number, z: number): (number?, Enum.Material?)
	local r = workspace:Raycast(Vector3.new(x, 600, z), Vector3.new(0, -900, 0), terrainOnly)
	if r then
		return r.Position.Y, r.Material
	end
	return nil, nil
end

local G
local gen = SS:FindFirstChild("WRP_SiteGen")
if gen and gen:FindFirstChild("SiteGeometry") then
	G = require(gen.SiteGeometry)
end

-- Layout parts where nature objects may not go (river corridor, road, cliff, entrance, lookout)
local blocked = {}
local layout = World:FindFirstChild("Layout")
if layout then
	for _, p in layout:GetDescendants() do
		local rule = p:GetAttribute("BuildRule")
		if p:IsA("BasePart") and rule and rule ~= "Build" and rule ~= "BuildAround" and rule ~= "Locked" then
			local h = p.Size / 2
			local lo, hi = Vector3.new(math.huge, 0, math.huge), Vector3.new(-math.huge, 0, -math.huge)
			for _, sx in { -1, 1 } do
				for _, sz in { -1, 1 } do
					local w = p.CFrame:PointToWorldSpace(Vector3.new(sx * h.X, 0, sz * h.Z))
					lo, hi = lo:Min(w), hi:Max(w)
				end
			end
			local code = if rule == "BridgeDockOnly" then "5" elseif rule == "EntranceFacility" then "4"
				elseif string.sub(p.Name, 1, 5) == "Road_" then "2" else "0"
			table.insert(blocked, { cf = p.CFrame, h = h, lo = lo, hi = hi, code = code })
		end
	end
end

local function blockedAt(x: number, z: number): string?
	for _, b in blocked do
		if x >= b.lo.X and x <= b.hi.X and z >= b.lo.Z and z <= b.hi.Z then
			local l = b.cf:PointToObjectSpace(Vector3.new(x, b.cf.Position.Y, z))
			if math.abs(l.X) <= b.h.X and math.abs(l.Z) <= b.h.Z then
				return b.code
			end
		end
	end
	return nil
end

local function buildGrid()
	local Z, s = Config.StartZone, Config.GridCell
	local w, h = math.ceil((Z.x1 - Z.x0) / s), math.ceil((Z.z1 - Z.z0) / s)
	local rows = table.create(h)
	local counts = { ["0"] = 0, ["1"] = 0, ["2"] = 0, ["3"] = 0, ["4"] = 0, ["5"] = 0 }
	for j = 0, h - 1 do
		local row = table.create(w)
		local z = Z.z0 + (j + 0.5) * s
		for i = 0, w - 1 do
			local x = Z.x0 + (i + 0.5) * s
			local c = "1"
			if G and G.propDist(x, z) >= 0 then
				c = "0"
			else
				local code = blockedAt(x, z)
				if code then
					c = code
				else
					local y, mat = groundAt(x, z)
					if y == nil then
						c = "0"
					elseif mat == Enum.Material.Water then
						c = "3"
					end
				end
			end
			row[i + 1] = c
			counts[c] += 1
		end
		rows[j + 1] = table.concat(row)
		if j % 8 == 0 then
			task.wait()
		end
	end
	Build:SetAttribute("GridX0", Z.x0)
	Build:SetAttribute("GridZ0", Z.z0)
	Build:SetAttribute("GridW", w)
	Build:SetAttribute("GridH", h)
	Build:SetAttribute("GridCell", s)
	Build:SetAttribute("Grid", table.concat(rows))
	Build:SetAttribute("GridCounts", ("build %d, water %d, river bank %d, road %d, entrance %d, outside %d"):format(
		counts["1"], counts["3"], counts["5"], counts["2"], counts["4"], counts["0"]))
end
task.spawn(buildGrid)

---------------------------------------------------------------------------------------------
-- 3. Requests
---------------------------------------------------------------------------------------------
local Request = Build:FindFirstChild("BuildRequest") or Instance.new("RemoteFunction")
Request.Name = "BuildRequest"
Request.Parent = Build
local Focus = Build:FindFirstChild("BuildFocus") or Instance.new("RemoteEvent")
Focus.Name = "BuildFocus"
Focus.Parent = Build

local buckets = {}
local function allow(p: Player): boolean
	local now = os.clock()
	local b = buckets[p]
	if not b then
		b = { tokens = Config.ActionsPerSecond, t = now }
		buckets[p] = b
	end
	b.tokens = math.min(Config.ActionsPerSecond, b.tokens + (now - b.t) * Config.ActionsPerSecond)
	b.t = now
	if b.tokens < 1 then
		return false
	end
	b.tokens -= 1
	return true
end

local function finite(n): boolean
	return type(n) == "number" and n == n and math.abs(n) < 1e5
end

local function isPlaced(m): boolean
	return typeof(m) == "Instance" and m:IsA("Model") and m.Parent == Placed
end

local function isNatural(m): boolean
	return typeof(m) == "Instance" and m:IsA("Model") and m:IsDescendantOf(Natural)
		and m:GetAttribute("NaturalId") ~= nil and m:GetAttribute("Editable") == true and not m:GetAttribute("Felling")
end

local function recordNatural(m: Model, what: string)
	local id = m:GetAttribute("NaturalId")
	local v = Changes:FindFirstChild(id) or Instance.new("StringValue")
	v.Name = id
	v.Value = what
	v.Parent = Changes
end

local function footprint(m: Model): number
	local f = m:GetAttribute("Footprint")
	if not f then
		local _, size = m:GetBoundingBox()
		f = math.max(size.X, size.Z)
	end
	return f * 0.3
end

-- Ground height for an object: the lowest of the centre and four points half-way to its edge,
-- so nothing floats on a slope; `sink` pushes rocks and logs a little into the soil.
local function standAt(x: number, z: number, radius: number, sink: number?): (Vector3?, string?)
	local y = groundAt(x, z)
	if not y then
		return nil, Rules.Reasons.outside
	end
	local ok, why = Rules.CheckFootprint(Vector3.new(x, y, z), radius)
	if not ok then
		return nil, why
	end
	local r = math.clamp(radius * 0.5, 0, 4)
	for _, d in { Vector2.new(r, 0), Vector2.new(-r, 0), Vector2.new(0, r), Vector2.new(0, -r) } do
		local y2 = groundAt(x + d.X, z + d.Y)
		if y2 then
			y = math.min(y, y2)
		end
	end
	return Vector3.new(x, y - (sink or 0), z), nil
end

local function sinkFor(t: Model, scale: number): number
	local cat, h = t:GetAttribute("Category"), t:GetAttribute("Height") or 0
	if cat == "Batu" or cat == "Kayu" then
		return math.min(h * 0.08, 1.2) * scale
	end
	return 0.15
end

local function fell(m: Model)
	m:SetAttribute("Felling", true)
	recordNatural(m, "felled")
	local base = m:GetPivot()
	local kind = m:GetAttribute("NaturalKind")
	for _, d in m:GetDescendants() do
		if d:IsA("BasePart") then
			d.CanCollide = false
			d.CanQuery = false
		end
	end
	-- fall away from the trunk in a random direction, ease-in like a real fall
	local yaw = math.random() * math.pi * 2
	local axis = CFrame.Angles(0, yaw, 0)
	local t0 = os.clock()
	local conn
	conn = RunService.Heartbeat:Connect(function()
		local t = math.min(1, (os.clock() - t0) / 1.6)
		local a = t * t * math.rad(86)
		m:PivotTo(base * axis * CFrame.Angles(0, 0, a) * axis:Inverse())
		if t >= 1 then
			conn:Disconnect()
			task.delay(0.6, function()
				m:Destroy()
			end)
		end
	end)
	if Config.StumpAfterFelling[kind] and Items["WRP_BIO_Tunggul_A"] then
		local s = Items["WRP_BIO_Tunggul_A"]:Clone()
		local h = m:GetAttribute("NativeHeight") or 15 -- set by SiteVegetation
		s:ScaleTo(math.clamp(h / 25, 0.45, 1.2))
		s:PivotTo(CFrame.new(base.Position) * CFrame.Angles(0, yaw, 0))
		s:SetAttribute("StumpOf", m:GetAttribute("NaturalId"))
		s:SetAttribute("ItemId", "WRP_BIO_Tunggul_A")
		s:SetAttribute("Editable", true)
		s.Parent = Placed
	end
end

local Actions = {}

function Actions.place(p: Player, itemId, x, z, yaw, scale)
	local t = type(itemId) == "string" and Items[itemId]
	if not t or not finite(x) or not finite(z) or not finite(yaw) then
		return false, "Permintaan tidak valid"
	end
	if #Placed:GetChildren() >= Config.MaxObjects then
		return false, "Batas jumlah objek tercapai"
	end
	local s = if finite(scale) then math.clamp(scale, Config.MinScale, Config.MaxScale) else 1
	local pos, why = standAt(x, z, footprint(t) * s, sinkFor(t, s))
	if not pos then
		return false, why
	end
	local m = t:Clone()
	if s ~= 1 then
		m:ScaleTo(s)
	end
	m:PivotTo(CFrame.new(pos) * CFrame.Angles(0, yaw, 0))
	m:SetAttribute("PlacedBy", p.UserId)
	m:SetAttribute("PlacedAt", os.time())
	m:SetAttribute("Editable", true)
	m.Parent = Placed
	return true, nil
end

function Actions.move(p: Player, target, x, z, yaw)
	if not (isPlaced(target) or isNatural(target)) or not finite(x) or not finite(z) or not finite(yaw) then
		return false, "Objek ini tidak bisa dipindah"
	end
	local ok, why = Rules.CheckPoint(target:GetPivot().Position)
	if not ok then
		return false, why
	end
	local pos, why2 = standAt(x, z, footprint(target), if isPlaced(target) then sinkFor(target, target:GetScale()) else 0)
	if not pos then
		return false, why2
	end
	target:PivotTo(CFrame.new(pos) * CFrame.Angles(0, yaw, 0))
	if isNatural(target) then
		recordNatural(target, ("moved %.1f %.1f %.3f"):format(pos.X, pos.Z, yaw))
	end
	return true, nil
end

function Actions.delete(p: Player, target)
	if not isPlaced(target) then
		return false, "Hanya objek buatan pemain yang bisa dihapus. Pohon alami: pakai Tebang"
	end
	target:Destroy()
	return true, nil
end

function Actions.fell(p: Player, target)
	if not isNatural(target) then
		return false, "Pilih tumbuhan alami di lahanmu"
	end
	local ok, why = Rules.CheckPoint(target:GetPivot().Position)
	if not ok then
		return false, why
	end
	fell(target)
	return true, nil
end

Request.OnServerInvoke = function(p: Player, action, ...)
	if type(action) ~= "string" or not Actions[action] then
		return false, "Aksi tidak dikenal"
	end
	if not Rules.IsReady() then
		return false, Rules.Reasons.notReady
	end
	if not allow(p) then
		return false, "Terlalu cepat"
	end
	return Actions[action](p, ...)
end

-- Streaming: while a player is in build mode, stream around the camera, not the character
local focusParts = {}
Focus.OnServerEvent:Connect(function(p: Player, pos)
	if typeof(pos) ~= "Vector3" then
		p.ReplicationFocus = nil
		if focusParts[p] then
			focusParts[p]:Destroy()
			focusParts[p] = nil
		end
		return
	end
	local part = focusParts[p]
	if not part then
		part = Instance.new("Part")
		part.Name = "BuildFocus_" .. p.UserId
		part.Anchored, part.CanCollide, part.CanQuery, part.CanTouch = true, false, false, false
		part.Transparency, part.Size = 1, Vector3.one
		part.Parent = Built
		focusParts[p] = part
	end
	part.Position = Vector3.new(math.clamp(pos.X, -1024, 1024), math.clamp(pos.Y, -100, 500), math.clamp(pos.Z, -1024, 1024))
	p.ReplicationFocus = part
end)

Players.PlayerRemoving:Connect(function(p)
	buckets[p] = nil
	if focusParts[p] then
		focusParts[p]:Destroy()
		focusParts[p] = nil
	end
end)
