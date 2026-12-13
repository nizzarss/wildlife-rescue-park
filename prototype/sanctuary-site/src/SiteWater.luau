-- WRP Sanctuary Site — the natural waterfall and running-water effects.
-- No uploaded assets: semi-transparent curtain parts in front of the terrain cliff, falling-water
-- streaks and base mist from ParticleEmitters using a built-in Roblox texture, and a small splash
-- at the creek riffle. Particle counts are kept low for mobile.

local Config = require(script.Parent.SiteConfig)
local G = require(script.Parent.SiteGeometry)

local W = {}

local SMOKE = "rbxasset://textures/particles/smoke_main.dds"
local WATER_LIGHT = Color3.fromRGB(222, 236, 232)
local WATER_MID = Color3.fromRGB(178, 204, 196)

local rp = RaycastParams.new()
rp.FilterType = Enum.RaycastFilterType.Include
rp.FilterDescendantsInstances = { workspace.Terrain }
rp.IgnoreWater = true

local function part(parent: Instance, name: string, size: Vector3, cf: CFrame, color: Color3, transparency: number): Part
	local p = Instance.new("Part")
	p.Name = name
	p.Anchored = true
	p.CanCollide = false
	p.CanQuery = false
	p.CanTouch = false
	p.CastShadow = false
	p.Material = Enum.Material.SmoothPlastic
	p.TopSurface = Enum.SurfaceType.Smooth
	p.BottomSurface = Enum.SurfaceType.Smooth
	p.Size = size
	p.CFrame = cf
	p.Color = color
	p.Transparency = transparency
	p.Parent = parent
	return p
end

local function emitter(parent: Instance, props)
	local e = Instance.new("ParticleEmitter")
	e.Texture = SMOKE
	e.LightInfluence = 1
	for k, v in props do
		e[k] = v
	end
	e.Parent = parent
	return e
end

-- Front of the cliff face at column x, between heights y0 and y1 (largest Z of the rock)
local function cliffFront(x: number, y0: number, y1: number, zc: number): number
	local front = zc
	for y = y0, y1, 4 do
		local hit = workspace:Raycast(Vector3.new(x, y, zc + 60), Vector3.new(0, 0, -120), rp)
		if hit then
			front = math.max(front, hit.Position.Z)
		end
	end
	return front
end

