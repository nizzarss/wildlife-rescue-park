-- WRP Builder prototype 0.1 — where building is allowed (ReplicatedStorage.WRP_Build.BuildRules)
-- The server computes a grid over the open start zone and publishes it as attributes on the
-- WRP_Build folder; this module answers the same question on the server and on the client.
-- Status: PROPOSED (2026-12-14).

local Config = require(script.Parent.BuildConfig)
local root = script.Parent

local R = {}

local REASON = {
	["0"] = "Di luar lahan yang bisa dibangun",
	["2"] = "Jalan akses harus tetap kosong",
	["3"] = "Tidak bisa di atas air",
	["4"] = "Area pintu masuk, disisakan untuk gerbang",
	["5"] = "Tepi sungai: nanti hanya untuk jembatan dan dermaga",
	locked = "Zona ini masih terkunci",
	outside = "Di luar lahan",
	notReady = "Data lahan belum siap",
}
R.Reasons = REASON

local function cell(x: number, z: number): string?
	local g = root:GetAttribute("Grid")
	if type(g) ~= "string" then
		return nil
	end
	local x0, z0 = root:GetAttribute("GridX0"), root:GetAttribute("GridZ0")
	local w, h, s = root:GetAttribute("GridW"), root:GetAttribute("GridH"), root:GetAttribute("GridCell")
	local i, j = math.floor((x - x0) / s), math.floor((z - z0) / s)
	if i < 0 or j < 0 or i >= w or j >= h then
		return "out"
	end
	local k = j * w + i + 1
	return string.sub(g, k, k)
end

function R.IsReady(): boolean
	return type(root:GetAttribute("Grid")) == "string"
end

-- One point. Returns ok, reason.
function R.CheckPoint(pos: Vector3): (boolean, string?)
	local c = cell(pos.X, pos.Z)
	if c == nil then
		return false, REASON.notReady
	elseif c == "1" then
		return true, nil
	elseif c ~= "out" then
		return false, REASON[c] or REASON["0"]
	end
	for _, z in Config.LockedZones do
		if pos.X > z.x0 and pos.X < z.x1 and pos.Z > z.z0 and pos.Z < z.z1 then
			return false, REASON.locked
		end
	end
	return false, REASON.outside
end

-- Centre plus four points at `radius`: an object may not stand half in the river.
function R.CheckFootprint(pos: Vector3, radius: number): (boolean, string?)
	local ok, why = R.CheckPoint(pos)
	if not ok then
		return false, why
	end
	local r = math.clamp(radius, 0, 8)
	for _, d in { Vector3.new(r, 0, 0), Vector3.new(-r, 0, 0), Vector3.new(0, 0, r), Vector3.new(0, 0, -r) } do
		local ok2, why2 = R.CheckPoint(pos + d)
		if not ok2 then
			return false, why2
		end
	end
	return true, nil
end

return R
