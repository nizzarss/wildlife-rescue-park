-- WRP Sanctuary Site — shared geometry: paths (rivers, road), land forms, the height field and
-- the water surface of every column. Used by the terrain, layout and vegetation generators.

local Config = require(script.Parent.SiteConfig)

local G = {}

function G.smooth(t: number): number
	t = math.clamp(t, 0, 1)
	return t * t * (3 - 2 * t)
end

local function lerp(a: number, b: number, t: number): number
	return a + (b - a) * t
end

-- Paths: sampled polylines with a bucket grid for fast distance queries --------------------

local function bezierChain(pts: { Vector2 }): { Vector2 }
	local out = { pts[1] }
	for i = 1, #pts - 3, 3 do
		local p0, c1, c2, p1 = pts[i], pts[i + 1], pts[i + 2], pts[i + 3]
		local steps = math.max(8, math.ceil((p1 - p0).Magnitude / 6))
		for s = 1, steps do
			local t = s / steps
			local u = 1 - t
			table.insert(out, p0 * (u * u * u) + c1 * (3 * u * u * t) + c2 * (3 * u * t * t) + p1 * (t * t * t))
		end
	end
	return out
end

local function catmullRom(pts: { Vector2 }): { Vector2 }
	local out = { pts[1] }
	for i = 1, #pts - 1 do
		local p0, p1, p2, p3 = pts[math.max(i - 1, 1)], pts[i], pts[i + 1], pts[math.min(i + 2, #pts)]
		local steps = math.max(4, math.ceil((p2 - p1).Magnitude / 6))
		for s = 1, steps do
			local t = s / steps
			local t2, t3 = t * t, t * t * t
			table.insert(out, (p1 * 2 + (p2 - p0) * t + (p0 * 2 - p1 * 5 + p2 * 4 - p3) * t2 + (p1 * 3 - p0 - p2 * 3 + p3) * t3) * 0.5)
		end
	end
	return out
end

local function newPath(samples: { Vector2 }, reach: number)
	local cell = 64
	local path = { pts = samples, cum = { 0 }, len = 0, buckets = {} }
	for i = 2, #samples do
		path.len += (samples[i] - samples[i - 1]).Magnitude
		path.cum[i] = path.len
	end
	for i = 1, #samples - 1 do
		local a, b = samples[i], samples[i + 1]
		local x0 = math.floor((math.min(a.X, b.X) - reach) / cell)
		local x1 = math.floor((math.max(a.X, b.X) + reach) / cell)
		local z0 = math.floor((math.min(a.Y, b.Y) - reach) / cell)
		local z1 = math.floor((math.max(a.Y, b.Y) + reach) / cell)
		for cx = x0, x1 do
			for cz = z0, z1 do
				local k = cx * 4096 + cz
				local bucket = path.buckets[k]
				if not bucket then
					bucket = {}
					path.buckets[k] = bucket
				end
				table.insert(bucket, i)
			end
		end
	end
	-- distance to the path, and the fraction of its length at the nearest point
	function path.dist(x: number, z: number): (number, number)
		local bucket = path.buckets[math.floor(x / cell) * 4096 + math.floor(z / cell)]
		if not bucket then
			return math.huge, 0
		end
		local best, bt = math.huge, 0
		for _, i in bucket do
			local a, b = samples[i], samples[i + 1]
			local abx, abz = b.X - a.X, b.Y - a.Y
			local l2 = abx * abx + abz * abz
			local t = if l2 > 0 then math.clamp(((x - a.X) * abx + (z - a.Y) * abz) / l2, 0, 1) else 0
			local px, pz = a.X + abx * t - x, a.Y + abz * t - z
			local d = px * px + pz * pz
			if d < best then
				best = d
				bt = (path.cum[i] + t * math.sqrt(l2)) / path.len
			end
		end
		return math.sqrt(best), bt
	end
	function path.at(f: number): Vector2
		local target = f * path.len
		for i = 2, #samples do
			if path.cum[i] >= target then
				local seg = path.cum[i] - path.cum[i - 1]
				local t = if seg > 0 then (target - path.cum[i - 1]) / seg else 0
				return samples[i - 1]:Lerp(samples[i], t)
			end
		end
		return samples[#samples]
	end
	return path
end

G.Main = newPath(bezierChain(Config.River.points), 260)
G.Upper = newPath(catmullRom(Config.UpperRiver.points), 80)
G.Oxbow = newPath(catmullRom(Config.Oxbow.points), 40)
G.Trib = newPath(catmullRom(Config.Tributary.points), 50)
G.Road = newPath(catmullRom(Config.Road.points), 80)

-- Shapes -----------------------------------------------------------------------------------

-- Signed distance to the property edge (negative inside), with a wobbly edge.
function G.propDist(x: number, z: number): number
	local P = Config.Property
	local qx = math.abs(x) - (P.halfX - P.radius)
	local qz = math.abs(z) - (P.halfZ - P.radius)
	local ox, oz = math.max(qx, 0), math.max(qz, 0)
	local d = math.sqrt(ox * ox + oz * oz) + math.min(math.max(qx, qz), 0) - P.radius
	return d + P.wobble * (0.7 * math.noise(x / 180, z / 180, 11.3) + 0.3 * math.noise(x / 60, z / 60, 4.4))
end

-- 1 inside an ellipse, falling smoothly to 0 over `falloff` studs outside it (warped edge)
function G.ellipseT(x: number, z: number, e, seed: number): number
	local q = math.sqrt(((x - e.x) / e.rx) ^ 2 + ((z - e.z) / e.rz) ^ 2)
	q *= 1 + 0.12 * math.noise(x / 90, z / 90, seed)
	if q <= 1 then
		return 1
	end
	return G.smooth(1 - (q - 1) * math.min(e.rx, e.rz) / e.falloff)
end

local function ellipseQ(x: number, z: number, e): number
	return math.sqrt(((x - e.x) / e.rx) ^ 2 + ((z - e.z) / e.rz) ^ 2)
end

local function dist2(x: number, z: number, px: number, pz: number): number
	return math.sqrt((x - px) ^ 2 + (z - pz) ^ 2)
end

-- Cliff line: a horseshoe that wraps around the plunge pool, with an irregular edge
function G.cliffZ(x: number): number
	local Cl = Config.Cliff
	local dx = x - Cl.x
	return Cl.z + Cl.bend * dx * dx + 5 * math.sin(x / 23) + 7 * math.noise(x / 18, 5.5)
end

-- Land forms without any water carved: used for pond levels and by the generators
function G.landHeight(x: number, z: number): (number, number, number, number, number)
	local C = Config
	local n1 = math.noise(x / 220, z / 220, 1.7)
	local n2 = math.noise(x / 70, z / 70, 8.3)
	local n3 = math.noise(x / 28, z / 28, 3.9)
	local h = C.Floor + 2.6 * n1 + 1.0 * n2 + 0.35 * n3
	local pd = G.propDist(x, z)

	local hlT = G.ellipseT(x, z, C.Highland, 2.1)
	h += C.Highland.height * hlT * (0.9 + 0.12 * n2)
	local L = C.Lookout
	local dl = dist2(x, z, L.x, L.z)
	if dl < L.radius + 30 then
		h += L.height * G.smooth(1 - (dl - L.radius) / 30)
	end
	local erT = G.ellipseT(x, z, C.EastRidge, 7.3)
	h += C.EastRidge.height * erT * (0.75 + 0.35 * math.noise(x / 60, z / 60, 6.1))
	for _, hh in C.Hills do
		local d = dist2(x, z, hh.x, hh.z)
		if d < hh.r then
			h += hh.h * G.smooth(1 - d / hh.r)
		end
	end
	for _, m in C.Mounds do
		local d = dist2(x, z, m.x, m.z)
		if d < m.r then
			h += m.h * G.smooth(1 - d / m.r)
		end
	end

	-- forest hills outside the property
	local rimT = G.smooth((pd + 40) / C.Rim.width)
	local ridge = 0.75 + 0.35 * math.noise(x / 130, z / 130, 6.6) + 0.12 * math.noise(x / 40, z / 40, 9.1)
	h += C.Rim.height * rimT * ridge

	-- mountains in the north
	local M = C.Mountain
	local mT = G.smooth((M.startZ - z) / M.width)
	h += M.height * mT * (0.8 + 0.35 * math.noise(x / 160, z / 160, 2.2))

	-- the cliff the waterfall drops from: sheer next to the fall, stepped with ledges further
	-- out, then a steep slope (where forest can grow) at the sides of the horseshoe
	local Cl = C.Cliff
	local adx = math.abs(x - Cl.x)
	local band = G.smooth(1 - (adx - Cl.halfWidth) / Cl.blend)
	if band > 0 then
		local zc = G.cliffZ(x)
		local sheer = 1 - G.smooth((adx - Cl.sheerHalf) / 70)
		local stepW = 7 + 63 * (1 - sheer)
		local topH = Cl.top + 6 * math.noise(x / 40, 2.7) + 3 * n2
		local ledge = 0.45 + 0.15 * math.noise(x / 30, 8.8)
		local s1 = G.smooth((zc - z) / stepW + 0.5)
		local s2 = G.smooth((zc - 12 - z) / stepW + 0.5)
		local s = sheer * s1 + (1 - sheer) * (ledge * s1 + (1 - ledge) * s2)
		local target = h + (math.max(h, topH) - h) * s
		h += (target - h) * band
	end
	return h, pd, hlT, erT, n2
end

-- Pond water levels sit on the 4-stud voxel grid, a little below the land around them
G.PondLevels = {}
for i, p in Config.Ponds do
	local hc = G.landHeight(p.x, p.z)
	G.PondLevels[i] = math.max(Config.WaterLevel, 4 * math.floor((hc - 1.2) / 4))
end

-- carve a round or channel-shaped water body: returns new height and whether it holds water
local function carve(h: number, d: number, hw: number, bank: number, level: number, depth: number): (number, boolean)
	if d < hw then
		return math.min(h, level - depth * (1 - (d / hw) ^ 2) - 0.3), true
	elseif d < hw + bank then
		local b = (level - 0.3) + (h - (level - 0.3)) * G.smooth((d - hw) / bank)
		return math.min(h, b), b < level
	end
	return h, false
end

-- Full surface: height, water surface (or nil) and what the material pass needs
function G.surface(x: number, z: number)
	local C = Config
	local WL = C.WaterLevel
	local h, pd, hlT, erT, n2 = G.landHeight(x, z)
	local info = { pd = pd, hlT = hlT, erT = erT, edge = math.huge, sand = false, rock = false, road = false, basin = false }
	local wl = nil
	local zc = G.cliffZ(x)

	-- road valley through the forest hills, and the road itself
	local dR = G.Road.dist(x, z)
	if dR < C.Road.valley then
		local target = C.Floor + 1.2
		local w = G.smooth((C.Road.valley - dR) / C.Road.valley * 1.6)
		if h > target then
			h -= (h - target) * w
		end
		info.road = dR < C.Road.halfWidth
	end
	-- entrance clearing
	local dg = dist2(x, z, C.Gate.x, C.Gate.z)
	if dg < C.Gate.clearing then
		h += (C.Floor + 1 - h) * G.smooth((C.Gate.clearing - dg) / 15)
	end

	-- wet basin: low muddy ground
	local bq = ellipseQ(x, z, C.WetBasin)
	if bq < 1.3 then
		local target = WL + 1.2 + 0.8 * n2
		if h > target then
			h -= (h - target) * G.smooth((1.3 - bq) / 0.3)
		end
		info.basin = bq < 1
	end

	-- upper river on the mountain, above the cliff
	local U = C.UpperRiver
	local dU = G.Upper.dist(x, z)
	if dU < U.halfWidth + 40 and z < zc + 2 then
		if dU < U.halfWidth + 30 then
			h = math.max(h, U.waterLevel + 3)
		end
		local h2, wet = carve(h, dU, U.halfWidth, 10, U.waterLevel, U.depth)
		h = h2
		if wet and z < zc - 1 then
			wl = U.waterLevel
		end
		info.edge = math.min(info.edge, dU - U.halfWidth)
	end

	-- plunge pool at the foot of the cliff
	local P = C.Pool
	local dp = dist2(x, z, P.x, P.z)
	if z > zc + 1 and dp < P.radius + 18 then
		local h2, wet = carve(h, dp, P.radius, 18, WL, P.depth)
		h = h2
		if wet then
			wl = WL
		end
		info.edge = math.min(info.edge, dp - P.radius)
	end

	-- main river: floodplain terrace, banks, channel, island, sandbars
	local R = C.River
	local dM, tM = G.Main.dist(x, z)
	if dM < 260 then
		local hw = lerp(R.halfWidthStart, R.halfWidthEnd, tM) * (1 + 0.22 * math.noise(tM * 14, 3.3))
		local I = C.Island
		local di = dist2(x, z, I.x, I.z)
		if di < I.rx + 60 then
			hw = math.max(hw, I.widen * G.smooth(1 - (di - I.rx) / 60))
		end
		local bankW = R.bank + math.max(0, h - C.Floor) * 0.7
		local rimT = G.smooth((pd + 40) / C.Rim.width)
		local plain = R.plain + 150 * rimT
		local outer = hw + bankW + plain
		if dM < outer then
			local target = WL + 3.5 + 1.0 * n2
			if h > target then
				h -= (h - target) * G.smooth((outer - dM) / plain)
			end
		end
		local depth = R.depth * (1 + 0.25 * math.noise(tM * 9, 7.7))
		local h2, wet = carve(h, dM, hw, bankW, WL, depth)
		h = h2
		if wet then
			wl = WL
		end
		info.edge = math.min(info.edge, dM - hw)
		-- island
		local iq = ellipseQ(x, z, { x = I.x, z = I.z, rx = I.rx, rz = I.rz })
		if iq < 1.3 then
			h = math.max(h, WL - 1 + 3.8 * G.smooth((1.3 - iq) / 0.6))
		end
		-- sandbars: exposed sand just above the water
		for _, sb in C.Sandbars do
			local sq = ellipseQ(x, z, sb)
			if sq < 1 then
				h = math.max(h, WL - 0.6 + 1.4 * G.smooth(1 - sq))
				info.sand = true
			end
		end
	end

	-- oxbow lake
	local O = C.Oxbow
	local dO = G.Oxbow.dist(x, z)
	if dO < O.halfWidth + 10 then
		local h2, wet = carve(h, dO, O.halfWidth, 8, WL, O.depth)
		h = h2
		if wet then
			wl = WL
		end
		info.edge = math.min(info.edge, dO - O.halfWidth)
	end

	-- tributary: upper reach at a higher level, a rocky riffle, then the main river level
	local T = C.Tributary
	local dT, tT = G.Trib.dist(x, z)
	if dT < T.halfWidth + 14 then
		local level = if tT < T.stepAt then T.upperLevel else WL
		local h2, wet = carve(h, dT, T.halfWidth, 9, level, T.depth)
		h = h2
		if wet then
			wl = level
		end
		if math.abs(tT - T.stepAt) * G.Trib.len < 5 and dT < T.halfWidth + 2 then
			h = math.max(h, T.upperLevel - 0.2)
			info.rock = true
			wl = nil
		end
		info.edge = math.min(info.edge, dT - T.halfWidth)
	end
	local S = T.spring
	local ds = dist2(x, z, S.x, S.z)
	if ds < S.radius + 10 then
		local h2, wet = carve(h, ds, S.radius, 10, T.upperLevel, 3)
		h = h2
		if wet then
			wl = T.upperLevel
		end
		info.edge = math.min(info.edge, ds - S.radius)
	end

	-- ponds and the pools of the wet basin
	for i, p in C.Ponds do
		local d = dist2(x, z, p.x, p.z)
		if d < p.r + 10 then
			local level = G.PondLevels[i]
			local h2, wet = carve(h, d, p.r, 10, level, 2.5)
			h = h2
			if wet then
				wl = level
			end
			info.edge = math.min(info.edge, d - p.r)
		end
	end
	for _, p in C.WetBasin.pools do
		local d = dist2(x, z, p.x, p.z)
		if d < p.r + 8 then
			local h2, wet = carve(h, d, p.r, 8, WL, 2.2)
			h = h2
			if wet then
				wl = WL
			end
			info.edge = math.min(info.edge, d - p.r)
		end
	end

	-- sandy patch by the river (material only)
	local sq = ellipseQ(x, z, C.SandyPatch) * (1 + 0.15 * math.noise(x / 25, z / 25, 1.9))
	if sq < 1 then
		info.sand = true
	end

	h = math.clamp(h, C.YMin + 1, C.YMax - 4)
	return h, wl, info
end

return G
