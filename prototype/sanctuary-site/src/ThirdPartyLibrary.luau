-- WRP Sanctuary Site — turns the uploaded third-party nature assets (Nature Pack 01, Sketchfab
-- models collected by the PO) into ServerStorage.WRP_ThirdPartyLibrary.
--   * works on unlinked copies; the inserted packages in ServerStorage.WRP_ImportedAssets stay as uploaded
--   * leaf textures get SurfaceAppearance.AlphaMode = Transparency (the importer leaves some leaf
--     cards as opaque squares or as Overlay, which shows white around the leaves)
--   * packs are split into variants: mesh parts whose ground footprints (XZ boxes) overlap form one
--     variant, so a pack of 17 rocks becomes 17 rocks and a bamboo clump stays one clump
--   * every variant: anchored, pivot at the bottom centre, placed at the origin, credit attributes
-- Usage: require(ServerStorage.WRP_SiteGen.ThirdPartyLibrary).Build(ServerStorage.WRP_ImportedAssets)
-- Status: PROPOSED. Uploaded 2026-12-13 with the PO's approval; nothing here is accepted yet.

local Lib = {}

-- foliage: "all" = every mesh part is foliage; a list = Lua patterns on the part name, or
-- "tex:<id>" for a colour map id (ids belong to revision 1 of each asset).
-- split: nil = by overlapping footprints, "none" = the whole asset is one plant, "parts" = one variant per mesh part.
Lib.Spec = {
	RockMossy = { id = "90436661025712", kind = "Rock", credit = "Mossy Rock by PionX", licence = "CC-BY-4.0", foliage = nil },
	RockPack = { id = "83032458404085", kind = "Rock", credit = "Free Rock Assets Pack by JonhGillessen", licence = "CC-BY-4.0", foliage = nil },
	RockMossBoulder = { id = "135843433930066", kind = "Rock", credit = "a moss-covered rock or mossy boulder 3d model by iGauravRajput", licence = "CC-BY-4.0", foliage = nil },
	RockFlat = { id = "104197070468342", kind = "Rock", credit = "Flat Rock Agisoft Photoscan by Kless Gyzen", licence = "CC-BY-4.0", foliage = nil },
	Rock01 = { id = "102680347374618", kind = "Rock", credit = "Rock 01 by KeplarStudios", licence = "Sketchfab Standard", foliage = nil },
	LogFallen = { id = "137575570331862", kind = "Wood", credit = "Fallen Tree by SmallpolyArt", licence = "CC-BY-4.0", foliage = nil },
	LogMossy = { id = "99395922032727", kind = "Wood", credit = "Mossy old tree log by Julian Malik", licence = "CC-BY-4.0", foliage = nil },
	Stump = { id = "109651414810274", kind = "Wood", credit = "Tree Stump by AspectStudios", licence = "CC-BY-4.0", foliage = nil },
	StumpForest = { id = "116153288881328", kind = "Wood", credit = "Tree stump in a german forest by toxiccrack", licence = "CC-BY-4.0", foliage = nil },
	Roots = { id = "107574272933523", kind = "Wood", credit = "a tree roots by SibeYu", licence = "CC-BY-4.0", foliage = nil },
	Alocasia = { id = "137052181274304", kind = "Plant", credit = "Alocasia macrorrhizos by DJMiddi", licence = "CC-BY-4.0", foliage = "all" },
	Taro = { id = "98168957664655", kind = "Plant", credit = "Taro by The_Structure_World", licence = "CC-BY-4.0", foliage = "all" },
	TaroSmall = { id = "126344575614658", kind = "Plant", credit = "Taro Small by The_Structure_World", licence = "CC-BY-4.0", foliage = "all" },
	Fern01 = { id = "100641420513900", kind = "Plant", credit = "3D Fern - 01 by Grand Dog Studio", licence = "CC-BY-4.0", foliage = "all" },
	FernBeech = { id = "105673625704939", kind = "Plant", credit = "Realistic Beech Fern Plant | Games | Film by 3D Environment Artist Shop", licence = "CC-BY-4.0", foliage = "all" },
	MonsteraBush = { id = "85104027116573", kind = "Plant", credit = "Monstera plant stylized bush low poly game ready by Valykor", licence = "CC-BY-4.0", foliage = "all", split = "none" },
	PlantLow = { id = "133782423490540", kind = "Plant", credit = "Plant Lowpoly by Pixel_Monster", licence = "CC-BY-4.0", foliage = "all" },
	TropicalPlant2 = { id = "121420517863974", kind = "Plant", credit = "Tropical plant 2 by adam127", licence = "CC-BY-4.0", foliage = "all" },
	BushReal = { id = "109528864569525", kind = "Plant", credit = "Real Bush by Salman Ramezani", licence = "CC-BY-4.0", foliage = "all" },
	ShrubLow = { id = "124416627012874", kind = "Plant", credit = "Low Poly Shrub by Chanti", licence = "CC-BY-4.0", foliage = "all" },
	PalmTropical = { id = "127526868701406", kind = "Tree", credit = "Tropical Palm Tree by assetfactory", licence = "Sketchfab Standard", foliage = { "leaves" } },
	PalmReal = { id = "123295937207473", kind = "Tree", credit = "Realistic Palm Tree Free by Next Spring", licence = "CC-BY-4.0", foliage = { "Leaf" } },
	TreeLow = { id = "125365354299301", kind = "Tree", credit = "Tree low poly lowpoly by 00amza", licence = "CC-BY-4.0", foliage = "all", split = "parts" },
	BambooTree = { id = "104240679817031", kind = "Tree", credit = "bamboo tree by tojamerlin", licence = "CC-BY-4.0", foliage = { "Leaf" } },
	BambooSet = { id = "128509740865780", kind = "Tree", credit = "Free Bamboo Set by JonhGillessen", licence = "CC-BY-4.0", foliage = { "tex:110517100515444" } },
	BambooPack = { id = "120825643370452", kind = "Tree", credit = "Bamboo Asset Pack by InverseNormal", licence = "CC-BY-4.0", foliage = { "tex:74461155407292" } },
}

