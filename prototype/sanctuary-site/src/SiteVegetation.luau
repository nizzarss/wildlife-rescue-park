-- WRP Sanctuary Site — natural vegetation.
-- Two kinds:
--   WorldForest:    the dense forest frame outside the player's land and on the mountains
--                   (part of the world, not editable). Trees grow larger away from the land.
--   NaturalOnLand:  what already grows on the raw land — riverine trees, groves, lone trees,
--                   palms and plants. Each carries NaturalId and Editable = true so a later
--                   builder can move or fell it (PO-1213-04). The land stays mostly open.
-- Trees: ServerStorage.WRP_ForestLibrary2 (set v2). Ferns, shrubs, pandan: WRP_ForestLibrary (set v1).

local Config = require(script.Parent.SiteConfig)
local G = require(script.Parent.SiteGeometry)

local V = {}

local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Include
rp.FilterDescendantsInstances = { workspace.Terrain }

local function probe(x: number, z: number)
	local hit = workspace:Raycast(Vector3.new(x, 400, z), Vector3.new(0, -800, 0), rp)
	if not hit then
		return nil
	end
	return hit.Position.Y, hit.Material, hit.Normal
end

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
	local world = Instance.new("Folder")
	world.Name = "WorldForest"
	world:SetAttribute("Editable", false)
	world.Parent = veg
	local land = Instance.new("Folder")
	land.Name = "NaturalOnLand"
	land:SetAttribute("Editable", true)
	land:SetAttribute("Notes", "Natural objects on the player's land: can be moved or felled (PO-1213-04). Builder rules: OPEN.")
	land.Parent = veg

	local C = Config.Veg
	local WL = Config.WaterLevel
	local Half = Config.Half
	local rng = Random.new(Config.Seed + 3)
	local crowns, trunks, plants = newGrid(40), newGrid(12), newGrid(6)
	local counts = {}
	local sinceYield = 0
	local nid = 0

	local function pick(list)
		return list[rng:NextInteger(1, #list)]
	end
	local function jitter(c: Color3, hueK: number): Color3
		local h, s, v = c:ToHSV()
		return Color3.fromHSV((h + rng:NextNumber(-hueK, hueK)) % 1, math.clamp(s * rng:NextNumber(0.92, 1.08), 0, 1), math.clamp(v * rng:NextNumber(0.86, 1.12), 0, 1))
	end
	local function sub(parent: Instance, name: string): Folder
		local f = parent:FindFirstChild(name) or Instance.new("Folder")
		f.Name = name
		f.Parent = parent
		return f :: Folder
	end
	-- Tall canopy trees are set deeper into the ground (fraction of their height) so their crowns
	-- sit lower: a forest wall at the edge instead of long bare trunks; open-grown trees on the land
	-- get broader, lower silhouettes. Bark is darkened a little, more in the world forest.
	local SINK = { ["WorldForest/Canopy"] = 0.25, ["WorldForest/Emergent"] = 0.2, ["NaturalOnLand/Groves"] = 0.15, ["NaturalOnLand/LoneTrees"] = 0.12 }
	local BARK = Color3.fromRGB(64, 54, 44)
	-- shadow: "all" | "crown" (wood + upper foliage) | "none"
	local function place(parent: Instance, group: string, kind: string?, model: Model, x: number, y: number, z: number, scale: number, shadow: string, perf: boolean, isPlant: boolean?)
		local m = model:Clone()
		m:ScaleTo(scale)
		local sink = if isPlant then 0.15 else 0.3 * scale
		local tall = string.match(model.Name, "^Canopy") or string.match(model.Name, "^Emergent")
		if tall then
			sink += (SINK[parent.Name .. "/" .. group] or 0) * (model:GetAttribute("NativeHeight") or 30) * scale
		end
		m:PivotTo(CFrame.new(x, y - sink, z) * CFrame.Angles(0, rng:NextNumber(0, 2 * math.pi), 0))
		local barkK = if parent.Name == "WorldForest" then 0.4 else 0.25
		for _, p in m:GetChildren() do
			if p:IsA("MeshPart") then
				p.Color = if p.Name == "Wood" then jitter(p.Color:Lerp(BARK, barkK), 0) else jitter(p.Color, 0.014)
				p.CastShadow = shadow == "all" or (shadow == "crown" and p.Name ~= "FoliageLow")
				if perf then
					p.RenderFidelity = Enum.RenderFidelity.Performance
				end
			end
		end
		if kind then
			nid += 1
			m:SetAttribute("NaturalId", ("N%04d"):format(nid))
			m:SetAttribute("NaturalKind", kind)
			m:SetAttribute("Editable", true)
		end
		m.Parent = sub(parent, group)
		local key = parent.Name .. "/" .. group
		counts[key] = (counts[key] or 0) + 1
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
	local function inMap(x: number, z: number): boolean
		return math.abs(x) < Half - 16 and math.abs(z) < Half - 16
	end

	-- Places that stay free of tall trees
	local Lk = Config.Lookout
	local lookDir = Vector2.new(Lk.lookAt.X - Lk.x, Lk.lookAt.Y - Lk.z).Unit
	local cosCone = math.cos(math.rad(C.lookoutCone))
	local function inLookoutView(x: number, z: number): boolean
		local dx, dz = x - Lk.x, z - Lk.z
		local d = math.sqrt(dx * dx + dz * dz)
		if d < Lk.radius + 6 then
			return true
		end
		if d > C.lookoutRange then
			return false
		end
		return (dx * lookDir.X + dz * lookDir.Y) / d > cosCone
	end
	local Wf = Config.Waterfall
	local zc = G.cliffZ(Wf.x)
	local function nearWaterfall(x: number, z: number): boolean
		-- the cliff face, plunge pool and the view of the fall from the valley
		return z > zc - 8 and z < zc + 150 and math.abs(x - Wf.x) < 70
	end
	local Gt = Config.Gate
	local function nearEntrance(x: number, z: number): boolean
		if math.sqrt((x - Gt.x) ^ 2 + (z - Gt.z) ^ 2) < Gt.clearing + 8 then
			return true
		end
		return (G.Road.dist(x, z)) < Config.Road.halfWidth + 5
	end
	local function tallTreeOk(x: number, z: number): boolean
		return inMap(x, z) and not inLookoutView(x, z) and not nearWaterfall(x, z) and not nearEntrance(x, z)
	end

	-- 1. World forest frame: candidates outside the land, the ones near its edge first ---------
	local cand = {}
	local it = 0
	for x = -Half + 16, Half - 16, 19 do
		for z = -Half + 16, Half - 16, 19 do
			local jx, jz = x + rng:NextNumber(-7, 7), z + rng:NextNumber(-7, 7)
			local pd = G.propDist(jx, jz)
			if pd > 6 then
				local near = 1 - G.smooth(pd / 320)
				table.insert(cand, { jx, jz, pd, near * 0.75 + rng:NextNumber(0, 0.25) })
			end
			it += 1
			if it % 2000 == 0 then
				task.wait()
			end
		end
	end
	table.sort(cand, function(a, b)
		return a[4] > b[4]
	end)
	local emergents = newGrid(60)
	local n = 0
	for _, c in cand do
		if n >= C.frameEmergent then
			break
		end
		local x, z, pd = c[1], c[2], c[3]
		local s = rng:NextNumber(1.6, 2.1) + 0.4 * G.smooth(pd / 300)
		if pd > 20 and rng:NextNumber() < 0.3 and tallTreeOk(x, z) and emergents.clear(x, z, 40) and crowns.clear(x, z, 11 * s) then
			local y = ground(x, z, WL + 0.6, 0.78)
			if y then
				place(world, "Emergent", nil, lib2[pick({ "EmergentA", "EmergentB" })], x, y, z, s, "all", pd > 60)
				emergents.add(x, z, 40)
				crowns.add(x, z, 11 * s)
				trunks.add(x, z, 2.6 * s)
				n += 1
			end
		end
	end
	n = 0
	for _, c in cand do
		if n >= C.frameCanopy then
			break
		end
		local x, z, pd = c[1], c[2], c[3]
		local s = 1.45 + 1.25 * G.smooth(pd / 300) + rng:NextNumber(-0.15, 0.15)
		if tallTreeOk(x, z) and crowns.clear(x, z, 10 * s) then
			local y = ground(x, z, WL + 0.6, 0.76)
			if y then
				place(world, "Canopy", nil, lib2[pick({ "CanopyA", "CanopyB", "CanopyC" })], x, y, z, s, "all", pd > 60)
				crowns.add(x, z, 10 * s)
				trunks.add(x, z, 1.8 * s)
				n += 1
			end
		end
	end
	-- mid-storey and palms in the band the player sees from the land
	local function band(lo: number, hi: number, step: number, keep: number)
		local out = {}
		for x = -Half + 16, Half - 16, step do
			for z = -Half + 16, Half - 16, step do
				local jx, jz = x + rng:NextNumber(-step / 2, step / 2), z + rng:NextNumber(-step / 2, step / 2)
				local pd = G.propDist(jx, jz)
				if pd > lo and pd < hi and rng:NextNumber() < keep then
					table.insert(out, { jx, jz, pd })
				end
				it += 1
				if it % 2000 == 0 then
					task.wait()
				end
			end
		end
		for i = #out, 2, -1 do
			local j = rng:NextInteger(1, i)
			out[i], out[j] = out[j], out[i]
		end
		return out
	end
	n = 0
	for _, c in band(-10, 60, 10, 0.55) do
		if n >= C.frameMid then
			break
		end
		local x, z = c[1], c[2]
		if tallTreeOk(x, z) and trunks.clear(x, z, 4) then
			local y = ground(x, z, WL + 0.6, 0.74)
			if y then
				place(world, "MidStorey", nil, lib2[pick({ "MidA", "MidB" })], x, y, z, rng:NextNumber(1.4, 2.0), "crown", true)
				trunks.add(x, z, 1.3)
				n += 1
			end
		end
	end
	n = 0
	for _, c in band(-12, 45, 9, 0.5) do
		if n >= C.framePalms then
			break
		end
		local x, z = c[1], c[2]
		if inMap(x, z) and not nearEntrance(x, z) and not inLookoutView(x, z) and trunks.clear(x, z, 2.4) then
			local y = ground(x, z, WL + 0.6, 0.74)
			if y then
				place(world, "Palms", nil, lib2[if rng:NextNumber() < 0.6 then "PalmA" else "PalmB"], x, y, z, rng:NextNumber(1.0, 1.5), "none", true)
				trunks.add(x, z, 0.8)
				n += 1
			end
		end
	end

	-- 2. Riverine trees and pandan along the water --------------------------------------------
	local R = Config.River
	local waters = {
		{ path = G.Main, hw = function(f)
			return R.halfWidthStart + (R.halfWidthEnd - R.halfWidthStart) * f
		end, weight = 0.62 },
		{ path = G.Upper, hw = function()
			return Config.UpperRiver.halfWidth
		end, weight = 0.12 },
		{ path = G.Oxbow, hw = function()
			return Config.Oxbow.halfWidth
		end, weight = 0.12 },
		{ path = G.Trib, hw = function()
			return Config.Tributary.halfWidth
		end, weight = 0.14 },
	}
	local function waterPoint(offsetLo: number, offsetHi: number)
		local r = rng:NextNumber()
		local w = waters[1]
		for _, cand2 in waters do
			if r < cand2.weight then
				w = cand2
				break
			end
			r -= cand2.weight
		end
		local f = rng:NextNumber(0.01, 0.99)
		local a, b = w.path.at(math.max(f - 0.004, 0)), w.path.at(math.min(f + 0.004, 1))
		local t = b - a
		if t.Magnitude < 1e-3 then
			return nil
		end
		t = t.Unit
		local side = if rng:NextNumber() < 0.5 then -1 else 1
		local p = w.path.at(f) + Vector2.new(-t.Y, t.X) * side * (w.hw(f) * 1.1 + rng:NextNumber(offsetLo, offsetHi))
		return p.X, p.Y
	end
	n = 0
	local tries = 0
	while n < C.riverine and tries < C.riverine * 20 do
		tries += 1
		local x, z = waterPoint(5, 14)
		if x and tallTreeOk(x, z) and crowns.clear(x, z, 5) and trunks.clear(x, z, 3) then
			local y = ground(x, z, WL + 0.4, 0.72)
			if y then
				local onLand = G.propDist(x, z) < 0
				place(if onLand then land else world, "Riverine", if onLand then "RiverTree" else nil, lib2[pick({ "RiverineA", "RiverineB" })], x, y, z, rng:NextNumber(0.9, 1.3), "all", false)
				crowns.add(x, z, 5)
				trunks.add(x, z, 2)
				n += 1
			end
		end
	end
	n, tries = 0, 0
	while n < C.pandan and tries < C.pandan * 20 do
		tries += 1
		local x, z = waterPoint(-1, 3)
		if x and inMap(x, z) and not nearEntrance(x, z) and plants.clear(x, z, 1.6) then
			local y = ground(x, z, WL - 0.2, 0.7)
			if y then
				local onLand = G.propDist(x, z) < 0
				place(if onLand then land else world, "Pandan", if onLand then "Pandan" else nil, lib1.PandanA, x, y, z, rng:NextNumber(0.85, 1.35), "none", true, true)
				plants.add(x, z, 1.6)
				n += 1
			end
		end
	end

	-- 3. Groves and lone trees on the player's land ---------------------------------------------
	local function landSpotOk(x: number, z: number, margin: number): boolean
		if G.propDist(x, z) > -margin then
			return false
		end
		if not tallTreeOk(x, z) then
			return false
		end
		local dM = G.Main.dist(x, z)
		return dM > R.halfWidthEnd + 22
	end
	local plantsUsed = 0
	local function plant(x: number, z: number, parent: Instance, group: string): boolean
		if plantsUsed >= C.plants or not inMap(x, z) or nearEntrance(x, z) then
			return false
		end
		if not (plants.clear(x, z, 1.3) and trunks.clear(x, z, 0.6)) then
			return false
		end
		local y = ground(x, z, WL + 0.4, 0.72)
		if not y then
			return false
		end
		local r = rng:NextNumber()
		local model, kind
		if r < 0.25 then
			model, kind = lib2.AroidA, "Aroid"
		elseif r < 0.42 then
			model, kind = lib2.PalmClumpA, "PalmClump"
		elseif r < 0.8 then
			model, kind = lib1[if rng:NextNumber() < 0.5 then "FernA" else "FernB"], "Fern"
		else
			model, kind = lib1[if rng:NextNumber() < 0.5 then "ShrubA" else "ShrubB"], "Shrub"
		end
		local onLand = parent == land
		place(parent, group, if onLand then kind else nil, model, x, y, z, rng:NextNumber(1.0, 1.6), "none", true, true)
		plants.add(x, z, 1.3)
		plantsUsed += 1
		return true
	end

	local SZ = Config.Zones[1]
	local groves, startGroves = 0, 0
	tries = 0
	while groves < C.groves and tries < 600 do
		tries += 1
		local x = rng:NextNumber(-Config.Property.halfX, Config.Property.halfX)
		local z = rng:NextNumber(-Config.Property.halfZ, Config.Property.halfZ)
		local inStart = x > SZ.x0 and x < SZ.x1 and z > SZ.z0 and z < SZ.z1
		-- keep the first view from the entrance open over the land
		local fromGate = math.sqrt((x - Gt.x) ^ 2 + (z - Gt.z) ^ 2)
		if landSpotOk(x, z, 40) and fromGate > 150 and (not inStart or startGroves < 4) and crowns.clear(x, z, 30) then
			local gy = ground(x, z, WL + 0.8, 0.8)
			if gy then
				groves += 1
				if inStart then
					startGroves += 1
				end
				-- a small forest patch: overlapping crowns, an understorey and plants at its edge
				local radius = rng:NextNumber(22, 40)
				local trees = rng:NextInteger(6, 10)
				for _ = 1, trees * 3 do
					if trees <= 0 then
						break
					end
					local a, d = rng:NextNumber(0, 2 * math.pi), radius * math.sqrt(rng:NextNumber())
					local tx, tz = x + math.cos(a) * d, z + math.sin(a) * d
					local s = rng:NextNumber(1.25, 1.65)
					if landSpotOk(tx, tz, 6) and crowns.clear(tx, tz, 7 * s) then
						local y = ground(tx, tz, WL + 0.8, 0.78)
						if y then
							place(land, "Groves", "Tree", lib2[pick({ "CanopyA", "CanopyB", "CanopyC", "RiverineA" })], tx, y, tz, s, "all", false)
							crowns.add(tx, tz, 7 * s)
							trunks.add(tx, tz, 1.8 * s)
							trees -= 1
						end
					end
				end
				for _ = 1, rng:NextInteger(5, 8) do
					local a, d = rng:NextNumber(0, 2 * math.pi), rng:NextNumber(radius * 0.4, radius * 1.1)
					local tx, tz = x + math.cos(a) * d, z + math.sin(a) * d
					if landSpotOk(tx, tz, 6) and trunks.clear(tx, tz, 3) then
						local y = ground(tx, tz, WL + 0.8, 0.78)
						if y then
							local palm = rng:NextNumber() < 0.5
							place(land, "Groves", if palm then "Palm" else "SmallTree", lib2[if palm then pick({ "PalmA", "PalmB" }) else pick({ "MidA", "MidB" })], tx, y, tz, rng:NextNumber(1.0, 1.5), if palm then "none" else "crown", false)
							trunks.add(tx, tz, 1.2)
						end
					end
				end
				for _ = 1, rng:NextInteger(6, 10) do
					local a, d = rng:NextNumber(0, 2 * math.pi), rng:NextNumber(radius * 0.5, radius * 1.25)
					plant(x + math.cos(a) * d, z + math.sin(a) * d, land, "Plants")
				end
			end
		end
	end
	counts.groves = groves

	n, tries = 0, 0
	local bigOnes = 0
	while n < C.loneTrees and tries < C.loneTrees * 20 do
		tries += 1
		local x = rng:NextNumber(-Config.Property.halfX, Config.Property.halfX)
		local z = rng:NextNumber(-Config.Property.halfZ, Config.Property.halfZ)
		if landSpotOk(x, z, 25) then
			-- open-grown trees: broad riverine and mid-storey crowns more often than tall canopy trees
			local big = bigOnes < 4 and rng:NextNumber() < 0.12
			local r0 = rng:NextNumber()
			local name, s
			if big then
				name, s = pick({ "EmergentA", "EmergentB" }), rng:NextNumber(1.05, 1.3)
			elseif r0 < 0.45 then
				name, s = pick({ "RiverineA", "RiverineB" }), rng:NextNumber(1.1, 1.6)
			elseif r0 < 0.7 then
				name, s = pick({ "MidA", "MidB" }), rng:NextNumber(1.3, 1.8)
			else
				name, s = pick({ "CanopyA", "CanopyB", "CanopyC" }), rng:NextNumber(1.2, 1.5)
			end
			local r = (if big then 12 else 9) * s
			if crowns.clear(x, z, r) then
				local y = ground(x, z, WL + 0.8, 0.8)
				if y then
					local model = lib2[name]
					place(land, "LoneTrees", if big then "BigTree" else "Tree", model, x, y, z, s, "all", false)
					crowns.add(x, z, r)
					trunks.add(x, z, 2 * s)
					if big then
						bigOnes += 1
					end
					n += 1
				end
			end
		end
	end

	-- 4. Plants: forest edge (inside and outside the line), water edges, a light scatter -------
	tries = 0
	while plantsUsed < C.plants and tries < C.plants * 30 do
		tries += 1
		local r = rng:NextNumber()
		local x, z, parent
		if r < 0.45 then
			-- forest edge
			x, z = rng:NextNumber(-Half + 16, Half - 16), rng:NextNumber(-Half + 16, Half - 16)
			local pd = G.propDist(x, z)
			if pd < -24 or pd > 18 then
				x = nil
			end
		elseif r < 0.75 then
			x, z = waterPoint(1, 6)
		else
			x = rng:NextNumber(-Config.Property.halfX, Config.Property.halfX)
			z = rng:NextNumber(-Config.Property.halfZ, Config.Property.halfZ)
			if G.propDist(x, z) > -10 or rng:NextNumber() < 0.5 then
				x = nil
			end
		end
		if x then
			parent = if G.propDist(x, z) < 0 then land else world
			plant(x, z, parent, if parent == land then "Plants" else "EdgePlants")
		end
	end
	counts.plants = plantsUsed
	counts.naturalIds = nid
	return counts
end

return V
