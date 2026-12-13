-- WRP Sanctuary Site — layout data, spawn and boundaries.
-- Invisible, attribute-tagged parts describe the site for a future Habitat Builder:
-- the player's land (start zone and locked expansion zones), the river corridor (boat route;
-- bridges and docks only), natural water, the waterfall cliff, the lookout, the entrance and road.
-- Nothing here enforces rules yet. All rules are PROPOSED.

local Config = require(script.Parent.SiteConfig)
local G = require(script.Parent.SiteGeometry)

local L = {}

local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Include
rp.FilterDescendantsInstances = { workspace.Terrain }
rp.IgnoreWater = true

function L.groundY(x: number, z: number): number
	local hit = workspace:Raycast(Vector3.new(x, 400, z), Vector3.new(0, -800, 0), rp)
	return if hit then hit.Position.Y else Config.Floor
end

local function zonePart(parent: Instance, name: string, cf: CFrame, size: Vector3, attrs)
	local p = Instance.new("Part")
	p.Name = name
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.CastShadow = false
	p.Transparency = 1
	p.Locked = true
	p.Size = size
	p.CFrame = cf
	for k, v in attrs do
		p:SetAttribute(k, v)
	end
	p:SetAttribute("Status", "PROPOSED")
	p.Parent = parent
	return p
end

local function folder(parent: Instance, name: string): Folder
	local f = parent:FindFirstChild(name) or Instance.new("Folder")
	f.Name = name
	f.Parent = parent
	return f :: Folder
end

local function segments(parent: Instance, prefix: string, path, step: number, halfWidth: (number) -> number, y: number?, attrs)
	local n = math.max(1, math.floor(path.len / step))
	for i = 0, n - 1 do
		local a, b = path.at(i / n), path.at((i + 1) / n)
		if math.abs(a.X) < Config.Half and math.abs(a.Y) < Config.Half then
			local ya = y or L.groundY(a.X, a.Y)
			local pa, pb = Vector3.new(a.X, ya, a.Y), Vector3.new(b.X, ya, b.Y)
			local mid = (pa + pb) / 2
			local hw = halfWidth((i + 0.5) / n)
			local p = zonePart(parent, ("%s_%03d"):format(prefix, i + 1), CFrame.lookAt(mid, pb), Vector3.new(hw * 2, 40, (pb - pa).Magnitude + 2), attrs)
			p:SetAttribute("Index", i + 1)
			p:SetAttribute("HalfWidth", math.floor(hw * 10 + 0.5) / 10)
		end
	end
	return n
end

