-- WRP World Foundation — world-provided vegetation.
-- Places trees and plants ONLY in world-environment areas (hills, central grove, riparian
-- corridor, arrival clearing edge, trail edges). Buildable plots stay empty for the player.
-- Uses the existing models in ServerStorage.WRP_ForestLibrary (forest set asset, not yet
-- accepted); swapping the library later re-skins the world without changing this code.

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

local TREES = {
	Canopy = { "CanopyA", "CanopyB", "CanopyC" },
	Emergent = { "EmergentA", "EmergentB" },
	Understory = { "UnderstoryA", "UnderstoryB", "UnderstoryC" },
	Riverine = { "RiverineA", "RiverineB" },
}

function V.Build()
	local lib = game:GetService("ServerStorage"):WaitForChild("WRP_ForestLibrary")
	local env = workspace.WRP_World.WorldEnvironment
	local old = env:FindFirstChild("Vegetation")
	if old then
		old:Destroy()
	end
	local veg = Instance.new("Folder")
	veg.Name = "Vegetation"
	veg.Parent = env

	local rng = Random.new(Config.Seed + 1)
	local trees: { Vector2 } = {}
	local counts = {}
	local sp = Vector2.new(Config.Spawn.X, Config.Spawn.Z)
	local placedSinceYield = 0

	local function pick(list)
		return list[rng:NextInteger(1, #list)]
	end
	local function shuffle(t)
		for i = #t, 2, -1 do
			local j = rng:NextInteger(1, i)
			t[i], t[j] = t[j], t[i]
		end
	end
	local function farFromTrees(x: number, z: number, d: number): boolean
		local p = Vector2.new(x, z)
		for _, q in trees do
			if (q - p).Magnitude < d then
				return false
			end
		end
		return true
	end
	local function blocked(x: number, z: number, trailClear: number, arrivalClear: number): boolean
		if G.inPlot(x, z, 4) then
			return true
		end
		if math.abs(x) > Config.Half - 12 or math.abs(z) > Config.Half - 12 then
			return true
		end
		if (Vector2.new(x, z) - sp).Magnitude < arrivalClear then
			return true
		end
		return G.trailDist(x, z) < trailClear
	end
	local function jitter(c: Color3, hueK: number): Color3
		local h, s, v = c:ToHSV()
		return Color3.fromHSV((h + rng:NextNumber(-hueK, hueK)) % 1, math.clamp(s * rng:NextNumber(0.93, 1.07), 0, 1), math.clamp(v * rng:NextNumber(0.88, 1.1), 0, 1))
	end
	local function place(group: string, var: string, x: number, y: number, z: number, scale: number, yaw: number?, isPlant: boolean?)
		local f = veg:FindFirstChild(group) or Instance.new("Folder")
		f.Name = group
		f.Parent = veg
		local m = lib[var]:Clone()
		m:ScaleTo(scale)
		m:PivotTo(CFrame.new(x, y - (if isPlant then 0.15 else 0.3 * scale), z) * CFrame.Angles(0, yaw or rng:NextNumber(0, 2 * math.pi), 0))
		for _, p in m:GetChildren() do
			if p:IsA("MeshPart") then
				p.Color = jitter(p.Color, if p.Name == "Wood" then 0 else 0.012)
				if p.Name == "LeavesInner" or isPlant then
					p.CastShadow = false -- inner mass is hidden; small plants add little to shadows
				end
				-- Plants and the hill/ridge trees (seen mostly from far away) use the cheaper mesh LOD.
				-- Measured 2026-12-13: Performance fidelity on vegetation raised the viewpoint view
				-- from 26.7 to 38.1 FPS on the test PC.
				if isPlant or group == "RimForest" or group == "RidgeLine" then
					p.RenderFidelity = Enum.RenderFidelity.Performance
				end
			end
		end
		m.Parent = f
		if not isPlant then
			table.insert(trees, Vector2.new(x, z))
		end
		counts[group] = (counts[group] or 0) + 1
		placedSinceYield += 1
		if placedSinceYield >= 20 then
			placedSinceYield = 0
			task.wait()
		end
	end
	local function mixedTree(pEm: number, pUn: number)
		local r = rng:NextNumber()
		if r < pEm then
			return pick(TREES.Emergent), rng:NextNumber(0.9, 1.15)
		elseif r < pEm + pUn then
			return pick(TREES.Understory), rng:NextNumber(0.9, 1.3)
		end
		return pick(TREES.Canopy), rng:NextNumber(0.9, 1.2)
	end
	local function gridCandidates(x0, x1, z0, z1, step, accept)
		local out = {}
		for x = x0, x1, step do
			for z = z0, z1, step do
				local jx, jz = x + rng:NextNumber(-step * 0.35, step * 0.35), z + rng:NextNumber(-step * 0.35, step * 0.35)
				if accept(jx, jz) then
					table.insert(out, { jx, jz })
				end
			end
		end
		shuffle(out)
		return out
	end
	local function landOK(x: number, z: number, minNormalY: number, riverClear: number)
		local y, mat, nrm = probe(x, z)
		if not y or mat == Enum.Material.Water or y < Config.WaterLevel + 0.4 or nrm.Y < minNormalY then
			return nil
		end
		if math.abs(x - G.riverX(z)) < G.riverHalfWidth(z) + riverClear then
			return nil
		end
		return y
	end

	-- 1. Forest band on the valley-facing lower slopes of the hills
	local n = 0
	for _, c in gridCandidates(-500, 500, -500, 500, 26, function(x, z)
		local d = G.rimDistance(x, z)
		return d > Config.RimStart - 25 and d < Config.RimStart + 65 and math.noise(x / 90, z / 90, 12.3) > -0.2
	end) do
		if n >= Config.Veg.rim then
			break
		end
		local x, z = c[1], c[2]
		if not blocked(x, z, 4.5, Config.ArrivalRadius) and farFromTrees(x, z, 15) then
			local y = landOK(x, z, 0.78, 10)
			if y then
				local var, s = mixedTree(0.18, 0.25)
				place("RimForest", var, x, y, z, s)
				n += 1
			end
		end
	end

	-- 2. Sparse silhouettes along the ridge tops
	n = 0
	for _, c in gridCandidates(-500, 500, -500, 500, 52, function(x, z)
		local d = G.rimDistance(x, z)
		return d > Config.RimStart + 75 and d < Config.RimEnd - 5
	end) do
		if n >= Config.Veg.ridge then
			break
		end
		local x, z = c[1], c[2]
		if not blocked(x, z, 4.5, Config.ArrivalRadius) then
			local y = landOK(x, z, 0.7, 10)
			if y then
				place("RidgeLine", if rng:NextNumber() < 0.5 then pick(TREES.Emergent) else pick(TREES.Canopy), x, y, z, rng:NextNumber(1.1, 1.4))
				n += 1
			end
		end
	end

	-- 3. Central forest grove (world anchor)
	n = 0
	local g = Config.Grove
	for _, c in gridCandidates(g.x0 + 6, g.x1 - 6, g.z0 + 6, g.z1 - 6, 17, function(x, z)
		return math.noise(x / 45, z / 45, 3.9) > -0.3
	end) do
		if n >= Config.Veg.grove then
			break
		end
		local x, z = c[1], c[2]
		if not blocked(x, z, 5, Config.ArrivalRadius) and farFromTrees(x, z, 12) then
			local y = landOK(x, z, 0.8, 12)
			if y then
				local var, s = mixedTree(0.15, 0.35)
				place("CentralGrove", var, x, y, z, s)
				n += 1
			end
		end
	end

	-- 4. Riverine trees along both banks, leaning toward the water
	n = 0
	local zs = {}
	for z = -480, 480, 22 do
		table.insert(zs, z)
	end
	shuffle(zs)
	for _, z0 in zs do
		if n >= Config.Veg.riverine then
			break
		end
		local z = z0 + rng:NextNumber(-6, 6)
		local side = if rng:NextNumber() < 0.5 then -1 else 1
		local cx, hw = G.riverX(z), G.riverHalfWidth(z)
		local x = cx + side * (hw + rng:NextNumber(3, 10))
		if not blocked(x, z, 4, Config.ArrivalRadius) and farFromTrees(x, z, 10) then
			local y, mat, nrm = probe(x, z)
			if y and mat ~= Enum.Material.Water and y > Config.WaterLevel + 0.4 and nrm.Y > 0.72 then
				-- library riverine models lean toward local +X; yaw pi turns that to -X
				local yaw = (if side > 0 then math.pi else 0) + rng:NextNumber(-0.45, 0.45)
				place("Riparian", pick(TREES.Riverine), x, y, z, rng:NextNumber(0.85, 1.15), yaw)
				n += 1
			end
		end
	end

	-- 5. A few large trees framing the arrival clearing
	n = 0
	for i = 0, 11 do
		if n >= Config.Veg.arrivalTrees then
			break
		end
		local a = i * (2 * math.pi / 12) + rng:NextNumber(-0.15, 0.15)
		local r = Config.ArrivalRadius + rng:NextNumber(4, 12)
		local x, z = sp.X + math.cos(a) * r, sp.Y + math.sin(a) * r
		if G.trailDist(x, z) > 7 and not G.inPlot(x, z, 4) then
			local y = landOK(x, z, 0.75, 10)
			if y then
				local var, s = mixedTree(0.35, 0)
				place("ArrivalFrame", var, x, y, z, s)
				n += 1
			end
		end
	end

	-- 6. Plants: pandan at the water edge, ferns on the banks, ferns/shrubs along world trails
	local function plantRun(group: string, cap: number, gen, choose)
		local k, tries = 0, 0
		while k < cap and tries < cap * 12 do
			tries += 1
			local x, z, allowWaterEdge = gen()
			if not G.inPlot(x, z, 2) and G.trailDist(x, z) > 3.3 and (Vector2.new(x, z) - sp).Magnitude > 10
				and math.abs(x) < Config.Half - 12 and math.abs(z) < Config.Half - 12 then
				local y, mat, nrm = probe(x, z)
				local minY = if allowWaterEdge then Config.WaterLevel - 0.2 else Config.WaterLevel + 0.4
				if y and mat ~= Enum.Material.Water and y > minY and nrm.Y > 0.7 then
					place(group, choose(), x, y, z, rng:NextNumber(0.85, 1.35), nil, true)
					k += 1
				end
			end
		end
	end
	plantRun("RiverEdgePlants", Config.Veg.pandan, function()
		local z = rng:NextNumber(-480, 480)
		local s = if rng:NextNumber() < 0.5 then -1 else 1
		return G.riverX(z) + s * (G.riverHalfWidth(z) + rng:NextNumber(-0.5, 4)), z, true
	end, function()
		return "PandanA"
	end)
	plantRun("RiverEdgePlants", Config.Veg.riparianFern, function()
		local z = rng:NextNumber(-480, 480)
		local s = if rng:NextNumber() < 0.5 then -1 else 1
		return G.riverX(z) + s * (G.riverHalfWidth(z) + rng:NextNumber(6, 16)), z, false
	end, function()
		return if rng:NextNumber() < 0.5 then "FernA" else "FernB"
	end)
	local trailPts = {}
	for _, poly in G.trails() do
		for i = 1, #poly - 1 do
			local a, b = poly[i], poly[i + 1]
			local len = math.sqrt((b[1] - a[1]) ^ 2 + (b[2] - a[2]) ^ 2)
			for t = 0, len, 6 do
				local u = t / len
				table.insert(trailPts, { a[1] + (b[1] - a[1]) * u, a[2] + (b[2] - a[2]) * u, (b[1] - a[1]) / len, (b[2] - a[2]) / len })
			end
		end
	end
	shuffle(trailPts)
	local ti = 0
	plantRun("TrailEdgePlants", Config.Veg.trailPlants, function()
		ti = ti % #trailPts + 1
		local p = trailPts[ti]
		local off = (if rng:NextNumber() < 0.5 then -1 else 1) * rng:NextNumber(3.6, 7)
		return p[1] - p[4] * off, p[2] + p[3] * off, false
	end, function()
		local r = rng:NextNumber()
		return if r < 0.35 then "FernA" elseif r < 0.65 then "FernB" elseif r < 0.83 then "ShrubA" else "ShrubB"
	end)

	return counts
end

return V
