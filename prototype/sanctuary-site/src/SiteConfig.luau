-- WRP Sanctuary Site — configuration (tahap 1, v0.1).
-- One natural tropical site on which players build their own habitats (PO 2026-12-13).
-- All numbers are PROPOSED. North is -Z, east is +X. Heights in studs.

local Config = {}

Config.Version = "0.1.0"
Config.Seed = 20261213
Config.Half = 1024 -- map is 2048 x 2048 studs
Config.Voxel = 4
Config.YMin = -4
Config.YMax = 176
Config.Floor = 13 -- average height of the open land
Config.WaterLevel = 8 -- main river, plunge pool, oxbow, wet basin (on the voxel grid)

-- Land the player owns: a rounded rectangle with a wobbly edge. Outside it: world forest.
Config.Property = { halfX = 800, halfZ = 720, radius = 260, wobble = 45 }
Config.Rim = { height = 55, width = 360 } -- forest hills rising outside the property

-- North mountains and the cliff the waterfall drops from
Config.Mountain = { startZ = -620, height = 110, width = 320 }
Config.Cliff = { z = -640, x = -40, halfWidth = 130, blend = 90, top = 62, bend = 0.0035, sheerHalf = 35 }
Config.UpperRiver = {
	waterLevel = 56,
	halfWidth = 13,
	depth = 5,
	points = { Vector2.new(-40, -640), Vector2.new(-60, -720), Vector2.new(-10, -800), Vector2.new(-40, -900), Vector2.new(-15, -1030) },
}
Config.Pool = { x = -40, z = -585, radius = 48, depth = 7 }
Config.Waterfall = { x = -40, z = -641, width = 24, top = 57, bottom = 8 }

-- Main river: Bezier chain from the plunge pool to the south edge (P, C, C, P, C, C, P ...)
Config.River = {
	halfWidthStart = 14,
	halfWidthEnd = 22,
	depth = 6,
	bank = 7,
	plain = 30,
	points = {
		Vector2.new(-38, -540),
		Vector2.new(-137, -410), Vector2.new(68, -307), Vector2.new(-34, -188),
		Vector2.new(-137, -68), Vector2.new(-239, 0), Vector2.new(-137, 119),
		Vector2.new(-34, 239), Vector2.new(205, 205), Vector2.new(239, 341),
		Vector2.new(273, 461), Vector2.new(137, 546), Vector2.new(188, 785),
		Vector2.new(210, 880), Vector2.new(170, 960), Vector2.new(190, 1040),
	},
}
Config.Island = { x = 246, z = 372, rx = 30, rz = 15, widen = 38 }
Config.Sandbars = {
	{ x = -10, z = -170, rx = 22, rz = 12 },
	{ x = -170, z = 60, rx = 20, rz = 11 },
	{ x = 205, z = 430, rx = 18, rz = 10 },
}
Config.Oxbow = { halfWidth = 11, depth = 4, points = { Vector2.new(-324, -17), Vector2.new(-392, 34), Vector2.new(-382, 137), Vector2.new(-307, 177) } }
Config.Tributary = {
	halfWidth = 7,
	depth = 3,
	upperLevel = 12, -- spring and upper reach; drops to the main river level at a rocky riffle
	stepAt = 0.45, -- fraction of its length where the riffle is
	points = { Vector2.new(520, -60), Vector2.new(444, 0), Vector2.new(341, 17), Vector2.new(290, 137), Vector2.new(205, 275) },
	spring = { x = 520, z = -60, radius = 18 },
}

-- Land forms (centre, radii, added height)
Config.Highland = { x = -560, z = -480, rx = 330, rz = 190, height = 30, falloff = 110 }
Config.Lookout = { x = -215, z = -430, radius = 30, height = 6, lookAt = Vector2.new(-40, -600) } -- faces the waterfall and the upper valley
Config.EastRidge = { x = 760, z = -330, rx = 150, rz = 300, height = 38, falloff = 120 }
Config.Hills = {
	{ x = 478, z = -375, r = 95, h = 14 },
	{ x = -392, z = 461, r = 80, h = 9 },
	{ x = 120, z = -470, r = 110, h = 10 },
	{ x = 560, z = 380, r = 90, h = 8 },
	{ x = -560, z = 120, r = 70, h = 6 },
}
Config.Mounds = {
	{ x = -683, z = 239, r = 24, h = 5 }, { x = 137, z = -34, r = 22, h = 4.5 }, { x = 683, z = 137, r = 26, h = 5 },
	{ x = -470, z = 330, r = 18, h = 4 }, { x = 380, z = -120, r = 20, h = 4 }, { x = -40, z = 420, r = 22, h = 4.5 },
	{ x = 520, z = -10, r = 18, h = 4 }, { x = -620, z = -80, r = 20, h = 4 },
}
Config.Ponds = {
	{ x = -546, z = -102, r = 26 }, { x = -717, z = 461, r = 22 }, { x = 614, z = 205, r = 24 },
	{ x = -250, z = 330, r = 18 }, { x = 330, z = -230, r = 20 },
}
Config.WetBasin = { x = 444, z = 512, rx = 164, rz = 89, pools = { { x = 375, z = 471, r = 22 }, { x = 529, z = 567, r = 24 }, { x = 470, z = 520, r = 14 } } }
Config.SandyPatch = { x = -68, z = 563, rx = 64, rz = 30 }

