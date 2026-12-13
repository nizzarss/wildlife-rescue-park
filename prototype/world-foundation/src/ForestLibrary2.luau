-- WRP World Foundation — converts the imported forest set v2 (GLB asset) into
-- ServerStorage.WRP_ForestLibrary2: one Model per plant, pivot at the trunk base,
-- colours from the Blender source (the importer drops them), materials, collision setup.
-- Usage after insert_asset of the forest set v2 asset into ServerStorage:
--   require(ServerStorage.WRP_WorldGen.ForestLibrary2).Build(ServerStorage.<imported model>)

local Lib = {}

local function srgb(c: number): number
	return if c <= 0.0031308 then 12.92 * c else 1.055 * c ^ (1 / 2.4) - 0.055
end
local function col(t): Color3
	return Color3.new(srgb(t[1]), srgb(t[2]), srgb(t[3]))
end

-- Linear base colours copied from generate_wrp_forest_set_02.py
local BARK_PALE, BARK = { 0.30, 0.27, 0.22 }, { 0.17, 0.14, 0.10 }
Lib.Spec = {
	EmergentA = { type = "Emergent", Wood = BARK_PALE, FoliageLow = { 0.035, 0.085, 0.03 }, FoliageHigh = { 0.08, 0.155, 0.04 }, collider = { 26, 5.0 } },
	EmergentB = { type = "Emergent", Wood = BARK_PALE, FoliageLow = { 0.03, 0.085, 0.04 }, FoliageHigh = { 0.06, 0.145, 0.07 }, collider = { 24, 5.0 } },
	CanopyA = { type = "Canopy", Wood = BARK, FoliageLow = { 0.04, 0.10, 0.03 }, FoliageHigh = { 0.08, 0.17, 0.045 }, collider = { 16, 3.4 } },
	CanopyB = { type = "Canopy", Wood = BARK, FoliageLow = { 0.05, 0.10, 0.03 }, FoliageHigh = { 0.10, 0.16, 0.04 }, collider = { 15, 3.4 } },
	CanopyC = { type = "Canopy", Wood = BARK, FoliageLow = { 0.03, 0.09, 0.045 }, FoliageHigh = { 0.06, 0.15, 0.07 }, collider = { 17, 3.4 } },
	MidA = { type = "Mid", Wood = { 0.14, 0.11, 0.08 }, FoliageLow = { 0.03, 0.08, 0.03 }, FoliageHigh = { 0.05, 0.12, 0.04 }, collider = { 6, 0.9 } },
	MidB = { type = "Mid", Wood = { 0.14, 0.11, 0.08 }, FoliageLow = { 0.035, 0.085, 0.035 }, FoliageHigh = { 0.06, 0.13, 0.05 }, collider = { 8, 0.9 } },
	RiverineA = { type = "Riverine", Wood = { 0.15, 0.13, 0.09 }, FoliageLow = { 0.04, 0.10, 0.035 }, FoliageHigh = { 0.09, 0.18, 0.06 }, collider = { 5, 2.4 } },
	RiverineB = { type = "Riverine", Wood = { 0.15, 0.13, 0.09 }, FoliageLow = { 0.04, 0.10, 0.035 }, FoliageHigh = { 0.08, 0.17, 0.05 }, collider = { 5, 2.4 } },
	PalmA = { type = "Palm", Wood = { 0.12, 0.10, 0.07 }, Fronds = { 0.05, 0.13, 0.035 } },
	PalmB = { type = "Palm", Wood = { 0.13, 0.11, 0.08 }, Fronds = { 0.06, 0.14, 0.04 } },
	PalmClumpA = { type = "PalmClump", Fronds = { 0.06, 0.14, 0.04 } },
	AroidA = { type = "Aroid", Leaves = { 0.03, 0.10, 0.03 } },
}

function Lib.Build(imported: Instance)
	local SS = game:GetService("ServerStorage")
	local lib = SS:FindFirstChild("WRP_ForestLibrary2") or Instance.new("Folder")
	lib.Name = "WRP_ForestLibrary2"
	lib:SetAttribute("SourceAssetId", imported:GetAttribute("SourceAssetId") or "")
	lib:SetAttribute("Status", "PROPOSED: forest set v2, not accepted")
	for _, c in lib:GetChildren() do
		c:Destroy()
	end
	local byVar = {}
	for _, d in imported:GetDescendants() do
		if d:IsA("MeshPart") then
			local var, layer = d.Name:match("^(%w+)_(%w+)$")
			if var and Lib.Spec[var] then
				byVar[var] = byVar[var] or {}
				byVar[var][if layer == "Trunk" then "Wood" else layer] = d
			end
		end
	end
	local made = {}
	for var, parts in byVar do
		local spec = Lib.Spec[var]
		local origin = parts.Origin
		assert(origin, var .. " has no origin marker")
		local o = origin.Position
		local m = Instance.new("Model")
		m.Name = var
		for layer, p in parts do
			if layer ~= "Origin" then
				p.Name = layer
				if spec[layer] then
					p.Color = col(spec[layer])
				end
				p.Material = if layer == "Wood" then Enum.Material.Wood else Enum.Material.LeafyGrass
				p.Anchored, p.CanCollide, p.CanTouch, p.CanQuery = true, false, false, false
				p.CollisionFidelity = Enum.CollisionFidelity.Box
				p.Parent = m
			end
		end
		if spec.collider then
			local c = Instance.new("Part")
			c.Name = "TrunkCollider"
			c.Shape = Enum.PartType.Cylinder
			c.Size = Vector3.new(spec.collider[1], spec.collider[2], spec.collider[2])
			c.CFrame = CFrame.new(o + Vector3.new(0, spec.collider[1] / 2 - 1, 0)) * CFrame.Angles(0, 0, math.rad(90))
			c.Anchored, c.CanCollide, c.CanTouch, c.CanQuery = true, true, false, true
			c.Transparency, c.CastShadow = 1, false
			c.Parent = m
		end
		m.WorldPivot = CFrame.new(o)
		-- riverine trees: turn the model so its lean points along local +X
		if spec.type == "Riverine" and m:FindFirstChild("FoliageHigh") then
			local f = m.FoliageHigh.Position
			local a = math.atan2(f.Z - o.Z, f.X - o.X)
			m:PivotTo(m:GetPivot() * CFrame.Angles(0, a, 0))
			local f2 = m.FoliageHigh.Position
			if math.abs(math.atan2(f2.Z - o.Z, f2.X - o.X)) > 0.1 then
				m:PivotTo(m:GetPivot() * CFrame.Angles(0, -2 * a, 0))
			end
		end
		m.WorldPivot = CFrame.new(o) -- identity-oriented pivot at the trunk base (parts keep their turn)
		m:PivotTo(CFrame.new())
		local _, size = m:GetBoundingBox()
		m:SetAttribute("Type", spec.type)
		m:SetAttribute("NativeHeight", math.floor(size.Y * 10) / 10)
		m.Parent = lib
		table.insert(made, var)
	end
	lib.Parent = SS
	imported:Destroy()
	table.sort(made)
	return made
end

return Lib