local function texOf(p: MeshPart): string
	local sa = p:FindFirstChildWhichIsA("SurfaceAppearance")
	if sa and sa.ColorMap ~= "" then
		return sa.ColorMap
	end
	return p.TextureID
end

local function isFoliage(rule, p: MeshPart): boolean
	if rule == "all" then
		return true
	end
	if type(rule) ~= "table" then
		return false
	end
	local tex = texOf(p)
	for _, r in rule do
		local id = r:match("^tex:(%d+)$")
		if id then
			if tex:find(id, 1, true) then
				return true
			end
		elseif p.Name:find(r) then
			return true
		end
	end
	return false
end

-- Leaf cards need real transparency. The part gets a fresh SurfaceAppearance with the same maps and
-- AlphaMode = Transparency. (Switching AlphaMode on the importer's own SurfaceAppearance rendered the
-- whole plant white in Studio; a new instance renders correctly.)
local function fixFoliage(p: MeshPart): string
	local old = p:FindFirstChildWhichIsA("SurfaceAppearance")
	if old and old.AlphaMode == Enum.AlphaMode.Transparency then
		return "ok"
	end
	local color = if old then old.ColorMap else p.TextureID
	if color == "" then
		return "none"
	end
	local sa = Instance.new("SurfaceAppearance")
	sa.ColorMap = color
	if old then
		sa.NormalMap, sa.RoughnessMap, sa.MetalnessMap = old.NormalMap, old.RoughnessMap, old.MetalnessMap
		old:Destroy()
	end
	sa.AlphaMode = Enum.AlphaMode.Transparency
	sa.Parent = p
	return "fixed"
end

local function box(parts)
	local lo = Vector3.new(math.huge, math.huge, math.huge)
	local hi = -lo
	for _, p in parts do
		local h = p.Size / 2
		for _, sx in { -1, 1 } do
			for _, sy in { -1, 1 } do
				for _, sz in { -1, 1 } do
					local w = p.CFrame:PointToWorldSpace(Vector3.new(sx * h.X, sy * h.Y, sz * h.Z))
					lo = lo:Min(w)
					hi = hi:Max(w)
				end
			end
		end
	end
	return lo, hi
end