-- Arrival: road from the west edge to the entrance on the property's south-west edge
Config.Road = { halfWidth = 6, valley = 34, points = { Vector2.new(-1040, 705), Vector2.new(-930, 650), Vector2.new(-820, 600), Vector2.new(-735, 560) } }
Config.Gate = { x = -735, z = 560, clearing = 42 }
Config.Spawn = Vector3.new(-700, 0, 530)

-- Zones (axis-aligned; clipped by the property edge in game logic later)
Config.Zones = {
	{ name = "Zona_Awal", kind = "StartZone", rule = "Build", order = 0, x0 = -760, x1 = -250, z0 = 85, z1 = 640 },
	{ name = "Ekspansi_BaratLaut", kind = "ExpansionZone", rule = "Locked", order = 1, x0 = -780, x1 = -200, z0 = -690, z1 = 85 },
	{ name = "Ekspansi_Utara", kind = "ExpansionZone", rule = "Locked", order = 2, x0 = -200, x1 = 320, z0 = -560, z1 = 85 },
	{ name = "Ekspansi_Timur", kind = "ExpansionZone", rule = "Locked", order = 3, x0 = 320, x1 = 780, z0 = -690, z1 = 85 },
	{ name = "Ekspansi_Selatan", kind = "ExpansionZone", rule = "Locked", order = 4, x0 = -250, x1 = 780, z0 = 85, z1 = 700 },
}

-- Vegetation caps
Config.Veg = {
	frameCanopy = 400,
	frameEmergent = 30,
	frameMid = 180,
	framePalms = 130,
	riverine = 90,
	pandan = 60,
	groves = 18, -- small forest patches on the player's land
	loneTrees = 35,
	plants = 240, -- shrubs, ferns, aroids, palm clumps on the player's land
	lookoutCone = 55, -- degrees each side; no tall trees in front of the lookout
	lookoutRange = 420,
}

-- Lighting: humid tropical morning (same values as World Foundation v0.2), clearer green water
Config.Lighting = {
	ClockTime = 9.4,
	Brightness = 2.4,
	Ambient = Color3.fromRGB(64, 70, 62),
	OutdoorAmbient = Color3.fromRGB(112, 122, 110),
	EnvironmentDiffuseScale = 0.65,
	EnvironmentSpecularScale = 0.35,
	ShadowSoftness = 0.25,
	Atmosphere = { Density = 0.26, Offset = 0.08, Color = Color3.fromRGB(196, 208, 198), Decay = Color3.fromRGB(104, 118, 104), Glare = 0.12, Haze = 1.1 },
	ColorCorrection = { Saturation = 0.08, Contrast = 0.07, TintColor = Color3.fromRGB(252, 255, 248) },
	Bloom = { Intensity = 0.2, Size = 24, Threshold = 1.7 },
	SunRays = { Intensity = 0.06, Spread = 0.8 },
	Clouds = { Cover = 0.6, Density = 0.55, Color = Color3.fromRGB(240, 242, 238) },
	Water = { Color = Color3.fromRGB(62, 96, 84), Transparency = 0.35, Reflectance = 0.3, WaveSize = 0.06, WaveSpeed = 6 },
	TerrainColors = {
		LeafyGrass = Color3.fromRGB(60, 74, 38),
		Mud = Color3.fromRGB(74, 60, 44),
		Grass = Color3.fromRGB(92, 116, 60),
		Sand = Color3.fromRGB(182, 164, 124),
		Ground = Color3.fromRGB(112, 96, 72),
		Rock = Color3.fromRGB(112, 104, 92),
		Slate = Color3.fromRGB(88, 90, 82),
	},
}

return Config
