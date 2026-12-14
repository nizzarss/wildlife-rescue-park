-- WRP Builder prototype 0.1 — shared settings (ReplicatedStorage.WRP_Build.BuildConfig)
-- Status: PROPOSED (2026-12-14). Every number here is a starting value for play tests.

local C = {}

C.Version = "0.2.0"

-- Buildability grid over the open start zone (published by the server, read by both sides).
-- Codes: "1" build, "0" outside the land, "2" road, "3" water, "4" entrance, "5" river corridor.
-- Locked zones are answered from the zone boxes below.
C.GridCell = 4
C.StartZone = { name = "Zona_Awal", x0 = -760, x1 = -250, z0 = 85, z1 = 640 }
-- Copied from prototype/sanctuary-site/src/SiteConfig.luau (Config.Zones). Locked until unlocks exist.
C.LockedZones = {
	{ name = "Ekspansi_BaratLaut", x0 = -780, x1 = -200, z0 = -690, z1 = 85 },
	{ name = "Ekspansi_Utara", x0 = -200, x1 = 320, z0 = -560, z1 = 85 },
	{ name = "Ekspansi_Timur", x0 = 320, x1 = 780, z0 = -690, z1 = 85 },
	{ name = "Ekspansi_Selatan", x0 = -250, x1 = 780, z0 = 85, z1 = 700 },
}

-- Limits (server checked)
C.MaxObjects = 1500 -- placed objects per server
C.ActionsPerSecond = 8 -- per player
C.MinScale, C.MaxScale = 0.8, 1.25

-- Placing
C.ScaleJitter = 0.06 -- each placed object gets a random size within ±6 %, shown in the preview first
C.Rotate = {
	step = 45, -- degrees per tap of R or a rotate button
	holdDelay = 0.25, -- seconds before a held key or button starts turning smoothly
	spinSpeed = 140, -- degrees per second while held
	snap = 15, -- degrees, while Shift is held during drag-rotate
}

-- Catalog curation. Pack splitting (PR #14) also produced loose leaves and chips; a variant is
-- shown only when its largest side is at least this share of the largest variant of its pack.
C.MinVariantShare = 0.35
-- Sources kept out of the catalog for now. BambooPack holds fence pieces and one 79-stud scene,
-- which belong to the later fence and path tools, not to nature placement.
C.HiddenSources = { BambooPack = true }

-- Camera (studs, degrees)
C.Camera = {
	minDist = 14, maxDist = 260, startDist = 70,
	minPitch = 22, maxPitch = 82, startPitch = 48,
	panSpeed = 1.1, -- x distance per second
	orbitSpeed = 90, -- degrees per second (keys)
	dragOrbit = 0.25, -- degrees per pixel (right mouse drag)
	zoomStep = 0.12, -- share of distance per wheel notch
	smooth = 12, -- higher = snappier
}

-- Catalog: categories in display order
C.Categories = {
	{ id = "Batu", label = "Batu" },
	{ id = "Kayu", label = "Kayu & tunggul" },
	{ id = "Tanaman", label = "Tanaman" },
	{ id = "Pohon", label = "Pohon & bambu" },
}

-- Library sources -> category and Indonesian name. Pack variants get a number after the name.
C.Sources = {
	-- procedural nature pack (ServerStorage.WRP_NatureLibrary)
	WRP_BIO_BatuLumut_S = { cat = "Batu", name = "Batu lumut kecil" },
	WRP_BIO_BatuLumut_M = { cat = "Batu", name = "Batu lumut sedang" },
	WRP_BIO_BatuLumut_L = { cat = "Batu", name = "Batu lumut besar" },
	WRP_BIO_Tunggul_A = { cat = "Kayu", name = "Tunggul" },
	WRP_BIO_KayuTumbang_A = { cat = "Kayu", name = "Batang tumbang" },
	WRP_BIO_Ketapang_A = { cat = "Pohon", name = "Ketapang" },
	WRP_BIO_Beringin_A = { cat = "Pohon", name = "Beringin" },
	WRP_BIO_RaksasaBerbanir_A = { cat = "Pohon", name = "Pohon raksasa berbanir" },
	-- third-party pack (ServerStorage.WRP_ThirdPartyLibrary/<Source>)
	RockMossy = { cat = "Batu", name = "Batu berlumut" },
	RockPack = { cat = "Batu", name = "Batu sungai" },
	RockMossBoulder = { cat = "Batu", name = "Bongkah berlumut" },
	RockFlat = { cat = "Batu", name = "Batu pipih" },
	Rock01 = { cat = "Batu", name = "Batu kecil" },
	LogFallen = { cat = "Kayu", name = "Pohon tumbang berakar" },
	LogMossy = { cat = "Kayu", name = "Kayu lapuk" },
	Stump = { cat = "Kayu", name = "Tunggul kecil" },
	StumpForest = { cat = "Kayu", name = "Tunggul berlumut" },
	Roots = { cat = "Kayu", name = "Akar mencuat" },
	Alocasia = { cat = "Tanaman", name = "Sente" },
	Taro = { cat = "Tanaman", name = "Talas" },
	TaroSmall = { cat = "Tanaman", name = "Talas kecil" },
	Fern01 = { cat = "Tanaman", name = "Pakis" },
	FernBeech = { cat = "Tanaman", name = "Pakis pucuk merah" },
	MonsteraBush = { cat = "Tanaman", name = "Monstera" },
	PlantLow = { cat = "Tanaman", name = "Kembang sepatu" },
	TropicalPlant2 = { cat = "Tanaman", name = "Aglonema" },
	BushReal = { cat = "Tanaman", name = "Rumput semak" },
	ShrubLow = { cat = "Tanaman", name = "Pakis rendah" },
	PalmTropical = { cat = "Pohon", name = "Kelapa" },
	PalmReal = { cat = "Pohon", name = "Palem besar" },
	TreeLow = { cat = "Pohon", name = "Pohon kecil" },
	BambooTree = { cat = "Pohon", name = "Rumpun bambu" },
	BambooSet = { cat = "Pohon", name = "Bambu" },
	BambooPack = { cat = "Pohon", name = "Bambu & pagar bambu" },
}

-- Names shown for natural plants (NaturalKind from SiteVegetation)
C.NaturalNames = {
	Tree = "Pohon", BigTree = "Pohon besar", RiverTree = "Pohon tepi sungai", SmallTree = "Pohon kecil",
	Palm = "Palem", PalmClump = "Rumpun palem", Shrub = "Semak", Fern = "Pakis", Aroid = "Talas-talasan",
	Pandan = "Pandan", Wood = "Kayu", Rock = "Batu", Plant = "Tanaman",
}

-- Natural kinds that leave a stump when felled
C.StumpAfterFelling = {
	Tree = true, BigTree = true, RiverTree = true, SmallTree = true, Palm = true, PalmClump = false,
}

-- UI colours (forest dusk palette)
C.UI = {
	panel = Color3.fromRGB(24, 30, 24), panel2 = Color3.fromRGB(36, 45, 35), line = Color3.fromRGB(70, 86, 64),
	text = Color3.fromRGB(238, 232, 214), dim = Color3.fromRGB(168, 176, 150), accent = Color3.fromRGB(214, 160, 72),
	ok = Color3.fromRGB(120, 210, 120), bad = Color3.fromRGB(226, 92, 72), warn = Color3.fromRGB(240, 180, 70),
}

return C