function W.Build()
	local C = Config
	local Wf = C.Waterfall
	local env = workspace:WaitForChild("WRP_World"):WaitForChild("WorldEnvironment")
	local old = env:FindFirstChild("Water")
	if old then
		old:Destroy()
	end
	local root = Instance.new("Folder")
	root.Name = "Water"
	root.Parent = env
	local fall = Instance.new("Model")
	fall.Name = "Waterfall"
	fall:SetAttribute("Notes", "Natural waterfall: terrain cliff + curtain parts + particles. No uploaded assets.")
	fall.Parent = root

	local rng = Random.new(C.Seed + 7)
	local zc = G.cliffZ(Wf.x)
	local top = C.UpperRiver.waterLevel + 0.4
	local bottom = Wf.bottom - 0.5
	local height = top - bottom

	-- Curtain: overlapping strips that follow the cliff front, a little in front of the rock
	local strips = 9
	local stats = { strips = 0 }
	local fronts = {}
	for i = 1, strips do
		local u = (i - 0.5) / strips - 0.5
		local x = Wf.x + u * Wf.width
		local front = cliffFront(x, bottom + 4, top - 8, zc)
		fronts[i] = front
		local w = Wf.width / strips * rng:NextNumber(1.25, 1.6)
		local lean = rng:NextNumber(-0.04, 0.04)
		local z = front + 1.4 + rng:NextNumber(0, 0.8)
		local h = height * rng:NextNumber(0.97, 1.0)
		local cf = CFrame.new(x, top - h / 2, z) * CFrame.Angles(lean, 0, rng:NextNumber(-0.02, 0.02))
		local t = if i == 1 or i == strips then 0.62 else rng:NextNumber(0.4, 0.5)
		local strip = part(fall, ("Curtain_%d"):format(i), Vector3.new(w, h, 0.6), cf, if i % 2 == 0 then WATER_LIGHT else WATER_MID, t)
		strip.Reflectance = 0.05
		stats.strips += 1
	end
	local front = -math.huge
	for _, f in fronts do
		front = math.max(front, f)
	end

	-- Pour-over: the sheet of water bending over the lip
	local lipZ0 = zc - 6
	local lipZ1 = front + 1.8
	local lipLen = lipZ1 - lipZ0
	-- tilted so the front edge (towards the drop) is lower than the back
	part(fall, "PourOver", Vector3.new(Wf.width * 1.05, 0.5, lipLen), CFrame.new(Wf.x, top - 1.2, (lipZ0 + lipZ1) / 2) * CFrame.Angles(0.12, 0, 0), WATER_LIGHT, 0.5)

	-- Falling streaks: emitter along the lip, particles stretched along their velocity
	local source = part(fall, "FallSource", Vector3.new(Wf.width * 0.95, 0.2, 0.2), CFrame.new(Wf.x, top - 0.8, front + 1.9), WATER_LIGHT, 1)
	emitter(source, {
		Name = "FallStreaks",
		EmissionDirection = Enum.NormalId.Bottom,
		Speed = NumberRange.new(10, 16),
		Acceleration = Vector3.new(0, -60, 0),
		Lifetime = NumberRange.new(0.95, 1.15),
		Rate = 150,
		SpreadAngle = Vector2.new(4, 4),
		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 2.2), NumberSequenceKeypoint.new(1, 4.5) }),
		Squash = NumberSequence.new(2.2), -- stretched vertically on screen: falling streaks
		Orientation = Enum.ParticleOrientation.FacingCamera,
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.3), NumberSequenceKeypoint.new(0.85, 0.45), NumberSequenceKeypoint.new(1, 1) }),
		Color = ColorSequence.new(WATER_LIGHT),
		LightEmission = 0.25,
		ZOffset = 1,
	})

	-- Base: mist rising from the plunge pool and splash where the water lands
	local base = part(fall, "FallBase", Vector3.new(Wf.width * 1.1, 0.2, 6), CFrame.new(Wf.x, C.WaterLevel + 0.3, front + 5), WATER_LIGHT, 1)
	emitter(base, {
		Name = "Mist",
		EmissionDirection = Enum.NormalId.Top,
		Speed = NumberRange.new(2, 5),
		Acceleration = Vector3.new(0, 1.5, 3),
		Drag = 0.8,
		Lifetime = NumberRange.new(3, 5),
		Rate = 18,
		SpreadAngle = Vector2.new(55, 55),
		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 7), NumberSequenceKeypoint.new(1, 20) }),
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.72), NumberSequenceKeypoint.new(0.5, 0.8), NumberSequenceKeypoint.new(1, 1) }),
		Color = ColorSequence.new(Color3.fromRGB(232, 240, 238)),
		Rotation = NumberRange.new(0, 360),
		RotSpeed = NumberRange.new(-12, 12),
	})
	emitter(base, {
		Name = "Splash",
		EmissionDirection = Enum.NormalId.Top,
		Speed = NumberRange.new(5, 9),
		Acceleration = Vector3.new(0, -28, 0),
		Lifetime = NumberRange.new(0.6, 0.9),
		Rate = 36,
		SpreadAngle = Vector2.new(35, 35),
		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 1.8), NumberSequenceKeypoint.new(1, 3.5) }),
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 1) }),
		Color = ColorSequence.new(WATER_LIGHT),
		Rotation = NumberRange.new(0, 360),
	})
	-- Foam on the pool surface in front of the fall
	local foam = part(fall, "Foam", Vector3.new(Wf.width * 1.3, 0.2, 10), CFrame.new(Wf.x, C.WaterLevel + 0.15, front + 8), WATER_LIGHT, 0.55)
	foam.Shape = Enum.PartType.Block
	foam.Material = Enum.Material.SmoothPlastic

	-- Creek riffle: a small splash where the creek drops to the river level
	local T = C.Tributary
	local r = G.Trib.at(T.stepAt)
	local rf = part(root, "CreekRiffle", Vector3.new(T.halfWidth * 2, 0.2, 3), CFrame.new(r.X, C.WaterLevel + 0.6, r.Y), WATER_LIGHT, 1)
	emitter(rf, {
		Name = "RiffleSplash",
		EmissionDirection = Enum.NormalId.Top,
		Speed = NumberRange.new(2, 4),
		Acceleration = Vector3.new(0, -14, 0),
		Lifetime = NumberRange.new(0.5, 0.8),
		Rate = 12,
		SpreadAngle = Vector2.new(40, 40),
		Size = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.8), NumberSequenceKeypoint.new(1, 1.6) }),
		Transparency = NumberSequence.new({ NumberSequenceKeypoint.new(0, 0.5), NumberSequenceKeypoint.new(1, 1) }),
		Color = ColorSequence.new(WATER_LIGHT),
	})

	stats.cliffFront = math.floor(front * 10) / 10
	stats.cliffZ = math.floor(zc * 10) / 10
	stats.height = height
	return stats
end

return W
