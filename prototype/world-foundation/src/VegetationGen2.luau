-- WRP World Foundation — rainforest vegetation layers (v0.2).
-- Driven by the forest-density field (WorldGeometry.forestDensity): canopy + emergent layer,
-- mid-storey trees, riverine forest along both banks, understory palms and a ground layer
-- (aroids, rattan-like palm clumps, ferns, shrubs, pandan at the water edge).
-- Buildable plots, trails, the arrival clearing and the viewpoint stay open.
-- Trees: ServerStorage.WRP_ForestLibrary2 (set v2). Ferns, shrubs, pandan: WRP_ForestLibrary (set v1).

local Config = require(script.Parent.WorldConfig)
local G = require(script.Parent.WorldGeometry)

local V = {}

local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Include
rp.FilterDescendantsInstances = { workspace.Terrain }

local function probe(x: number, z: number)
	local hit = workspace:Raycast(Vector3.new(x, 300, z), Vector3.new(0, -600, 0), rp)
	if not hit then
		return nil
	end
	return hit.Position.Y, hit.Material, hit.Normal
end

-- Simple spatial hash for spacing checks.
local function newGrid(cell: number)
	local cells = {}
	local g = {}
	local function key(cx, cz)
		return cx * 100000 + cz
	end
	function g.add(x, z, r)
		local k = key(math.floor(x / cell), math.floor(z / cell))
		cells[k] = cells[k] or {}
		table.insert(cells[k], { x, z, r })
	end
	function g.clear(x, z, r): boolean
		local cx, cz = math.floor(x / cell), math.floor(z / cell)
		for i = -2, 2 do
			for j = -2, 2 do
				local b = cells[key(cx + i, cz + j)]
				if b then
					for _, p in b do
						local dx, dz = p[1] - x, p[2] - z
						if dx * dx + dz * dz < (r + p[3]) ^ 2 then
							return false
						end
					end
				end
			end
		end
		return true
	end
	return g
end

