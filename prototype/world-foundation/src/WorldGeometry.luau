-- WRP World Foundation — shared geometry: river, hills, creek, trails, plots.
-- Used by TerrainGen, LayoutGen and VegetationGen so all three agree on the same world.

local Config = require(script.Parent.WorldConfig)

local G = {}
local R = Config.River

function G.smooth(t: number): number
	t = math.clamp(t, 0, 1)
	return t * t * (3 - 2 * t)
end

function G.riverX(z: number): number
	return R.offset + R.ampA * math.sin(z / R.perA) + R.ampB * math.sin(z / R.perB + R.phaseB)
end

function G.riverHalfWidth(z: number): number
	return R.halfWidth + R.halfWidthVar * math.sin(z / 97 + 0.4)
end

-- Rounded-square distance from the centre, roughened with noise; drives the surrounding hills.
function G.rimDistance(x: number, z: number): number
	return (x ^ 4 + z ^ 4) ^ 0.25 + 25 * math.noise(x / 170, z / 170, 4.4)
end

function G.rimT(x: number, z: number): number
	return G.smooth((G.rimDistance(x, z) - Config.RimStart) / (Config.RimEnd - Config.RimStart))
end

local function segDist(px: number, pz: number, ax: number, az: number, bx: number, bz: number): number
	local dx, dz = bx - ax, bz - az
	local l2 = dx * dx + dz * dz
	local t = if l2 > 0 then math.clamp(((px - ax) * dx + (pz - az) * dz) / l2, 0, 1) else 0
	local qx, qz = ax + t * dx, az + t * dz
	return math.sqrt((px - qx) ^ 2 + (pz - qz) ^ 2)
end

function G.polyDist(poly, x: number, z: number): number
	local best = math.huge
	for i = 1, #poly - 1 do
		local a, b = poly[i], poly[i + 1]
		if x >= math.min(a[1], b[1]) - best and x <= math.max(a[1], b[1]) + best
			and z >= math.min(a[2], b[2]) - best and z <= math.max(a[2], b[2]) + best then
			local d = segDist(x, z, a[1], a[2], b[1], b[2])
			if d < best then
				best = d
			end
		end
	end
	return best
end

local trailCache
function G.trails()
	if trailCache then
		return trailCache
	end
	trailCache = {}
	for name, pts in Config.Trails do
		trailCache[name] = pts
	end
	local west, east = {}, {}
	for z = Config.RiversideTrailZ[1], Config.RiversideTrailZ[2], 15 do
		local cx, hw = G.riverX(z), G.riverHalfWidth(z)
		table.insert(west, { cx - hw - Config.RiversideOffset, z })
		table.insert(east, { cx + hw + Config.RiversideOffset, z })
	end
	trailCache.RiversideWest = west
	trailCache.RiversideEast = east
	local fz = Config.Ford.z
	local fx, fhw = G.riverX(fz), G.riverHalfWidth(fz)
	trailCache.Ford = { { fx - fhw - Config.RiversideOffset, fz }, { fx + fhw + Config.RiversideOffset, fz } }
	return trailCache
end

function G.trailDist(x: number, z: number): number
	local best = math.huge
	for _, poly in G.trails() do
		local d = G.polyDist(poly, x, z)
		if d < best then
			best = d
		end
	end
	return best
end

function G.creekDist(x: number, z: number): number
	return G.polyDist(Config.Creek.points, x, z)
end

function G.inPlot(x: number, z: number, margin: number?)
	local m = margin or 0
	for _, p in Config.Plots do
		if x > p.x0 - m and x < p.x1 + m and z > p.z0 - m and z < p.z1 + m then
			return p
		end
	end
	return nil
end

function G.inGrove(x: number, z: number): boolean
	local g = Config.Grove
	return x > g.x0 and x < g.x1 and z > g.z0 and z < g.z1
end

return G
