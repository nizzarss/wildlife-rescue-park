-- WRP Sanctuary Site — converts the imported nature pack 01 (GLB asset) into
-- ServerStorage.WRP_NatureLibrary: one Model per object, pivot at the base, colours from the
-- Blender source (the importer drops them), materials, colliders and catalog attributes.
-- Usage after the PO has approved the upload and the asset is inserted into ServerStorage:
--   require(ServerStorage.WRP_SiteGen.NatureLibrary).Build(ServerStorage.<imported model>)
-- Status: PROPOSED. Nothing is uploaded or built until the PO approves.

local Lib = {}

local function srgb(c: number): number
	return if c <= 0.0031308 then 12.92 * c else 1.055 * c ^ (1 / 2.4) - 0.055
end
local function col(t): Color3
	return Color3.new(srgb(t[1]), srgb(t[2]), srgb(t[3]))
end

local M = Enum.Material
-- Linear base colours copied from wrp_nature_pack_01.py. `layers` maps mesh layer -> {colour, material}.
-- `collider`: trees {height, diameter} trunk cylinder; "hull" = the visual mesh itself collides.
Lib.Spec = {
	BeringinA = {
		asset = "WRP_BIO_Beringin_A", catalog = "BIO-012", kind = "Tree", class = "XL",
		layers = { Wood = { { 0.13, 0.10, 0.075 }, M.Wood }, Roots = { { 0.10, 0.075, 0.055 }, M.Wood },
			FoliageLow = { { 0.022, 0.060, 0.022 }, M.LeafyGrass }, FoliageHigh = { { 0.045, 0.112, 0.030 }, M.LeafyGrass } },
		collider = { 10, 4.4 },
	},
	KetapangA = {
		asset = "WRP_BIO_Ketapang_A", catalog = "BIO-NEW-ketapang", kind = "Tree", class = "L",
		layers = { Wood = { { 0.12, 0.10, 0.08 }, M.Wood }, FoliageLow = { { 0.03, 0.085, 0.022 }, M.LeafyGrass },
			FoliageHigh = { { 0.07, 0.16, 0.035 }, M.LeafyGrass }, FoliageAccent = { { 0.24, 0.045, 0.018 }, M.LeafyGrass } },
		collider = { 7, 2.0 },
	},
	TualangA = {
		asset = "WRP_BIO_RaksasaBerbanir_A", catalog = "BIO-011", kind = "BigTree", class = "L",
		layers = { Wood = { { 0.21, 0.19, 0.16 }, M.Wood }, FoliageLow = { { 0.03, 0.08, 0.03 }, M.LeafyGrass },
			FoliageHigh = { { 0.065, 0.14, 0.04 }, M.LeafyGrass } },
		collider = { 40, 5.6 },
	},
	BoulderS = { asset = "WRP_BIO_BatuLumut_S", catalog = "BIO-065", kind = "Rock", class = "S",
		layers = { Rock = { { 0.095, 0.09, 0.08 }, M.Rock }, Moss = { { 0.05, 0.12, 0.03 }, M.Grass } }, collider = "hull" },
	BoulderM = { asset = "WRP_BIO_BatuLumut_M", catalog = "BIO-065", kind = "Rock", class = "M",
		layers = { Rock = { { 0.095, 0.09, 0.08 }, M.Rock }, Moss = { { 0.05, 0.12, 0.03 }, M.Grass } }, collider = "hull" },
	BoulderL = { asset = "WRP_BIO_BatuLumut_L", catalog = "BIO-065", kind = "Rock", class = "M",
		layers = { Rock = { { 0.095, 0.09, 0.08 }, M.Rock }, Moss = { { 0.05, 0.12, 0.03 }, M.Grass } }, collider = "hull" },
	StumpA = { asset = "WRP_BIO_Tunggul_A", catalog = "BIO-072", kind = "Stump", class = "S",
		layers = { Wood = { { 0.11, 0.09, 0.07 }, M.Wood }, Cut = { { 0.42, 0.30, 0.17 }, M.WoodPlanks } }, collider = "hull" },
	FallenLogA = { asset = "WRP_BIO_KayuTumbang_A", catalog = "BIO-071", kind = "Log", class = "M",
		layers = { Wood = { { 0.11, 0.09, 0.07 }, M.Wood }, Cut = { { 0.40, 0.29, 0.17 }, M.WoodPlanks }, Moss = { { 0.05, 0.12, 0.03 }, M.Grass } },
		collider = "hull" },
	WaterfallCurtain = { asset = "WRP_WLD_TiraiAirTerjun_A", catalog = "", kind = "WorldFeature", class = "M",
		layers = { Water = { { 0.62, 0.76, 0.76 }, M.SmoothPlastic } }, collider = nil, transparency = 0.42 },
}

