--!strict
-- WRP World Foundation — configuration.
-- Every size, plot and zone value here is a PROPOSED prototype value. Exact sanctuary
-- dimensions, build limits and fixed-vs-sculptable terrain are OPEN in Product Bible v1.2 §15.
-- Change the numbers here and re-run the generator; nothing is hard-coded elsewhere.

local Config = {}

Config.Version = "0.2.0"
Config.Seed = 20261213

-- World: 1024 x 1024 studs, centred on the origin. Units are studs.
Config.Half = 512
Config.Voxel = 4
Config.YMin = -24
Config.YMax = 124
Config.WaterLevel = 4 -- on the voxel grid, so water voxels are never half air

-- Valley floor and the surrounding hills that frame the world and hide its edge.
Config.Floor = 11
Config.RimStart = 380 -- superellipse distance where the hills begin
Config.RimEnd = 500
Config.RimHeight = 72

-- Main river (world anchor): centre line x = offset + ampA*sin(z/perA) + ampB*sin(z/perB + phaseB)
Config.River = {
	offset = 40,
	ampA = 70,
	perA = 150,
	ampB = 22,
	perB = 61,
	phaseB = 1.1,
	halfWidth = 15,
	halfWidthVar = 4,
	depth = 9,
	bank = 14,
}

-- Natural shallow crossing with stepping stones.
Config.Ford = { z = 20, halfLength = 9, depth = 1.4 }

-- Tributary creek from the north-east hills into the river.
Config.Creek = {
	halfWidth = 4.5,
	depth = 3,
	bank = 7,
	points = { { 486, -392 }, { 390, -368 }, { 270, -346 }, { 150, -352 }, { 30, -334 }, { -10, -322 } },
}

-- Arrival clearing (world-provided, not buildable).
Config.Spawn = Vector3.new(-262, 0, 318)
Config.ArrivalRadius = 30

-- Player-built environment: buildable plots (PROPOSED). Only Plot_Start is unlocked.
-- Plots stay empty: the player places habitats, facilities, paths and plants here.
Config.Plots = {
	{ name = "Plot_Start", unlocked = true, x0 = -210, x1 = -20, z0 = 110, z1 = 290, context = "LowlandRainforest" },
	{ name = "Plot_West_North", unlocked = false, x0 = -300, x1 = -120, z0 = -280, z1 = -95, context = "LowlandRainforest" },
	{ name = "Plot_East_South", unlocked = false, x0 = 170, x1 = 300, z0 = 95, z1 = 280, context = "LowlandRainforest / riverine edge" },
	{ name = "Plot_East_Mid", unlocked = false, x0 = 155, x1 = 330, z0 = -45, z1 = 70, context = "LowlandRainforest" },
	{ name = "Plot_East_North", unlocked = false, x0 = 85, x1 = 300, z0 = -280, z1 = -75, context = "LowlandRainforest" },
}

-- World environment: a natural forest grove between the western plots (PROPOSED world anchor).
Config.Grove = { x0 = -320, x1 = -70, z0 = -70, z1 = 92 }

-- Natural lookout on the western hills.
Config.Viewpoint = Vector3.new(-438, 0, 8)

-- World trails for exploration (terrain material Ground). Player-built paths come later.
Config.TrailHalfWidth = 3
Config.RiversideOffset = 26 -- riverside trails run this far beyond the water edge
Config.Trails = {
	Arrival = { { -262, 318 }, { -232, 292 }, { -226, 200 }, { -226, 104 }, { -180, 60 }, { -120, 30 }, { -60, 18 }, { 27, 20 } },
	Viewpoint = { { -180, 60 }, { -260, 40 }, { -340, 22 }, { -400, 12 }, { -438, 8 } },
}
Config.RiversideTrailZ = { -300, 330 }

