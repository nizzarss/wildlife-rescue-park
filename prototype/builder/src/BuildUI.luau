-- WRP Builder prototype 0.1 — interface (child module of StarterPlayerScripts.WRP_BuildClient)
-- A "Bangun" button in walk mode; in build mode a tool bar (Taruh, Pindah, Hapus, Tebang), a
-- catalog strip with 3D thumbnails, a hint line and short messages. All text in Indonesian.
-- Status: PROPOSED (2026-12-14).

local UIS = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")

local UI = {}
UI.__index = UI

local FONT = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Medium)
local FONT_BOLD = Font.new("rbxasset://fonts/families/BuilderSans.json", Enum.FontWeight.Bold)

local function make(class: string, props, parent: Instance?)
	local o = Instance.new(class)
	for k, v in props do
		o[k] = v
	end
	o.Parent = parent
	return o
end

local function corner(o, r)
	make("UICorner", { CornerRadius = UDim.new(0, r) }, o)
end

local function stroke(o, color, t)
	make("UIStroke", { Color = color, Thickness = t or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
end

local function label(parent, text, size, color, bold)
	return make("TextLabel", {
		BackgroundTransparency = 1, Text = text, TextSize = size, TextColor3 = color,
		FontFace = if bold then FONT_BOLD else FONT, AutomaticSize = Enum.AutomaticSize.XY,
		Size = UDim2.fromOffset(0, 0),
	}, parent)
end

function UI.new(config, playerGui: PlayerGui)
	local self = setmetatable({}, UI)
	local P = config.UI
	self.P = P
	self.cfg = config
	self.callbacks = {}
	local gui = make("ScreenGui", { Name = "WRP_BuildUI", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, playerGui)
	self.gui = gui
	self.scale = make("UIScale", { Scale = 1 }, gui)
	local function rescale()
		local v = workspace.CurrentCamera.ViewportSize
		self.scale.Scale = math.clamp(math.min(v.X / 1280, v.Y / 760), 0.62, 1.15)
	end
	rescale()
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale)

	-- walk mode: the build button
	local open = make("TextButton", {
		Name = "OpenBuild", AnchorPoint = Vector2.new(1, 1), Position = UDim2.new(1, -20, 1, -110),
		Size = UDim2.fromOffset(150, 48), BackgroundColor3 = P.panel, Text = "", AutoButtonColor = true,
	}, gui)
	corner(open, 12)
	stroke(open, P.accent, 2)
	local ot = label(open, "Bangun", 22, P.text, true)
	ot.AnchorPoint, ot.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.42, 0.5)
	self.keyHintOpen = label(open, "B", 16, P.accent, true)
	self.keyHintOpen.AnchorPoint, self.keyHintOpen.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.85, 0.5)
	open.Activated:Connect(function()
		self:fire("toggle")
	end)
	self.open = open

	-- build mode root
	local root = make("Frame", { Name = "Build", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false }, gui)
	self.root = root

	-- header
	local head = make("Frame", {
		Position = UDim2.fromOffset(16, 16), Size = UDim2.fromOffset(0, 0), AutomaticSize = Enum.AutomaticSize.XY,
		BackgroundColor3 = P.panel, BackgroundTransparency = 0.12,
	}, root)
	corner(head, 10)
	make("UIPadding", { PaddingTop = UDim.new(0, 10), PaddingBottom = UDim.new(0, 10), PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, head)
	make("UIListLayout", { Padding = UDim.new(0, 2), SortOrder = Enum.SortOrder.LayoutOrder }, head)
	local t1 = label(head, "MODE BANGUN", 14, P.accent, true)
	t1.LayoutOrder = 1
	self.zoneLabel = label(head, "Zona Awal", 22, P.text, true)
	self.zoneLabel.LayoutOrder = 2
	self.hint = label(head, "", 15, P.dim, false)
	self.hint.LayoutOrder = 3

	-- tool bar
	local bar = make("Frame", {
		Name = "ToolBar", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -14),
		Size = UDim2.fromOffset(0, 58), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = P.panel, BackgroundTransparency = 0.08,
	}, root)
	corner(bar, 14)
	make("UIPadding", { PaddingLeft = UDim.new(0, 8), PaddingRight = UDim.new(0, 8) }, bar)
	make("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), VerticalAlignment = Enum.VerticalAlignment.Center,
		SortOrder = Enum.SortOrder.LayoutOrder,
	}, bar)
	self.modeButtons = {}
	local modes = {
		{ id = "place", text = "Taruh", key = "1" }, { id = "move", text = "Pindah", key = "2" },
		{ id = "delete", text = "Hapus", key = "3" }, { id = "fell", text = "Tebang", key = "4" },
	}
	for i, m in modes do
		local b = make("TextButton", {
			Name = m.id, LayoutOrder = i, Size = UDim2.fromOffset(104, 44), BackgroundColor3 = P.panel2, Text = "", AutoButtonColor = true,
		}, bar)
		corner(b, 10)
		local s = make("UIStroke", { Color = P.line, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, b)
		local l = label(b, m.text, 19, P.text, true)
		l.AnchorPoint, l.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.44, 0.5)
		local k = label(b, m.key, 13, P.dim, true)
		k.AnchorPoint, k.Position = Vector2.new(1, 0), UDim2.new(1, -7, 0, 4)
		b.Activated:Connect(function()
			self:fire("mode", m.id)
		end)
		self.modeButtons[m.id] = { button = b, stroke = s }
	end
	local sep = make("Frame", { LayoutOrder = 10, Size = UDim2.fromOffset(1, 32), BackgroundColor3 = P.line, BorderSizePixel = 0 }, bar)
	sep.Name = "Sep"
	local rnd = make("TextButton", { Name = "Random", LayoutOrder = 11, Size = UDim2.fromOffset(120, 44), BackgroundColor3 = P.panel2, Text = "", AutoButtonColor = true }, bar)
	corner(rnd, 10)
	self.randomLabel = label(rnd, "Putar acak: ya", 16, P.text, false)
	self.randomLabel.AnchorPoint, self.randomLabel.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
	rnd.Activated:Connect(function()
		self:fire("random")
	end)
	local done = make("TextButton", { Name = "Done", LayoutOrder = 12, Size = UDim2.fromOffset(104, 44), BackgroundColor3 = P.accent, Text = "", AutoButtonColor = true }, bar)
	corner(done, 10)
	local dl = label(done, "Selesai", 19, P.panel, true)
	dl.AnchorPoint, dl.Position = Vector2.new(0.5, 0.5), UDim2.fromScale(0.5, 0.5)
	done.Activated:Connect(function()
		self:fire("toggle")
	end)

	-- catalog panel (place mode)
	local cat = make("Frame", {
		Name = "Catalog", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -84),
		Size = UDim2.fromOffset(980, 196), BackgroundColor3 = P.panel, BackgroundTransparency = 0.08,
	}, root)
	corner(cat, 14)
	self.catalog = cat
	local tabs = make("Frame", { Name = "Tabs", Position = UDim2.fromOffset(12, 10), Size = UDim2.new(1, -24, 0, 32), BackgroundTransparency = 1 }, cat)
	make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 6), SortOrder = Enum.SortOrder.LayoutOrder }, tabs)
	self.tabs = {}
	for i, c in config.Categories do
		local b = make("TextButton", { Name = c.id, LayoutOrder = i, Size = UDim2.fromOffset(0, 32), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = P.panel2, Text = "", AutoButtonColor = true }, tabs)
		corner(b, 8)
		make("UIPadding", { PaddingLeft = UDim.new(0, 14), PaddingRight = UDim.new(0, 14) }, b)
		local l = label(b, c.label, 16, P.dim, true)
		l.AnchorPoint, l.Position = Vector2.new(0, 0.5), UDim2.fromScale(0, 0.5)
		b.Activated:Connect(function()
			self:fire("category", c.id)
		end)
		self.tabs[c.id] = { button = b, label = l }
	end
	self.strip = make("ScrollingFrame", {
		Name = "Items", Position = UDim2.fromOffset(12, 48), Size = UDim2.new(1, -24, 0, 122), BackgroundTransparency = 1,
		ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X,
		ScrollBarThickness = 5, ScrollBarImageColor3 = P.line, BorderSizePixel = 0,
	}, cat)
	make("UIListLayout", { FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder }, self.strip)
	self.credit = label(cat, "", 13, P.dim, false)
	self.credit.Position = UDim2.new(0, 14, 1, -20)

	-- message
	self.toast = make("TextLabel", {
		Name = "Toast", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 22), Size = UDim2.fromOffset(0, 40),
		AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = P.panel, BackgroundTransparency = 0.05, TextColor3 = P.text,
		FontFace = FONT_BOLD, TextSize = 18, Text = "", Visible = false,
	}, gui)
	corner(self.toast, 10)
	make("UIPadding", { PaddingLeft = UDim.new(0, 18), PaddingRight = UDim.new(0, 18) }, self.toast)
	self.toastStroke = make("UIStroke", { Color = P.bad, Thickness = 2, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, self.toast)

	-- small tag next to the pointer: why the spot is not allowed, or what a click will do
	self.tag = make("TextLabel", {
		Name = "CursorTag", Size = UDim2.fromOffset(0, 28), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = P.panel,
		BackgroundTransparency = 0.1, TextColor3 = P.text, FontFace = FONT, TextSize = 15, Text = "", Visible = false, ZIndex = 5,
	}, gui)
	corner(self.tag, 6)
	make("UIPadding", { PaddingLeft = UDim.new(0, 10), PaddingRight = UDim.new(0, 10) }, self.tag)
	self.tagStroke = make("UIStroke", { Color = P.bad, Thickness = 1.5, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, self.tag)

	self:SetKeyHints(UIS.PreferredInput)
	UIS:GetPropertyChangedSignal("PreferredInput"):Connect(function()
		self:SetKeyHints(UIS.PreferredInput)
	end)
	return self
end

function UI:On(name: string, fn)
	self.callbacks[name] = fn
end

function UI:fire(name: string, ...)
	local fn = self.callbacks[name]
	if fn then
		fn(...)
	end
end

function UI:SetKeyHints(pref)
	self.touch = pref == Enum.PreferredInput.Touch
	self.keyHintOpen.Visible = not self.touch
end

function UI:SetBuildMode(on: boolean)
	self.root.Visible = on
	self.open.Visible = not on
end

function UI:SetMode(mode: string)
	local P = self.P
	for id, m in self.modeButtons do
		local sel = id == mode
		m.button.BackgroundColor3 = if sel then P.line else P.panel2
		m.stroke.Color = if sel then P.accent else P.line
		m.stroke.Thickness = if sel then 2 else 1
	end
	self.catalog.Visible = mode == "place"
	local hints = {
		place = if self.touch then "Ketuk tanah untuk menaruh · dua jari: geser, putar, zoom" else "Klik: taruh · R: putar · WASD/klik kanan: kamera · roda: zoom",
		move = if self.touch then "Ketuk objek, lalu ketuk tempat baru" else "Klik objek, lalu klik tempat baru · R: putar",
		delete = if self.touch then "Ketuk objek buatanmu untuk menghapus" else "Klik objek buatanmu untuk menghapus",
		fell = if self.touch then "Ketuk pohon atau tumbuhan alami untuk menebang" else "Klik pohon atau tumbuhan alami untuk menebang",
	}
	self.hint.Text = hints[mode] or ""
end

function UI:SetRandom(on: boolean)
	self.randomLabel.Text = if on then "Putar acak: ya" else "Putar acak: tidak"
end

function UI:SetZone(text: string)
	self.zoneLabel.Text = text
end

local function thumbnail(parent: Instance, model: Model)
	local vp = make("ViewportFrame", {
		Size = UDim2.new(1, -8, 1, -30), Position = UDim2.fromOffset(4, 4), BackgroundColor3 = Color3.fromRGB(58, 72, 52),
		Ambient = Color3.fromRGB(150, 150, 140), LightColor = Color3.fromRGB(255, 244, 226), LightDirection = Vector3.new(-0.6, -1, -0.4),
	}, parent)
	corner(vp, 8)
	local m = model:Clone()
	local cf, size = m:GetBoundingBox()
	m.Parent = vp
	local cam = make("Camera", { FieldOfView = 30 }, vp)
	vp.CurrentCamera = cam
	local r = math.max(size.X, size.Y, size.Z)
	local dir = (CFrame.Angles(0, math.rad(35), 0) * CFrame.Angles(math.rad(-18), 0, 0)).LookVector
	cam.CFrame = CFrame.lookAt(cf.Position - dir * r * 2.1, cf.Position)
	return vp
end

-- items: array of template models (sorted); selected: item id
function UI:ShowItems(category: string, items, selected: string?)
	local P = self.P
	for id, t in self.tabs do
		t.button.BackgroundColor3 = if id == category then P.line else P.panel2
		t.label.TextColor3 = if id == category then P.text else P.dim
	end
	for _, c in self.strip:GetChildren() do
		if c:IsA("GuiButton") then
			c:Destroy()
		end
	end
	self.cards = {}
	for i, t in items do
		local id = t:GetAttribute("ItemId")
		local card = make("TextButton", { Name = id, LayoutOrder = i, Size = UDim2.fromOffset(108, 116), BackgroundColor3 = P.panel2, Text = "", AutoButtonColor = true }, self.strip)
		corner(card, 10)
		local s = make("UIStroke", { Color = P.line, Thickness = 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, card)
		thumbnail(card, t)
		local name = make("TextLabel", {
			BackgroundTransparency = 1, Position = UDim2.new(0, 6, 1, -26), Size = UDim2.new(1, -12, 0, 22), Text = t:GetAttribute("DisplayName") or id,
			TextColor3 = P.text, FontFace = FONT, TextSize = 14, TextTruncate = Enum.TextTruncate.AtEnd, TextXAlignment = Enum.TextXAlignment.Left,
		}, card)
		name.Name = "Name"
		card.Activated:Connect(function()
			self:fire("item", id)
		end)
		self.cards[id] = { card = card, stroke = s, template = t }
	end
	self:SetSelected(selected)
end

function UI:SetSelected(id: string?)
	local P = self.P
	for cid, c in self.cards or {} do
		local sel = cid == id
		c.stroke.Color = if sel then P.accent else P.line
		c.stroke.Thickness = if sel then 2 else 1
	end
	local c = id and self.cards and self.cards[id]
	local credit = c and c.template:GetAttribute("Credit")
	self.credit.Text = if credit then ("Model: %s (%s)"):format(credit, c.template:GetAttribute("Licence") or "CC-BY-4.0")
		elseif c then "Model: dibuat untuk WRP di Blender" else ""
end

-- screenPos: viewport position (UserInputService:GetMouseLocation); nil text hides the tag
function UI:SetTag(text: string?, screenPos: Vector2?, kind: string?)
	if not text or not screenPos then
		self.tag.Visible = false
		return
	end
	local P = self.P
	local inset = game:GetService("GuiService"):GetGuiInset()
	local s = self.scale.Scale
	self.tag.Text = text
	self.tagStroke.Color = if kind == "ok" then P.ok elseif kind == "warn" then P.warn else P.bad
	self.tag.Position = UDim2.fromOffset((screenPos.X + 18) / s, (screenPos.Y - inset.Y + 14) / s)
	self.tag.Visible = true
end

function UI:SetCount(n: number, max: number)
	self.zoneLabel.Text = ("Zona Awal · %d/%d objek"):format(n, max)
end

function UI:Toast(text: string, kind: string?)
	local P = self.P
	self.toast.Text = text
	self.toastStroke.Color = if kind == "ok" then P.ok elseif kind == "warn" then P.warn else P.bad
	self.toast.Visible = true
	self.toastId = (self.toastId or 0) + 1
	local my = self.toastId
	task.delay(2.2, function()
		if self.toastId == my then
			self.toast.Visible = false
		end
	end)
end

return UI