function V.Build()
	local SS = game:GetService("ServerStorage")
	local lib2 = SS:WaitForChild("WRP_ForestLibrary2")
	local lib1 = SS:WaitForChild("WRP_ForestLibrary")
	local env = workspace.WRP_World.WorldEnvironment
	local old = env:FindFirstChild("Vegetation")
	if old then
		old:Destroy()
	end
	local veg = Instance.new("Folder")
	veg.Name = "Vegetation"
	veg:SetAttribute("Version", Config.Version)
	veg.Parent = env

	local C = Config.Veg2
	local WL = Config.WaterLevel
	local rng = Random.new(Config.Seed + 2)
	local crowns, trunks, plants = newGrid(30), newGrid(12), newGrid(6)
	local counts = {}
	local sinceYield = 0

	local function pick(list)
		return list[rng:NextInteger(1, #list)]
	end
	local function shuffle(t)
		for i = #t, 2, -1 do
			local j = rng:NextInteger(1, i)
			t[i], t[j] = t[j], t[i]
		end
	end
	local function jitter(c: Color3, hueK: number): Color3
		local h, s, v = c:ToHSV()
		return Color3.fromHSV((h + rng:NextNumber(-hueK, hueK)) % 1, math.clamp(s * rng:NextNumber(0.92, 1.08), 0, 1), math.clamp(v * rng:NextNumber(0.86, 1.12), 0, 1))
	end
	local function folder(name: string): Folder
		local f = veg:FindFirstChild(name) or Instance.new("Folder")
		f.Name = name
		f.Parent = veg
		return f :: Folder
	end
	-- shadow: "all" | "crown" (wood + upper foliage) | "none"
	local function place(group: string, model: Model, x: number, y: number, z: number, scale: number, yaw: number, shadow: string, perf: boolean, isPlant: boolean?)
		local m = model:Clone()
		m:ScaleTo(scale)
		m:PivotTo(CFrame.new(x, y - (if isPlant then 0.15 else 0.3 * scale), z) * CFrame.Angles(0, yaw, 0))
		for _, p in m:GetChildren() do
			if p:IsA("MeshPart") then
				p.Color = jitter(p.Color, if p.Name == "Wood" then 0 else 0.014)
				p.CastShadow = shadow == "all" or (shadow == "crown" and p.Name ~= "FoliageLow")
				if perf then
					p.RenderFidelity = Enum.RenderFidelity.Performance
				end
			end
		end
		m.Parent = folder(group)
		counts[group] = (counts[group] or 0) + 1
		sinceYield += 1
		if sinceYield >= 25 then
			sinceYield = 0
			task.wait()
		end
	end
	local function ground(x: number, z: number, minY: number, minNormalY: number)
		local y, mat, nrm = probe(x, z)
		if not y or mat == Enum.Material.Water or y < minY or nrm.Y < minNormalY then
			return nil
		end
		return y
	end
	local function openArea(x: number, z: number): boolean
		if G.plotDist(x, z) < Config.Forest.plotMargin then
			return true
		end
		if G.trailDist(x, z) < Config.Forest.trailClear then
			return true
		end
		local sp = Config.Spawn
		return math.sqrt((x - sp.X) ^ 2 + (z - sp.Z) ^ 2) < Config.ArrivalRadius + 4
	end
	local function inWorld(x: number, z: number): boolean
		return math.abs(x) < Config.Half - 14 and math.abs(z) < Config.Half - 14
	end

	-- 1. Riverine forest along both banks (claimed first so the banks stay riverine)
	local n = 0
	local zs = {}
	for z = -496, 496, 12 do
		table.insert(zs, z)
	end
	shuffle(zs)
	for _, z0 in zs do
		for _, side in { -1, 1 } do
			if n < C.riverine and rng:NextNumber() < 0.62 then
				local z = z0 + rng:NextNumber(-4, 4)
				local x = G.riverX(z) + side * (G.riverHalfWidth(z) + rng:NextNumber(3, 11))
				if inWorld(x, z) and not openArea(x, z) and crowns.clear(x, z, 4.5) then
					local y = ground(x, z, WL + 0.4, 0.7)
					if y then
						local yaw = (if side > 0 then math.pi else 0) + rng:NextNumber(-0.45, 0.45)
						place("Riverine", lib2[pick({ "RiverineA", "RiverineB" })], x, y, z, rng:NextNumber(0.85, 1.2), yaw, "all", G.trailDist(x, z) > C.closeRange)
						crowns.add(x, z, 4.5)
						trunks.add(x, z, 1.8)
						n += 1
					end
				end
			end
		end
	end

	-- 2. Emergent and canopy layer. Candidates are ranked by forest density (with some
	-- randomness), so the densest parts of the forest close up first and thinner areas
	-- are left as natural light gaps.
	local cand = {}
	local it = 0
	for x = -500, 500, 11 do
		for z = -500, 500, 11 do
			local jx, jz = x + rng:NextNumber(-4.5, 4.5), z + rng:NextNumber(-4.5, 4.5)
			local d = G.forestDensity(jx, jz)
			if d > 0.2 then
				table.insert(cand, { jx, jz, d, d * rng:NextNumber(0.72, 1) })
			end
			it += 1
			if it % 1500 == 0 then
				task.wait()
			end
		end
	end
	table.sort(cand, function(a, b)
		return a[4] > b[4]
	end)
	local emergents = newGrid(40)
	n = 0
	for _, c in cand do
		if n >= C.emergents then
			break
		end
		local x, z, d = c[1], c[2], c[3]
		local s = rng:NextNumber(C.emergentScale[1], C.emergentScale[2])
		local r = C.crownSpacing * s * 1.2
		-- crowns may overhang a plot edge only a little: the build space stays open to the sky
		if d > 0.6 and inWorld(x, z) and G.plotDist(x, z) > 16 * s and rng:NextNumber() < 0.35 and emergents.clear(x, z, C.emergentMinDist / 2) and crowns.clear(x, z, r) then
			local y = ground(x, z, WL + 0.6, 0.8)
			if y then
				local near = G.trailDist(x, z) < C.closeRange or G.plotDist(x, z) < 30
				place("Emergent", lib2[pick({ "EmergentA", "EmergentB" })], x, y, z, s, rng:NextNumber(0, 2 * math.pi), "all", not near)
				emergents.add(x, z, C.emergentMinDist / 2)
				crowns.add(x, z, r)
				trunks.add(x, z, 2.6 * s)
				n += 1
			end
		end
	end
	n = 0
	for _, c in cand do
		if n >= C.canopy then
			break
		end
		local x, z = c[1], c[2]
		local deep = G.smooth((math.min(G.trailDist(x, z), G.plotDist(x, z)) - 25) / 35)
		local lo = C.canopyScaleNear[1] + (C.canopyScaleDeep[1] - C.canopyScaleNear[1]) * deep
		local hi = C.canopyScaleNear[2] + (C.canopyScaleDeep[2] - C.canopyScaleNear[2]) * deep
		local s = rng:NextNumber(lo, hi)
		local r = C.crownSpacing * s
		if inWorld(x, z) and G.plotDist(x, z) > 9 * s and crowns.clear(x, z, r) then
			local y = ground(x, z, WL + 0.6, 0.8)
			if y then
				local near = G.trailDist(x, z) < C.closeRange or G.plotDist(x, z) < 30
				place("Canopy", lib2[pick({ "CanopyA", "CanopyB", "CanopyC" })], x, y, z, s, rng:NextNumber(0, 2 * math.pi), "all", not near)
				crowns.add(x, z, r)
				trunks.add(x, z, 1.8 * s)
				n += 1
			end
		end
	end

	-- Eye-level view band: along trails and around plot edges (see Config.Veg2.viewBand*).
	local function inViewBand(x: number, z: number): boolean
		return G.trailDist(x, z) < C.viewBandTrail or G.plotDist(x, z) < C.viewBandPlot
	end

	-- 3. Mid-storey trees: fill under and between crowns, mostly in the view band where the
	-- player looks into the forest from a trail or a plot
	cand = {}
	for x = -500, 500, 13 do
		for z = -500, 500, 13 do
			local jx, jz = x + rng:NextNumber(-5, 5), z + rng:NextNumber(-5, 5)
			local d = G.forestDensity(jx, jz)
			if d > 0.05 and rng:NextNumber() < (if inViewBand(jx, jz) then d * 0.6 + 0.3 else d * 0.22) then
				table.insert(cand, { jx, jz })
			end
			it += 1
			if it % 1500 == 0 then
				task.wait()
			end
		end
	end
	shuffle(cand)
	n = 0
	for _, c in cand do
		if n >= C.mid then
			break
		end
		local x, z = c[1], c[2]
		if inWorld(x, z) and trunks.clear(x, z, 3.5) then
			local y = ground(x, z, WL + 0.6, 0.78)
			if y then
				place("MidStorey", lib2[pick({ "MidA", "MidB" })], x, y, z, rng:NextNumber(C.midScale[1], C.midScale[2]), rng:NextNumber(0, 2 * math.pi), "crown", true)
				trunks.add(x, z, 1.2)
				n += 1
			end
		end
	end

	-- 4. Understory palms, mostly in the view band
	cand = {}
	for x = -500, 500, 9 do
		for z = -500, 500, 9 do
			local jx, jz = x + rng:NextNumber(-3.5, 3.5), z + rng:NextNumber(-3.5, 3.5)
			local d = G.forestDensity(jx, jz)
			if d > 0.08 then
				if rng:NextNumber() < (if inViewBand(jx, jz) then 0.55 * d + 0.2 else 0.08 * d) then
					table.insert(cand, { jx, jz })
				end
			end
			it += 1
			if it % 1500 == 0 then
				task.wait()
			end
		end
	end
	shuffle(cand)
	n = 0
	for _, c in cand do
		if n >= C.palms then
			break
		end
		local x, z = c[1], c[2]
		if inWorld(x, z) and trunks.clear(x, z, 2.2) then
			local y = ground(x, z, WL + 0.6, 0.75)
			if y then
				place("Palms", lib2[if rng:NextNumber() < 0.6 then "PalmA" else "PalmB"], x, y, z, rng:NextNumber(C.palmScale[1], C.palmScale[2]), rng:NextNumber(0, 2 * math.pi), "none", true)
				trunks.add(x, z, 0.8)
				n += 1
			end
		end
	end

	-- 5. Ground layer: trail edges, forest edges around plots, and a scatter under the forest
	local caps = { AroidA = C.aroids, PalmClumpA = C.palmClumps, Fern = C.ferns, Shrub = C.shrubs }
	local used = { AroidA = 0, PalmClumpA = 0, Fern = 0, Shrub = 0 }
	cand = {}
	for x = -500, 500, 6 do
		for z = -500, 500, 6 do
			local jx, jz = x + rng:NextNumber(-2.5, 2.5), z + rng:NextNumber(-2.5, 2.5)
			local td = G.trailDist(jx, jz)
			if td > 3.4 then
				local pd = G.plotDist(jx, jz)
				local score = (if td < 9 then 0.6 elseif td < 20 then 0.3 else 0) + (if pd > 2 and pd < 28 then 0.4 else 0)
				if score > 0 or rng:NextNumber() < 0.14 then
					local d = if score > 0 then 1 else G.forestDensity(jx, jz)
					if rng:NextNumber() < (score + 0.15 * d) * 0.5 then
						table.insert(cand, { jx, jz })
					end
				end
			end
			it += 1
			if it % 1500 == 0 then
				task.wait()
			end
		end
	end
	shuffle(cand)
	for _, c in cand do
		local x, z = c[1], c[2]
		local r = rng:NextNumber()
		local kind = if r < 0.25 then "AroidA" elseif r < 0.45 then "PalmClumpA" elseif r < 0.85 then "Fern" else "Shrub"
		if used[kind] < caps[kind] and inWorld(x, z) and G.plotDist(x, z) > 2 and plants.clear(x, z, 1.2) and trunks.clear(x, z, 0.6) then
			local sp = Config.Spawn
			if math.sqrt((x - sp.X) ^ 2 + (z - sp.Z) ^ 2) > 10 then
				local y = ground(x, z, WL + 0.4, 0.72)
				if y then
					local model = if kind == "AroidA" then lib2.AroidA
						elseif kind == "PalmClumpA" then lib2.PalmClumpA
						elseif kind == "Fern" then lib1[if rng:NextNumber() < 0.5 then "FernA" else "FernB"]
						else lib1[if rng:NextNumber() < 0.5 then "ShrubA" else "ShrubB"]
					place("GroundLayer", model, x, y, z, rng:NextNumber(1.0, 1.6), rng:NextNumber(0, 2 * math.pi), "none", true, true)
					plants.add(x, z, 1.2)
					used[kind] += 1
				end
			end
		end
	end

	-- 6. Pandan at the water's edge
	n = 0
	local tries = 0
	while n < C.pandan and tries < C.pandan * 15 do
		tries += 1
		local z = rng:NextNumber(-490, 490)
		local side = if rng:NextNumber() < 0.5 then -1 else 1
		local x = G.riverX(z) + side * (G.riverHalfWidth(z) + rng:NextNumber(-0.5, 4))
		if inWorld(x, z) and G.plotDist(x, z) > 2 and G.trailDist(x, z) > 3.4 and plants.clear(x, z, 1.4) then
			local y = ground(x, z, WL - 0.2, 0.7)
			if y then
				place("RiverEdge", lib1.PandanA, x, y, z, rng:NextNumber(0.85, 1.35), rng:NextNumber(0, 2 * math.pi), "none", true, true)
				plants.add(x, z, 1.4)
				n += 1
			end
		end
	end

	for k, v in used do
		counts["Ground_" .. k] = v
	end
	return counts
end

return V