-- v0.2 rainforest refinement: forest-density field (WorldGeometry.forestDensity)
Config.Forest = {
	-- Forest is the default land cover; openness is the exception (plots, trails, arrival,
	-- viewpoint, river). Low-frequency noise carves natural light gaps into the forest.
	base = 0.62,
	rimBonus = 0.3,
	groveBonus = 0.2,
	noiseBase = 0.9, -- density multiplier = noiseBase + noiseLarge*noise(80 st) + noiseSmall*noise(25 st)
	noiseLarge = 0.75,
	noiseSmall = 0.22,
	plotMargin = 6, -- studs of open edge kept around every buildable plot
	plotRamp = 22, -- forest thickens over this distance away from a plot
	trailClear = 4,
	trailRamp = 8,
	floorThreshold = 0.3, -- terrain becomes leaf-litter forest floor above this density
}

-- v0.2 vegetation caps (rainforest layers). Trees use WRP_ForestLibrary2 (set v2);
-- ferns, shrubs and pandan still come from WRP_ForestLibrary (set v1).
Config.Veg2 = {
	-- Fewer, larger trees close the canopy at a lower part count than many small ones.
	-- Candidates are taken in order of forest density, so the densest areas close up first
	-- and thinner areas stay as light gaps filled by mid-storey trees and palms.
	-- Trees grow larger away from trails and plots ("deep" forest, hills), where there is no
	-- close-up scale reference; crown area grows with scale squared at the same part count.
	emergents = 30,
	emergentScale = { 1.45, 1.85 },
	emergentMinDist = 70,
	canopy = 330,
	canopyScaleNear = { 1.1, 1.4 }, -- next to trails and plots
	canopyScaleDeep = { 1.45, 1.85 }, -- 60+ studs away from trails and plots
	crownSpacing = 10.5, -- canopy trunk spacing radius per unit of scale; crowns overlap
	mid = 200,
	midScale = { 1.1, 1.7 },
	riverine = 60,
	palms = 220,
	palmScale = { 0.9, 1.5 },
	aroids = 100,
	palmClumps = 80,
	ferns = 160,
	shrubs = 60,
	pandan = 60,
	closeRange = 40, -- trees within this distance of a trail keep full mesh detail
	-- Understory (mid-storey, palms, ground plants) is concentrated in the band the player
	-- actually sees at eye level: along trails and around plot edges. Deep forest gets the
	-- canopy, which is what is visible of it from the trails, the viewpoint and the air.
	viewBandTrail = 40,
	viewBandPlot = 45,
}

-- Lighting and atmosphere (v0.2): humid tropical morning, no blur or heavy fog.
Config.Lighting = {
	ClockTime = 9.4,
	Brightness = 2.4,
	Ambient = Color3.fromRGB(64, 70, 62),
	OutdoorAmbient = Color3.fromRGB(112, 122, 110),
	EnvironmentDiffuseScale = 0.65,
	EnvironmentSpecularScale = 0.35,
	ShadowSoftness = 0.25,
	Atmosphere = { Density = 0.28, Offset = 0.08, Color = Color3.fromRGB(196, 208, 198), Decay = Color3.fromRGB(104, 118, 104), Glare = 0.12, Haze = 1.15 },
	ColorCorrection = { Saturation = 0.08, Contrast = 0.07, TintColor = Color3.fromRGB(252, 255, 248) },
	Bloom = { Intensity = 0.2, Size = 24, Threshold = 1.7 },
	SunRays = { Intensity = 0.06, Spread = 0.8 },
	Clouds = { Cover = 0.62, Density = 0.55, Color = Color3.fromRGB(240, 242, 238) },
	Water = { Color = Color3.fromRGB(70, 74, 48), Transparency = 0.3, Reflectance = 0.3, WaveSize = 0.06, WaveSpeed = 6 },
	-- Terrain material colours: darker olive leaf litter under the forest so the floor no
	-- longer reads as lawn; the open Grass of the buildable plots stays brighter.
	TerrainColors = {
		LeafyGrass = Color3.fromRGB(60, 74, 38),
		Mud = Color3.fromRGB(74, 60, 44),
		Grass = Color3.fromRGB(86, 110, 58),
	},
}

-- v0.1 vegetation caps (kept for the v0.1 generator path).
Config.Veg = {
	rim = 80,
	ridge = 24,
	grove = 40,
	riverine = 34,
	arrivalTrees = 6,
	pandan = 60,
	riparianFern = 30,
	trailPlants = 60,
}

return Config
