-- WRP World Foundation — layout data, spawn, boundaries and natural crossings.
-- Creates invisible, attribute-tagged zone parts that separate the World Environment
-- (provided by the game, not buildable) from the Player-built Environment (buildable plots).
-- These are data for a future Habitat Builder / validator; nothing here enforces rules yet.

local Config = require(script.Parent.WorldConfig)
local G = require(script.Parent.WorldGeometry)

local L = {}

local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Include
rp.FilterDescendantsInstances = { workspace.Terrain }
rp.IgnoreWater = true

function L.groundY(x: number, z: number): number
	local hit = workspace:Raycast(Vector3.new(x, 300, z), Vector3.new(0, -600, 0), rp)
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

function L.Build()
	local root = folder(workspace, "WRP_World")
	root:SetAttribute("WorldVersion", Config.Version)
	root:SetAttribute("Seed", Config.Seed)
	root:SetAttribute("Status", "PROPOSED: world foundation prototype, not accepted")
	local env = folder(root, "WorldEnvironment")
	env:SetAttribute("Purpose", "Provided by the game: terrain, river, hills, natural vegetation, world trails, spawn")
	local player = folder(root, "PlayerBuilt")
	player:SetAttribute("Purpose", "Reserved for player-authored Habitat Builder content. Empty in the world foundation.")
	local layout = folder(root, "Layout")
	for _, c in layout:GetChildren() do
		c:Destroy()
	end

	-- Player-built environment: buildable plots
	local plots = folder(layout, "SanctuaryPlots")
	for _, p in Config.Plots do
		local cx, cz = (p.x0 + p.x1) / 2, (p.z0 + p.z1) / 2
		zonePart(plots, p.name, CFrame.new(cx, L.groundY(cx, cz) + 20, cz), Vector3.new(p.x1 - p.x0, 70, p.z1 - p.z0), {
			ZoneKind = "BuildablePlot",
			BuildRule = "Buildable",
			Unlocked = p.unlocked,
			Context = p.context,
			AreaSqStuds = (p.x1 - p.x0) * (p.z1 - p.z0),
		})
	end

	-- World environment zones
	local wz = folder(layout, "WorldZones")
	local sp = Config.Spawn
	local sy = L.groundY(sp.X, sp.Z)
	zonePart(wz, "ArrivalHub", CFrame.new(sp.X, sy + 15, sp.Z), Vector3.new(Config.ArrivalRadius * 2, 40, Config.ArrivalRadius * 2), {
		ZoneKind = "WorldEnvironment", BuildRule = "NoBuild", Notes = "Arrival clearing and spawn",
	})
	local g = Config.Grove
	local gx, gz = (g.x0 + g.x1) / 2, (g.z0 + g.z1) / 2
	zonePart(wz, "CentralForestGrove", CFrame.new(gx, L.groundY(gx, gz) + 30, gz), Vector3.new(g.x1 - g.x0, 90, g.z1 - g.z0), {
		ZoneKind = "WorldEnvironment", BuildRule = "NoBuild", Notes = "Natural forest anchor crossed by the arrival and viewpoint trails",
	})
	zonePart(wz, "RimHills", CFrame.new(0, -60, 0), Vector3.new(1, 1, 1), {
		ZoneKind = "WorldEnvironment", BuildRule = "NoBuild",
		Notes = ("Surrounding hills: WorldGeometry.rimDistance > %d. Rule-based, not a box."):format(Config.RimStart),
	})
	local rf = folder(wz, "RiparianCorridor")
	for z = -512, 480, 32 do
		local xa, xb = G.riverX(z), G.riverX(z + 32)
		local hw = math.max(G.riverHalfWidth(z), G.riverHalfWidth(z + 32))
		local mid = Vector3.new((xa + xb) / 2, Config.WaterLevel + 10, z + 16)
		local len = math.sqrt((xb - xa) ^ 2 + 32 ^ 2)
		zonePart(rf, ("Riparian_%+04d"):format(z), CFrame.lookAt(mid, mid + Vector3.new(xb - xa, 0, 32)),
			Vector3.new((hw + Config.River.bank + 20) * 2, 40, len + 2), {
				ZoneKind = "WorldEnvironment", BuildRule = "RiverbankRestricted",
				Notes = "River, banks and riparian buffer. Whether bridges/boardwalks may be built here is OPEN.",
			})
	end
	local tf = folder(wz, "WorldTrails")
	for name, poly in G.trails() do
		local f = folder(tf, "Trail_" .. name)
		for i = 1, #poly - 1 do
			local a, b = poly[i], poly[i + 1]
			local pa = Vector3.new(a[1], L.groundY(a[1], a[2]), a[2])
			local pb = Vector3.new(b[1], L.groundY(b[1], b[2]), b[2])
			local mid = (pa + pb) / 2
			zonePart(f, ("%s_%02d"):format(name, i), CFrame.lookAt(mid, pb), Vector3.new(Config.TrailHalfWidth * 2, 8, (pb - pa).Magnitude), {
				ZoneKind = "WorldEnvironment", BuildRule = "NoBuild",
			})
		end
	end
	local vp = Config.Viewpoint
	zonePart(wz, "Viewpoint_WestRim", CFrame.new(vp.X, L.groundY(vp.X, vp.Z) + 5, vp.Z), Vector3.new(30, 20, 30), {
		ZoneKind = "WorldEnvironment", BuildRule = "NoBuild", Notes = "Natural lookout over the valley",
	})
	local fz = Config.Ford.z
	zonePart(wz, "Ford_Crossing", CFrame.new(G.riverX(fz), Config.WaterLevel, fz), Vector3.new(G.riverHalfWidth(fz) * 2 + 8, 10, Config.Ford.halfLength * 2), {
		ZoneKind = "WorldEnvironment", BuildRule = "NoBuild", Notes = "Shallow natural ford with stepping stones",
	})

	-- Spawn: a flat natural stone at the arrival clearing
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

	-- Invisible boundary walls just inside the world edge
	local bf = folder(env, "Boundaries")
	for _, c in bf:GetChildren() do
		c:Destroy()
	end
	local E = Config.Half - 4
	for _, d in { { E, 0, 2, 1024 }, { -E, 0, 2, 1024 }, { 0, E, 1024, 2 }, { 0, -E, 1024, 2 } } do
		local w = Instance.new("Part")
		w.Name = "BoundaryWall"
		w.Anchored = true
		w.Transparency = 1
		w.CastShadow = false
		w.Size = Vector3.new(d[3], 400, d[4])
		w.Position = Vector3.new(d[1], 150, d[2])
		w.Parent = bf
	end

	-- Ford stepping stones and viewpoint rocks (terrain rock, no extra parts)
	local rng = Random.new(Config.Seed)
	local fx, fhw = G.riverX(fz), G.riverHalfWidth(fz)
	local stones = 0
	for x = fx - fhw - 1, fx + fhw + 1, 3.4 do
		workspace.Terrain:FillBall(Vector3.new(x, Config.WaterLevel - 0.5 + rng:NextNumber(0, 0.4), fz + rng:NextNumber(-1.2, 1.2)), rng:NextNumber(1.3, 1.7), Enum.Material.Rock)
		stones += 1
	end
	local vy = L.groundY(vp.X, vp.Z)
	for i = 1, 5 do
		local a = i * 1.3
		workspace.Terrain:FillBall(Vector3.new(vp.X - 14 + math.cos(a) * 5, vy - 1, vp.Z + math.sin(a) * 12), rng:NextNumber(3, 5), Enum.Material.Rock)
	end
	return { plots = #Config.Plots, stones = stones, spawnY = sy }
end

return L
