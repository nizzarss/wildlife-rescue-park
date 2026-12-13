-- WRP World Foundation — terrain generator.
-- Writes the whole 1024 x 1024 valley with WriteVoxels in 128-stud chunks:
-- valley floor, surrounding hills, river with banks and floodplain terrace, tributary creek,
-- shallow ford, world trails (material Ground) and surface materials.

local Config = require(script.Parent.WorldConfig)
local G = require(script.Parent.WorldGeometry)

local T = {}
local M = Enum.Material
local CH = 128

function T.Rows(): number
	return math.ceil(Config.Half * 2 / CH)
end

-- Returns surface height plus the values the material pass needs.
function T.surfaceHeight(x: number, z: number)
	local C = Config
	local n1 = math.noise(x / 150, z / 150, 1.7)
	local n2 = math.noise(x / 55, z / 55, 8.3)
	local h = C.Floor + 4.2 * n1 + 1.4 * n2

	-- surrounding hills
	local rimT = G.rimT(x, z)
	local ridge = 0.75 + 0.35 * math.noise(x / 95, z / 95, 6.6) + 0.12 * math.noise(x / 30, z / 30, 9.1)
	h += C.RimHeight * rimT * ridge

	-- arrival clearing: flatten to the floor
	local sp = C.Spawn
	local da = math.sqrt((x - sp.X) ^ 2 + (z - sp.Z) ^ 2)
	if da < C.ArrivalRadius + 14 then
		local w = G.smooth(1 - (da - C.ArrivalRadius) / 14)
		h += (C.Floor + 1 - h) * w
	end

	-- tributary creek
	local K = C.Creek
	local cd = G.creekDist(x, z)
	local kBank = K.bank + math.max(0, h - C.Floor) * 0.6
	if cd < K.halfWidth then
		h = math.min(h, C.WaterLevel - K.depth * (1 - (cd / K.halfWidth) ^ 2) - 0.3)
	elseif cd < K.halfWidth + kBank then
		local s = (cd - K.halfWidth) / kBank
		h = math.min(h, (C.WaterLevel - 0.3) + (h - (C.WaterLevel - 0.3)) * G.smooth(s))
	end

	-- river: floodplain terrace, then banks, then channel
	local R = C.River
	local rd = math.abs(x - G.riverX(z))
	local hw = G.riverHalfWidth(z)
	local bankW = R.bank + math.max(0, h - C.Floor) * 0.9
	local plain = hw + bankW + 28
	if rd < plain then
		local target = C.WaterLevel + 3.5 + 1.2 * n2
		local w = G.smooth((plain - rd) / 28)
		if h > target then
			h -= (h - target) * w
		end
	end
	if rd < hw then
		local depth = R.depth
		local fz = math.abs(z - C.Ford.z)
		if fz < C.Ford.halfLength + 8 then
			depth += (C.Ford.depth - depth) * G.smooth(1 - (fz - C.Ford.halfLength) / 8)
		end
		h = math.min(h, C.WaterLevel - depth * (1 - (rd / hw) ^ 2) - 0.3)
	elseif rd < hw + bankW then
		local s = (rd - hw) / bankW
		h = math.min(h, (C.WaterLevel - 0.3) + (h - (C.WaterLevel - 0.3)) * G.smooth(s))
	end
	return h, rd, hw, cd, rimT
end