function L.Build()
	local C = Config
	local root = folder(workspace, "WRP_World")
	root:SetAttribute("SiteVersion", C.Version)
	root:SetAttribute("Seed", C.Seed)
	root:SetAttribute("Concept", "One natural tropical site per server; players build habitats on the raw land (PO 2026-12-13)")
	root:SetAttribute("Status", "PROPOSED: sanctuary site prototype (tahap 1), not accepted")
	local env = folder(root, "WorldEnvironment")
	env:SetAttribute("Purpose", "Provided by the game: terrain, rivers, waterfall, natural vegetation, road, spawn")
	local player = folder(root, "PlayerBuilt")
	player:SetAttribute("Purpose", "Reserved for player-built habitats, paths and facilities. Empty in tahap 1.")
	local layout = folder(root, "Layout")
	for _, c in layout:GetChildren() do
		c:Destroy()
	end
	local counts = {}

	-- The player's land: rule-based boundary plus start and expansion zones
	zonePart(layout, "PropertyBoundary", CFrame.new(0, -80, 0), Vector3.new(1, 1, 1), {
		ZoneKind = "Property",
		Notes = "Player's land = SiteGeometry.propDist(x, z) < 0. Outside: world forest, mountains (NoBuild).",
	})
	local zf = folder(layout, "PlayerLand")
	for _, z in C.Zones do
		local cx, cz = (z.x0 + z.x1) / 2, (z.z0 + z.z1) / 2
		zonePart(zf, z.name, CFrame.new(cx, C.Floor + 40, cz), Vector3.new(z.x1 - z.x0, 160, z.z1 - z.z0), {
			ZoneKind = z.kind,
			BuildRule = z.rule,
			UnlockOrder = z.order,
			AreaSqStuds = (z.x1 - z.x0) * (z.z1 - z.z0),
			Notes = "Clipped by the property boundary in game logic. Unlock costs and order: OPEN.",
		})
	end
	counts.zones = #C.Zones

	-- Water: the river corridor is the boat route; only bridges, docks and boardwalks there
	local wf = folder(layout, "Water")
	local R = C.River
	counts.riverSegments = segments(folder(wf, "RiverCorridor"), "River", G.Main, 48, function(f)
		return R.halfWidthStart + (R.halfWidthEnd - R.halfWidthStart) * f + R.bank + 8
	end, C.WaterLevel, {
		ZoneKind = "RiverCorridor",
		BuildRule = "BridgeDockOnly",
		BoatRoute = true,
		Notes = "Main river: boat route (follows the river spline). Bridges, docks, boardwalks only.",
	})
	segments(folder(wf, "Oxbow"), "Oxbow", G.Oxbow, 40, function()
		return C.Oxbow.halfWidth + 6
	end, C.WaterLevel, { ZoneKind = "NaturalWater", BuildRule = "BridgeDockOnly", Notes = "Oxbow lake (old river bend)" })
	segments(folder(wf, "Tributary"), "Creek", G.Trib, 40, function()
		return C.Tributary.halfWidth + 5
	end, nil, { ZoneKind = "NaturalWater", BuildRule = "BridgeDockOnly", Notes = "Spring-fed creek with a rocky riffle" })
	for i, p in C.Ponds do
		zonePart(wf, ("Pond_%d"):format(i), CFrame.new(p.x, G.PondLevels[i], p.z), Vector3.new(p.r * 2, 20, p.r * 2), {
			ZoneKind = "NaturalWater",
			BuildRule = "BuildAround",
			WaterLevel = G.PondLevels[i],
			Notes = "Natural pond; can be enclosed inside a habitat. Terrain editing by players: OPEN.",
		})
	end
	local B = C.WetBasin
	zonePart(wf, "WetBasin", CFrame.new(B.x, C.WaterLevel + 2, B.z), Vector3.new(B.rx * 2, 30, B.rz * 2), {
		ZoneKind = "NaturalWater",
		BuildRule = "BuildAround",
		Notes = "Low muddy basin with shallow pools (future wetland habitats)",
	})

	-- World features that stay natural
	local ff = folder(layout, "WorldFeatures")
	local Wf = C.Waterfall
	local zc = G.cliffZ(Wf.x)
	zonePart(ff, "Waterfall_Cliff", CFrame.new(C.Cliff.x, (Wf.top + Wf.bottom) / 2, zc + 20), Vector3.new(C.Cliff.halfWidth * 2, Wf.top - Wf.bottom + 40, 140), {
		ZoneKind = "WorldFeature",
		BuildRule = "NoBuild",
		Notes = "Natural waterfall, cliff and plunge pool. Viewing platforms from the catalog: OPEN.",
	})
	local Lk = C.Lookout
	zonePart(ff, "Lookout_Highland", CFrame.new(Lk.x, L.groundY(Lk.x, Lk.z) + 10, Lk.z), Vector3.new(Lk.radius * 2, 40, Lk.radius * 2), {
		ZoneKind = "WorldFeature",
		BuildRule = "ViewpointOnly",
		Notes = "Natural lookout over the valley and the waterfall; trees kept out of its view cone.",
	})
	local Gt = C.Gate
	zonePart(ff, "Entrance_Clearing", CFrame.new(Gt.x, L.groundY(Gt.x, Gt.z) + 15, Gt.z), Vector3.new(Gt.clearing * 2, 40, Gt.clearing * 2), {
		ZoneKind = "Entrance",
		BuildRule = "EntranceFacility",
		Notes = "Where the road reaches the land. The player builds the main gate here (catalog).",
	})
	segments(folder(ff, "Road"), "Road", G.Road, 40, function()
		return C.Road.halfWidth
	end, nil, { ZoneKind = "WorldRoad", BuildRule = "NoBuild", Notes = "Access road through the forest" })

	-- Spawn: a flat natural stone at the entrance
	local sp = C.Spawn
	local sy = L.groundY(sp.X, sp.Z)
	local spawn = env:FindFirstChild("ArrivalSpawn") or Instance.new("SpawnLocation")
	spawn.Name = "ArrivalSpawn"
	spawn.Anchored = true
	spawn.Size = Vector3.new(10, 1, 10)
	spawn.Material = Enum.Material.Slate
	spawn.Color = Color3.fromRGB(112, 108, 98)
	spawn.TopSurface = Enum.SurfaceType.Smooth
	spawn.Neutral = true
	spawn.Duration = 0
	spawn.CFrame = CFrame.new(sp.X, sy + 0.3, sp.Z)
	spawn.Parent = env

	-- Invisible boundary walls just inside the map edge
	local bf = folder(env, "Boundaries")
	for _, c in bf:GetChildren() do
		c:Destroy()
	end
	local E = C.Half - 4
	local S = C.Half * 2
	for _, d in { { E, 0, 2, S }, { -E, 0, 2, S }, { 0, E, S, 2 }, { 0, -E, S, 2 } } do
		local w = Instance.new("Part")
		w.Name = "BoundaryWall"
		w.Anchored = true
		w.Transparency = 1
		w.CastShadow = false
		w.CanQuery = false
		w.Size = Vector3.new(d[3], 500, d[4])
		w.Position = Vector3.new(d[1], 200, d[2])
		w.Parent = bf
	end

	-- Natural rock outcrops (terrain, part of the land): highland, east ridge, creek riffle
	local rng = Random.new(C.Seed + 5)
	local outcrops = 0
	local function outcrop(x: number, z: number, n: number, r0: number, r1: number)
		local y = L.groundY(x, z)
		for _ = 1, n do
			local a = rng:NextNumber(0, 2 * math.pi)
			local d = rng:NextNumber(0, r1 * 1.4)
			local px, pz = x + math.cos(a) * d, z + math.sin(a) * d
			local r = rng:NextNumber(r0, r1)
			workspace.Terrain:FillBall(Vector3.new(px, L.groundY(px, pz) + r * rng:NextNumber(-0.55, -0.15), pz), r, Enum.Material.Rock)
		end
		outcrops += 1
		return y
	end
	outcrop(Lk.x + 12, Lk.z + 18, 5, 2.5, 4.5) -- lookout rocks
	for _ = 1, 9 do
		outcrop(C.Highland.x + rng:NextNumber(-260, 220), C.Highland.z + rng:NextNumber(-140, 140), rng:NextInteger(3, 6), 1.8, 4)
	end
	for _ = 1, 6 do
		outcrop(C.EastRidge.x + rng:NextNumber(-110, 110), C.EastRidge.z + rng:NextNumber(-240, 240), rng:NextInteger(3, 6), 2, 4.5)
	end
	local T = C.Tributary
	local riffle = G.Trib.at(T.stepAt)
	for _ = 1, 7 do
		local x, z = riffle.X + rng:NextNumber(-7, 7), riffle.Y + rng:NextNumber(-7, 7)
		workspace.Terrain:FillBall(Vector3.new(x, T.upperLevel - rng:NextNumber(0.5, 1.6), z), rng:NextNumber(1.4, 2.4), Enum.Material.Rock)
	end
	counts.outcrops = outcrops
	counts.spawnY = sy
	return counts
end

return L