-- Union-find over parts whose XZ footprints overlap.
local function clusters(parts, mode)
	if mode == "none" then
		return { parts }
	elseif mode == "parts" then
		local each = {}
		for _, p in parts do
			table.insert(each, { p })
		end
		return each
	end
	local n = #parts
	local parent, lo, hi = {}, {}, {}
	for i, p in parts do
		parent[i] = i
		lo[i], hi[i] = box({ p })
	end
	local function find(i)
		while parent[i] ~= i do
			parent[i] = parent[parent[i]]
			i = parent[i]
		end
		return i
	end
	for i = 1, n do
		for j = i + 1, n do
			-- overlap must be more than half a stud on both axes, so plants that only touch stay apart
			local ox = math.min(hi[i].X, hi[j].X) - math.max(lo[i].X, lo[j].X)
			local oz = math.min(hi[i].Z, hi[j].Z) - math.max(lo[i].Z, lo[j].Z)
			if ox > 0.5 and oz > 0.5 then
				parent[find(i)] = find(j)
			end
		end
	end
	local groups = {}
	for i = 1, n do
		local r = find(i)
		groups[r] = groups[r] or {}
		table.insert(groups[r], parts[i])
	end
	local list = {}
	for _, g in groups do
		table.insert(list, g)
	end
	table.sort(list, function(a, b)
		local la, ha = box(a)
		local lb, hb = box(b)
		local ca, cb = (la + ha) / 2, (lb + hb) / 2
		if math.abs(ca.X - cb.X) > 0.5 then
			return ca.X < cb.X
		end
		return ca.Z < cb.Z
	end)
	return list
end

function Lib.Build(imported: Folder)
	local SS = game:GetService("ServerStorage")
	local lib = SS:FindFirstChild("WRP_ThirdPartyLibrary") or Instance.new("Folder")
	lib.Name = "WRP_ThirdPartyLibrary"
	lib:SetAttribute("Status", "PROPOSED: nature pack 01 third-party assets, not accepted")
	for _, c in lib:GetChildren() do
		c:Destroy()
	end
	local report = {}
	for name, spec in Lib.Spec do
		local src = imported:FindFirstChild("WRP_TP_" .. name)
		if not src then
			table.insert(report, name .. ": not inserted")
			continue
		end
		local copy = src:Clone()
		local link = copy:FindFirstChildOfClass("PackageLink")
		if link then
			link:Destroy()
		end
		local parts, fixed = {}, 0
		for _, d in copy:GetDescendants() do
			if d:IsA("MeshPart") then
				local leaf = isFoliage(spec.foliage, d)
				if leaf and fixFoliage(d) == "fixed" then
					fixed += 1
				end
				d.Anchored, d.CanTouch, d.CanQuery = true, false, true
				d.CanCollide = not leaf
				d.CollisionFidelity = if spec.kind == "Rock" or spec.kind == "Wood"
					then Enum.CollisionFidelity.Hull
					else Enum.CollisionFidelity.Box
				d.CastShadow = true
				table.insert(parts, d)
			end
		end
		local folder = Instance.new("Folder")
		folder.Name = name
		folder:SetAttribute("SourceAssetId", spec.id)
		folder:SetAttribute("Credit", spec.credit)
		folder:SetAttribute("Licence", spec.licence)
		local groups = clusters(parts, spec.split)
		for i, g in groups do
			local m = Instance.new("Model")
			m.Name = if #groups == 1 then "WRP_TP_" .. name else string.format("WRP_TP_%s_%02d", name, i)
			local lo, hi = box(g)
			for _, p in g do
				p.Parent = m
			end
			m.WorldPivot = CFrame.new((lo.X + hi.X) / 2, lo.Y, (lo.Z + hi.Z) / 2)
			m:PivotTo(CFrame.new())
			m:SetAttribute("Source", name)
			m:SetAttribute("SourceAssetId", spec.id)
			m:SetAttribute("Credit", spec.credit)
			m:SetAttribute("Licence", spec.licence)
			m:SetAttribute("NaturalKind", spec.kind)
			m:SetAttribute("NativeHeight", math.floor((hi.Y - lo.Y) * 10) / 10)
			m:SetAttribute("Status", "PROPOSED")
			m.Parent = folder
		end
		copy:Destroy()
		folder.Parent = lib
		table.insert(report, string.format("%s: %d parts, %d variants, %d leaf fixes", name, #parts, #groups, fixed))
	end
	lib.Parent = SS
	table.sort(report)
	return report
end

return Lib