function T.surfaceMaterial(x: number, z: number, h: number, slope: number, rd: number, hw: number, cd: number, rimT: number)
	local n1 = math.noise(x / 26, z / 26, 3.1)
	local n2 = math.noise(x / 9, z / 9, 7.7)
	local n3 = math.noise(x / 60, z / 60, 5.5)
	local K = Config.Creek
	if h > Config.WaterLevel + 0.3 and G.trailDist(x, z) < Config.TrailHalfWidth then
		return M.Ground
	end
	if rd < hw + 1.5 or cd < K.halfWidth + 1 then
		return (n2 > 0.35 and M.Rock) or (n1 > 0.15 and M.Sand) or M.Mud
	end
	if rd < hw + 7 or cd < K.halfWidth + 4 then
		return (n2 > 0.42 and M.Rock) or (n1 > 0.2 and M.Sand) or M.Mud
	end
	if slope > 0.9 then
		return M.Rock
	end
	if slope > 0.6 then
		return (n2 > 0.15 and M.Rock) or M.LeafyGrass
	end
	if rd < hw + 40 then
		return (n1 < -0.3 and M.Mud) or (n3 > 0.15 and M.Grass) or M.LeafyGrass
	end
	-- v0.2: leaf-litter forest floor wherever the forest-density field is high enough
	-- (no grass decoration there, which is also cheaper to render)
	if G.forestDensity(x, z) > Config.Forest.floorThreshold or rimT > 0.03 then
		return (n2 > 0.55 and M.Mud) or M.LeafyGrass
	end
	-- natural light gaps and trail sides stay leaf litter as well; open grass is kept for the
	-- buildable plots (with their edge strip) and the arrival clearing
	local sp = Config.Spawn
	local nearArrival = math.sqrt((x - sp.X) ^ 2 + (z - sp.Z) ^ 2) < Config.ArrivalRadius + 8
	if not nearArrival and G.plotDist(x, z) > Config.Forest.plotMargin + 4 then
		return (n2 > 0.6 and M.Mud) or M.LeafyGrass
	end
	-- open valley floor (where the buildable plots are)
	return (n3 > 0.3 and M.LeafyGrass) or M.Grass
end

function T.BuildChunk(cx: number, cz: number)
	local C = Config
	local V = C.Voxel
	local x0 = -C.Half + cx * CH
	local z0 = -C.Half + cz * CH
	local n = CH / V
	local ny = (C.YMax - C.YMin) / V

	local H, info = {}, {}
	for i = 0, n + 1 do
		H[i], info[i] = {}, {}
		for k = 0, n + 1 do
			local h, rd, hw, cd, rimT = T.surfaceHeight(x0 + (i - 0.5) * V, z0 + (k - 0.5) * V)
			H[i][k] = h
			info[i][k] = { rd, hw, cd, rimT }
		end
	end

	local mats, occs = {}, {}
	for i = 1, n do
		mats[i], occs[i] = {}, {}
		for j = 1, ny do
			mats[i][j], occs[i][j] = {}, {}
		end
		for k = 1, n do
			local x, z = x0 + (i - 0.5) * V, z0 + (k - 0.5) * V
			local h = H[i][k]
			local gx = (H[i + 1][k] - H[i - 1][k]) / (2 * V)
			local gz = (H[i][k + 1] - H[i][k - 1]) / (2 * V)
			local slope = math.sqrt(gx * gx + gz * gz)
			local inf = info[i][k]
			local surf = T.surfaceMaterial(x, z, h, slope, inf[1], inf[2], inf[3], inf[4])
			local waterZone = inf[1] < inf[2] + 30 or inf[3] < C.Creek.halfWidth + 12
			for j = 1, ny do
				local y0 = C.YMin + (j - 1) * V
				local solid = math.clamp((h - y0) / V, 0, 1)
				local m, o = M.Air, 0
				local belowWater = waterZone and y0 + V <= C.WaterLevel
				if solid > 0 then
					m = if h - (y0 + V / 2) > 6 then M.Rock else surf
					o = solid
					if belowWater and solid < 0.5 then
						m, o = M.Water, 1
					end
				elseif belowWater then
					m, o = M.Water, 1
				end
				mats[i][j][k] = m
				occs[i][j][k] = o
			end
		end
	end
	local region = Region3.new(Vector3.new(x0, C.YMin, z0), Vector3.new(x0 + CH, C.YMax, z0 + CH))
	workspace.Terrain:WriteVoxels(region, V, mats, occs)
end

-- Builds chunk rows r0..r1 (1-based). Yields between chunks so Studio stays responsive.
function T.Build(r0: number, r1: number)
	local rows = T.Rows()
	local t0 = os.clock()
	for cz = r0 - 1, math.min(r1, rows) - 1 do
		for cx = 0, rows - 1 do
			T.BuildChunk(cx, cz)
			task.wait()
		end
	end
	return os.clock() - t0
end

return T