function Lib.Build(imported: Instance)
	local SS = game:GetService("ServerStorage")
	local lib = SS:FindFirstChild("WRP_NatureLibrary") or Instance.new("Folder")
	lib.Name = "WRP_NatureLibrary"
	lib:SetAttribute("SourceAssetId", imported:GetAttribute("SourceAssetId") or "")
	lib:SetAttribute("Status", "PROPOSED: nature pack 01, not accepted")
	for _, c in lib:GetChildren() do
		c:Destroy()
	end
	local byVar = {}
	for _, d in imported:GetDescendants() do
		if d:IsA("MeshPart") then
			-- The importer names a MeshPart after the mesh data (BeringinA_Trunk) and its parent
			-- Model after the Blender object (BeringinA_Wood or BoulderL_Rock_Node). The object
			-- name carries the layer, so it wins when the parent has one.
			local key = d.Name
			local parentName = d.Parent and d.Parent.Name:gsub("_Node$", "") or ""
			if parentName:match("^%w+_%w+$") then
				key = parentName
			end
			local var, layer = key:match("^(%w+)_(%w+)$")
			if var and Lib.Spec[var] then
				byVar[var] = byVar[var] or {}
				byVar[var][layer] = d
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
		m.Name = spec.asset
		for layer, p in parts do
			if layer ~= "Origin" then
				local def = spec.layers[layer]
				p.Name = layer
				if def then
					p.Color = col(def[1])
					p.Material = def[2]
				end
				if spec.transparency then
					p.Transparency = spec.transparency
					p.CastShadow = false
				end
				local hull = spec.collider == "hull" and (layer == "Rock" or layer == "Wood")
				p.Anchored, p.CanTouch = true, false
				p.CanCollide = hull
				-- the solid part of rocks, stumps and logs is also what the builder selects
				p.CanQuery = hull
				p.CollisionFidelity = if hull then Enum.CollisionFidelity.Hull else Enum.CollisionFidelity.Box
				p.Parent = m
			end
		end
		if type(spec.collider) == "table" then
			local c = Instance.new("Part")
			c.Name = "TrunkCollider"
			c.Shape = Enum.PartType.Cylinder
			c.Size = Vector3.new(spec.collider[1], spec.collider[2], spec.collider[2])
			c.CFrame = CFrame.new(o + Vector3.new(0, spec.collider[1] / 2 - 1, 0)) * CFrame.Angles(0, 0, math.rad(90))
			-- the trunk collider is also the selection part for the builder
			c.Anchored, c.CanCollide, c.CanTouch, c.CanQuery = true, true, false, true
			c.Transparency, c.CastShadow = 1, false
			c.Parent = m
		end
		origin:Destroy()
		m.WorldPivot = CFrame.new(o)
		m:PivotTo(CFrame.new())
		local _, size = m:GetBoundingBox()
		m:SetAttribute("Variant", var)
		m:SetAttribute("CatalogId", spec.catalog)
		m:SetAttribute("NaturalKind", spec.kind)
		m:SetAttribute("SizeClass", spec.class)
		m:SetAttribute("NativeHeight", math.floor(size.Y * 10) / 10)
		m:SetAttribute("Status", "PROPOSED")
		m.Parent = lib
		table.insert(made, spec.asset)
	end
	lib.Parent = SS
	imported:Destroy()
	table.sort(made)
	return made
end

return Lib
