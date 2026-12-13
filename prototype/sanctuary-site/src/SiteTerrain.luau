-- WRP Sanctuary Site — terrain writer.
-- Writes the 2048 x 2048 site with WriteVoxels in 128-stud chunks: open land, highland,
-- ridge, hills and mounds, forest hills and mountains, cliff, rivers, ponds and surface materials.

local Config = require(script.Parent.SiteConfig)
local G = require(script.Parent.SiteGeometry)

local T = {}
local M = Enum.Material
local CH = 128

function T.Rows(): number
	return math.ceil(Config.Half * 2 / CH)
end

function T.surfaceMaterial(x: number, z: number, h: number, slope: number, wl: number?, info): Enum.Material
	local n1 = math.noise(x / 26, z / 26, 3.1)
	local n2 = math.noise(x / 9, z / 9, 7.7)
	local n3 = math.noise(x / 60, z / 60, 5.5)
	if info.road then
		return M.Ground
	end
	if info.rock then
		return M.Rock
	end
	if wl and h < wl then
		-- river and pond beds
		return (n2 > 0.3 and M.Ground) or (n1 > 0.1 and M.Sand) or M.Mud
	end
	if info.sand and slope < 0.5 then
		return (n2 > 0.55 and M.Ground) or M.Sand
	end
	if slope > 0.95 then
		-- cliffs and steep banks: rock and slate, with moss on the less steep faces and ledges
		return (slope < 1.8 and n3 > 0.2 and M.LeafyGrass) or (n2 > 0.4 and M.Slate) or M.Rock
	end
	if info.edge < 2.5 then
		return (n2 > 0.45 and M.Rock) or (n1 > 0.15 and M.Sand) or M.Mud
	end
	if info.edge < 8 then
		return (n2 > 0.5 and M.Rock) or (n1 > 0.25 and M.Sand) or (n1 < -0.25 and M.Mud) or M.LeafyGrass
	end
	if slope > 0.6 then
		return (n2 > 0.1 and M.Rock) or M.Ground
	end
	-- world forest outside the property and on the mountains: leaf-litter floor
	if info.pd > 0 or h > 70 then
		return (n2 > 0.55 and M.Mud) or (slope > 0.4 and n2 > 0.1 and M.Rock) or M.LeafyGrass
	end
	if info.basin then
		-- wet meadow: mud in the lowest patches, mostly grass
		return (n1 > 0.3 and M.Mud) or (n2 > 0.2 and M.Grass) or M.LeafyGrass
	end
	if info.erT > 0.4 then
		return (n2 > 0.3 and M.Rock) or (n3 > 0.2 and M.Ground) or M.Grass
	end
	if info.hlT > 0.5 then
		return (n2 > 0.6 and M.Rock) or (n3 < -0.35 and M.LeafyGrass) or M.Grass
	end
	-- the player's raw land: natural tropical grassland with patches of leaf litter and bare earth
	if n3 > 0.45 then
		return M.LeafyGrass
	end
	if n1 < -0.55 and n2 < -0.2 then
		return M.Ground
	end
	return M.Grass
end

function T.BuildChunk(cx: number, cz: number)
	local C = Config
	local V = C.Voxel
	local x0 = -C.Half + cx * CH
	local z0 = -C.Half + cz * CH
	local n = CH / V
	local ny = (C.YMax - C.YMin) / V

	local H, W, I = {}, {}, {}
	for i = 0, n + 1 do
		H[i], W[i], I[i] = {}, {}, {}
		for k = 0, n + 1 do
			local h, wl, info = G.surface(x0 + (i - 0.5) * V, z0 + (k - 0.5) * V)
			H[i][k], W[i][k], I[i][k] = h, wl or false, info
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
			local wl = W[i][k] or nil
			local gx = (H[i + 1][k] - H[i - 1][k]) / (2 * V)
			local gz = (H[i][k + 1] - H[i][k - 1]) / (2 * V)
			local slope = math.sqrt(gx * gx + gz * gz)
			local surf = T.surfaceMaterial(x, z, h, slope, wl, I[i][k])
			for j = 1, ny do
				local y0 = C.YMin + (j - 1) * V
				local solid = math.clamp((h - y0) / V, 0, 1)
				local m, o = M.Air, 0
				local belowWater = wl and y0 + V <= wl
				if solid > 0 then
					-- surface material 20 studs deep: terrain LOD merges voxels at a distance, and a
					-- shallow surface layer would show the rock beneath as grey patches
					m = if h - (y0 + V / 2) > 20 then M.Rock else surf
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

-- Builds chunk rows r0..r1 (1-based, 16 rows). Yields between chunks so Studio stays responsive.
function T.Build(r0: number, r1: number): number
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
