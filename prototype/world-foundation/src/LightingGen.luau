-- WRP World Foundation — lighting, atmosphere, clouds and river water (v0.2).
-- Humid tropical morning: soft haze for depth, light clouds, tea-brown river water,
-- darker leaf-litter terrain colours under the forest.
-- No depth-of-field or motion blur; bloom kept low.

local Config = require(script.Parent.WorldConfig)

local L = {}

local function ensure(parent: Instance, className: string, name: string)
	local inst = parent:FindFirstChild(name) or parent:FindFirstChildOfClass(className)
	if not inst then
		inst = Instance.new(className)
		inst.Parent = parent
	end
	inst.Name = name
	return inst
end

function L.Apply()
	local C = Config.Lighting
	local Lg = game:GetService("Lighting")
	Lg.ClockTime = C.ClockTime
	Lg.GeographicLatitude = 1
	Lg.Brightness = C.Brightness
	Lg.Ambient = C.Ambient
	Lg.OutdoorAmbient = C.OutdoorAmbient
	Lg.EnvironmentDiffuseScale = C.EnvironmentDiffuseScale
	Lg.EnvironmentSpecularScale = C.EnvironmentSpecularScale
	Lg.ShadowSoftness = C.ShadowSoftness
	Lg.GlobalShadows = true

	local atm = ensure(Lg, "Atmosphere", "Atmosphere")
	for k, v in C.Atmosphere do
		atm[k] = v
	end
	local cc = ensure(Lg, "ColorCorrectionEffect", "WRP_ColorCorrection")
	for k, v in C.ColorCorrection do
		cc[k] = v
	end
	local bloom = ensure(Lg, "BloomEffect", "Bloom")
	for k, v in C.Bloom do
		bloom[k] = v
	end
	local rays = ensure(Lg, "SunRaysEffect", "SunRays")
	for k, v in C.SunRays do
		rays[k] = v
	end
	local dof = Lg:FindFirstChildOfClass("DepthOfFieldEffect")
	if dof then
		dof.Enabled = false
	end

	local T = workspace.Terrain
	local clouds = ensure(T, "Clouds", "Clouds")
	for k, v in C.Clouds do
		clouds[k] = v
	end
	T.WaterColor = C.Water.Color
	T.WaterTransparency = C.Water.Transparency
	T.WaterReflectance = C.Water.Reflectance
	T.WaterWaveSize = C.Water.WaveSize
	T.WaterWaveSpeed = C.Water.WaveSpeed
	for name, color in C.TerrainColors do
		T:SetMaterialColor(Enum.Material[name], color)
	end
	return true
end

return L
