--!strict
-- WRP World Foundation — configuration.
-- Every size, plot and zone value here is a PROPOSED prototype value. Exact sanctuary
-- dimensions, build limits and fixed-vs-sculptable terrain are OPEN in Product Bible v1.2 §15.
-- Change the numbers here and re-run the generator; nothing is hard-coded elsewhere.

local Config = {}

Config.Version = "0.1.0"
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

-- Vegetation caps for the world environment (kept low on purpose for PC + mobile).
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
