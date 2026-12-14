-- WRP Builder prototype 0.2 — interface (child module of StarterPlayerScripts.WRP_BuildClient)
-- No tool modes. On screen in build mode:
--   * header (top left): zone and object count
--   * bottom column: key hints, the placing bar (rotate, other shape, place, cancel) and the catalog
--     (one card per kind of object, with the number of shapes)
--   * a small menu that floats above a selected object (move, rotate, delete or fell, close)
--   * a tag next to the pointer and short messages at the top
-- All text in Indonesian. Status: PROPOSED (2026-12-14).

local UIS = game:GetService("UserInputService")
local GuiService = game:GetService("GuiService")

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

local function corner(o: Instance, r: number)
	make("UICorner", { CornerRadius = UDim.new(0, r) }, o)
end

local function stroke(o: Instance, color: Color3, t: number?)
	return make("UIStroke", { Color = color, Thickness = t or 1, ApplyStrokeMode = Enum.ApplyStrokeMode.Border }, o)
end

local function pad(o: Instance, x: number, y: number)
	make("UIPadding", { PaddingLeft = UDim.new(0, x), PaddingRight = UDim.new(0, x), PaddingTop = UDim.new(0, y), PaddingBottom = UDim.new(0, y) }, o)
end

local function row(o: Instance, gap: number, valign: Enum.VerticalAlignment?)
	make("UIListLayout", {
		FillDirection = Enum.FillDirection.Horizontal, Padding = UDim.new(0, gap), SortOrder = Enum.SortOrder.LayoutOrder,
		VerticalAlignment = valign or Enum.VerticalAlignment.Center,
	}, o)
end

local function text(parent: Instance, t: string, size: number, color: Color3, bold: boolean?)
	return make("TextLabel", {
		BackgroundTransparency = 1, Text = t, TextSize = size, TextColor3 = color, FontFace = if bold then FONT_BOLD else FONT,
		AutomaticSize = Enum.AutomaticSize.XY, Size = UDim2.fromOffset(0, 0),
	}, parent)
end

-- Curved arrow for rotate buttons, drawn from a ring with a gap and a small arrowhead (the
-- Roblox fonts have no ↺ ↻ glyphs). dir 1 = clockwise, -1 = counter-clockwise.
local function rotIcon(parent: Instance, dir: number, color: Color3)
	local f = make("Frame", { Name = "Icon", LayoutOrder = 1, Size = UDim2.fromOffset(22, 22), BackgroundTransparency = 1 }, parent)
	local ring = make("Frame", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromScale(0.5, 0.5), Size = UDim2.fromOffset(15, 15), BackgroundTransparency = 1,
	}, f)
	corner(ring, 8)
	local s = stroke(ring, color, 2.4)
	make("UIGradient", {
		Rotation = if dir > 0 then -45 else -135,
		Transparency = NumberSequence.new({
			NumberSequenceKeypoint.new(0, 0), NumberSequenceKeypoint.new(0.72, 0), NumberSequenceKeypoint.new(0.78, 1), NumberSequenceKeypoint.new(1, 1),
		}),
	}, s)
	make("TextLabel", {
		AnchorPoint = Vector2.new(0.5, 0.5), Position = UDim2.fromOffset(if dir > 0 then 13.5 else 8.5, 3.6), Size = UDim2.fromOffset(10, 10),
		BackgroundTransparency = 1, Text = "▲", TextColor3 = color, TextSize = 10, FontFace = FONT_BOLD, Rotation = if dir > 0 then 90 else -90,
	}, f)
	return f
end

-- A pill button. `glyph` (text) or `icon` (rotate direction) is drawn in front of the label.
local function pill(parent: Instance, label: string, P, opts)
	opts = opts or {}
	local b = make("TextButton", {
		Name = opts.name or label, LayoutOrder = opts.order or 0, Size = UDim2.fromOffset(0, opts.h or 42), AutomaticSize = Enum.AutomaticSize.X,
		BackgroundColor3 = opts.bg or P.panel2, Text = "", AutoButtonColor = true,
	}, parent)
	corner(b, opts.radius or 10)
	local s = stroke(b, opts.line or P.line, 1)
	pad(b, opts.padX or 14, 0)
	row(b, 6)
	if opts.icon then
		rotIcon(b, opts.icon, opts.fg or P.text)
	elseif opts.glyph then
		local g = text(b, opts.glyph, opts.glyphSize or 22, opts.fg or P.text, true)
		g.LayoutOrder = 1
	end
	local l = text(b, label, opts.size or 17, opts.fg or P.text, true)
	l.LayoutOrder = 2
	l.Name = "Label"
	l.Visible = label ~= ""
	return b, s, l
end

function UI.new(config, playerGui: PlayerGui)
	local self = setmetatable({}, UI)
	local P = config.UI
	self.P = P
	self.cfg = config
	self.callbacks = {}
	self.cards = {}

	local gui = make("ScreenGui", { Name = "WRP_BuildUI", ResetOnSpawn = false, ZIndexBehavior = Enum.ZIndexBehavior.Sibling }, playerGui)
	self.gui = gui
	self.scale = make("UIScale", { Scale = 1 }, gui)
	local function rescale()
		local v = workspace.CurrentCamera.ViewportSize
		self.scale.Scale = math.clamp(math.min(v.X / 1280, v.Y / 760), 0.62, 1.15)
	end
	rescale()
	workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(rescale)

	-- Walk mode: the build button ------------------------------------------------------------
	local open = pill(gui, "Bangun", P, { name = "OpenBuild", h = 48, bg = P.panel, line = P.accent, size = 20 })
	open.AnchorPoint, open.Position = Vector2.new(1, 1), UDim2.new(1, -20, 1, -110)
	self.openKey = text(open, "B", 14, P.accent, true)
	self.openKey.LayoutOrder = 3
	open.Activated:Connect(function()
		self:fire("toggle")
	end)
	self.open = open

	-- Build mode root ------------------------------------------------------------------------
	local root = make("Frame", { Name = "Build", BackgroundTransparency = 1, Size = UDim2.fromScale(1, 1), Visible = false }, gui)
	self.root = root

	local head = make("Frame", {
		Name = "Header", Position = UDim2.fromOffset(16, 16), AutomaticSize = Enum.AutomaticSize.XY, BackgroundColor3 = P.panel,
		BackgroundTransparency = 0.12,
	}, root)
	corner(head, 10)
	pad(head, 14, 9)
	make("UIListLayout", { Padding = UDim.new(0, 1), SortOrder = Enum.SortOrder.LayoutOrder }, head)
	text(head, "MODE BANGUN", 13, P.accent, true).LayoutOrder = 1
	self.zoneLabel = text(head, "Zona Awal", 20, P.text, true)
	self.zoneLabel.LayoutOrder = 2

	-- Bottom column: hints, placing bar, catalog ---------------------------------------------
	local col = make("Frame", {
		Name = "Bottom", AnchorPoint = Vector2.new(0.5, 1), Position = UDim2.new(0.5, 0, 1, -12), Size = UDim2.fromOffset(0, 0),
		AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1,
	}, root)
	make("UIListLayout", {
		Padding = UDim.new(0, 8), SortOrder = Enum.SortOrder.LayoutOrder, HorizontalAlignment = Enum.HorizontalAlignment.Center,
		VerticalAlignment = Enum.VerticalAlignment.Bottom,
	}, col)

	self.hints = make("Frame", { Name = "Hints", LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1 }, col)
	row(self.hints, 14)

	-- placing bar
	local bar = make("Frame", {
		Name = "PlaceBar", LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.XY, BackgroundColor3 = P.panel, BackgroundTransparency = 0.06,
		Visible = false,
	}, col)
	corner(bar, 14)
	pad(bar, 8, 7)
	row(bar, 6)
	self.placeBar = bar
	self.placeTitle = text(bar, "", 16, P.text, true)
	self.placeTitle.LayoutOrder = 0
	make("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 8) }, self.placeTitle)
	local function holdButton(b: GuiButton, down: string, up: string, arg)
		b.InputBegan:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				self:fire(down, arg)
			end
		end)
		b.InputEnded:Connect(function(i)
			if i.UserInputType == Enum.UserInputType.MouseButton1 or i.UserInputType == Enum.UserInputType.Touch then
				self:fire(up, arg)
			end
		end)
	end
	local rl = pill(bar, "", P, { name = "RotLeft", order = 1, icon = -1, padX = 12 })
	holdButton(rl, "rotDown", "rotUp", -1)
	local rr = pill(bar, "", P, { name = "RotRight", order = 2, icon = 1, padX = 12 })
	holdButton(rr, "rotDown", "rotUp", 1)
	self.variantBtn = pill(bar, "Bentuk lain", P, { name = "Variant", order = 3, glyph = "⇄", glyphSize = 18 })
	self.variantBtn.Activated:Connect(function()
		self:fire("variant")
	end)
	self.confirmBtn = pill(bar, "Pasang", P, { name = "Confirm", order = 4, glyph = "✓", bg = P.ok, fg = P.panel, line = P.ok })
	self.confirmBtn.Activated:Connect(function()
		self:fire("confirm")
	end)
	local cancel = pill(bar, "Batal", P, { name = "Cancel", order = 5, glyph = "×", glyphSize = 22 })
	cancel.Activated:Connect(function()
		self:fire("cancel")
	end)

	-- catalog
	local cat = make("Frame", {
		Name = "Catalog", LayoutOrder = 3, Size = UDim2.fromOffset(1010, 182), BackgroundColor3 = P.panel, BackgroundTransparency = 0.06,
	}, col)
	corner(cat, 16)
	self.catalog = cat
	local tabs = make("Frame", { Name = "Tabs", Position = UDim2.fromOffset(12, 10), Size = UDim2.new(1, -24, 0, 34), BackgroundTransparency = 1 }, cat)
	row(tabs, 6)
	self.tabs = {}
	for i, c in config.Categories do
		local b, _, l = pill(tabs, c.label, P, { name = c.id, order = i, h = 34, size = 15, padX = 14, radius = 17 })
		b.Activated:Connect(function()
			self:fire("category", c.id)
		end)
		self.tabs[c.id] = { button = b, label = l }
	end
	local done = pill(cat, "Selesai", P, { name = "Done", h = 34, size = 15, bg = P.accent, fg = P.panel, line = P.accent, radius = 17 })
	done.AnchorPoint, done.Position = Vector2.new(1, 0), UDim2.new(1, -12, 0, 10)
	done.Activated:Connect(function()
		self:fire("toggle")
	end)
	self.strip = make("ScrollingFrame", {
		Name = "Items", Position = UDim2.fromOffset(12, 52), Size = UDim2.new(1, -24, 0, 106), BackgroundTransparency = 1,
		ScrollingDirection = Enum.ScrollingDirection.X, CanvasSize = UDim2.new(), AutomaticCanvasSize = Enum.AutomaticSize.X,
		ScrollBarThickness = 4, ScrollBarImageColor3 = P.line, BorderSizePixel = 0,
	}, cat)
	row(self.strip, 8, Enum.VerticalAlignment.Top)
	self.credit = text(cat, "", 12, P.dim, false)
	self.credit.Position = UDim2.new(0, 14, 1, -19)

	-- Floating menu for a selected object ----------------------------------------------------
	local sel = make("Frame", {
		Name = "Selection", AnchorPoint = Vector2.new(0.5, 1), AutomaticSize = Enum.AutomaticSize.XY, BackgroundColor3 = P.panel,
		BackgroundTransparency = 0.04, Visible = false,
	}, root)
	corner(sel, 12)
	pad(sel, 7, 6)
	row(sel, 5)
	self.sel = sel
	self.selName = text(sel, "", 15, P.text, true)
	make("UIPadding", { PaddingLeft = UDim.new(0, 6), PaddingRight = UDim.new(0, 6) }, self.selName)
	local function selButton(name, label, glyph, order, ev, arg, opts)
		opts = opts or {}
		local b = pill(sel, label, P, {
			name = name, order = order, h = 36, size = 15, glyph = glyph, glyphSize = 22, icon = opts.icon, padX = if label == "" then 10 else 12,
			bg = opts.bg, fg = opts.fg, line = opts.line,
		})
		b.Activated:Connect(function()
			self:fire(ev, arg)
		end)
		return b
	end
	selButton("Move", "Pindah", nil, 1, "selMove")
	selButton("RotL", "", nil, 2, "selRotate", -1, { icon = -1 })
	selButton("RotR", "", nil, 3, "selRotate", 1, { icon = 1 })
	self.selRemove = selButton("Remove", "Hapus", nil, 4, "selRemove", nil, { bg = P.bad, fg = P.text, line = P.bad })
	selButton("Close", "", "×", 5, "selClose")

	-- Pointer tag and messages ---------------------------------------------------------------
	self.tag = make("TextLabel", {
		Name = "CursorTag", Size = UDim2.fromOffset(0, 26), AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = P.panel,
		BackgroundTransparency = 0.1, TextColor3 = P.text, FontFace = FONT, TextSize = 14, Text = "", Visible = false, ZIndex = 5,
	}, gui)
	corner(self.tag, 6)
	pad(self.tag, 9, 0)
	self.tagStroke = stroke(self.tag, P.bad, 1.5)

	self.toast = make("TextLabel", {
		Name = "Toast", AnchorPoint = Vector2.new(0.5, 0), Position = UDim2.new(0.5, 0, 0, 22), Size = UDim2.fromOffset(0, 38),
		AutomaticSize = Enum.AutomaticSize.X, BackgroundColor3 = P.panel, BackgroundTransparency = 0.05, TextColor3 = P.text,
		FontFace = FONT_BOLD, TextSize = 17, Text = "", Visible = false, ZIndex = 6,
	}, gui)
	corner(self.toast, 10)
	pad(self.toast, 16, 0)
	self.toastStroke = stroke(self.toast, P.bad, 2)

	self.touch = UIS.PreferredInput == Enum.PreferredInput.Touch
	UIS:GetPropertyChangedSignal("PreferredInput"):Connect(function()
		self.touch = UIS.PreferredInput == Enum.PreferredInput.Touch
		self.openKey.Visible = not self.touch
		self:fire("inputChanged")
	end)
	self.openKey.Visible = not self.touch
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

function UI:SetBuildMode(on: boolean)
	self.root.Visible = on
	self.open.Visible = not on
	if not on then
		self:SetTag(nil)
	end
end

function UI:SetCount(n: number, max: number)
	self.zoneLabel.Text = ("Zona Awal · %d/%d objek"):format(n, max)
end

-- hints: { { key, text }, ... }
function UI:SetHints(list)
	local P = self.P
	for _, c in self.hints:GetChildren() do
		if c:IsA("Frame") then
			c:Destroy()
		end
	end
	for i, h in list do
		local f = make("Frame", { Name = "Hint", LayoutOrder = i, AutomaticSize = Enum.AutomaticSize.XY, BackgroundTransparency = 1 }, self.hints)
		row(f, 5)
		local key = make("TextLabel", {
			LayoutOrder = 1, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 22), BackgroundColor3 = P.panel,
			BackgroundTransparency = 0.1, Text = h[1], TextColor3 = P.accent, FontFace = FONT_BOLD, TextSize = 13,
		}, f)
		corner(key, 5)
		pad(key, 7, 0)
		stroke(key, P.line, 1)
		local t = make("TextLabel", {
			LayoutOrder = 2, AutomaticSize = Enum.AutomaticSize.X, Size = UDim2.fromOffset(0, 22), BackgroundTransparency = 1, Text = h[2],
			TextColor3 = P.text, FontFace = FONT, TextSize = 14, TextStrokeTransparency = 0.6, TextStrokeColor3 = P.panel,
		}, f)
		t.Name = "Text"
	end
end

-- info = nil (hide) or { title, variants, pending }
function UI:SetPlacing(info)
	self.placeBar.Visible = info ~= nil
	if not info then
		return
	end
	self.placeTitle.Text = info.title
	self.variantBtn.Visible = (info.variants or 1) > 1
	self.confirmBtn.Visible = info.pending == true
end

-- groups: { { key, name, variants = { Model } } } for one category
function UI:SetCategory(category: string, groups, activeKey: string?)
	local P = self.P
	for id, t in self.tabs do
		local on = id == category
		t.button.BackgroundColor3 = if on then P.accent else P.panel2
		t.label.TextColor3 = if on then P.panel else P.dim
	end
	for _, c in self.strip:GetChildren() do
		if c:IsA("GuiButton") then
			c:Destroy()
		end
	end
	self.cards = {}
	for i, g in groups do
		local card = make("TextButton", {
			Name = g.key, LayoutOrder = i, Size = UDim2.fromOffset(104, 100), BackgroundColor3 = P.panel2, Text = "", AutoButtonColor = true,
		}, self.strip)
		corner(card, 10)
		local s = stroke(card, P.line, 1)
		local vp = make("ViewportFrame", {
			Size = UDim2.new(1, -8, 0, 60), Position = UDim2.fromOffset(4, 4), BackgroundColor3 = Color3.fromRGB(58, 72, 52),
			Ambient = Color3.fromRGB(150, 150, 140), LightColor = Color3.fromRGB(255, 244, 226), LightDirection = Vector3.new(-0.6, -1, -0.4),
		}, card)
		corner(vp, 7)
		local m = g.variants[1]:Clone()
		local cf, size = m:GetBoundingBox()
		m.Parent = vp
		local cam = make("Camera", { FieldOfView = 30 }, vp)
		vp.CurrentCamera = cam
		local r = math.max(size.X, size.Y * 1.4, size.Z)
		local dir = (CFrame.Angles(0, math.rad(35), 0) * CFrame.Angles(math.rad(-16), 0, 0)).LookVector
		cam.CFrame = CFrame.lookAt(cf.Position - dir * r * 1.9, cf.Position)
		make("TextLabel", {
			Name = "Name", BackgroundTransparency = 1, Position = UDim2.fromOffset(6, 66), Size = UDim2.new(1, -12, 0, 30), Text = g.name,
			TextColor3 = P.text, FontFace = FONT, TextSize = 13, TextWrapped = true, TextXAlignment = Enum.TextXAlignment.Left,
			TextYAlignment = Enum.TextYAlignment.Top, TextTruncate = Enum.TextTruncate.AtEnd,
		}, card)
		if #g.variants > 1 then
			local badge = make("TextLabel", {
				Name = "Shapes", AnchorPoint = Vector2.new(1, 0), Position = UDim2.new(1, -7, 0, 7), AutomaticSize = Enum.AutomaticSize.X,
				Size = UDim2.fromOffset(0, 18), BackgroundColor3 = P.panel, BackgroundTransparency = 0.15, Text = ("%d bentuk"):format(#g.variants),
				TextColor3 = P.text, FontFace = FONT_BOLD, TextSize = 11, ZIndex = 2,
			}, card)
			corner(badge, 9)
			pad(badge, 6, 0)
		end
		card.Activated:Connect(function()
			self:fire("group", g.key)
		end)
		self.cards[g.key] = { card = card, stroke = s, group = g }
	end
	self:SetActiveGroup(activeKey)
end

function UI:SetActiveGroup(key: string?)
	local P = self.P
	for k, c in self.cards do
		local on = k == key
		c.stroke.Color = if on then P.accent else P.line
		c.stroke.Thickness = if on then 2.5 else 1
		c.card.BackgroundColor3 = if on then P.line else P.panel2
	end
	local c = key and self.cards[key]
	local credit = c and c.group.variants[1]:GetAttribute("Credit")
	self.credit.Text = if credit then ("Model: %s (%s)"):format(credit, c.group.variants[1]:GetAttribute("Licence") or "CC-BY-4.0")
		elseif c then "Model: dibuat untuk WRP di Blender" else "Pilih benda, lalu klik di lahan"
end

-- info = nil (hide) or { name, natural }
function UI:ShowSelection(info)
	self.sel.Visible = info ~= nil
	if not info then
		return
	end
	self.selName.Text = info.name
	local label = self.selRemove:FindFirstChild("Label") :: TextLabel
	label.Text = if info.natural then "Tebang" else "Hapus"
end

-- screenPos in viewport space (as from Camera:WorldToViewportPoint)
function UI:PlaceSelection(screenPos: Vector2)
	local inset = GuiService:GetGuiInset()
	local s = self.scale.Scale
	local v = workspace.CurrentCamera.ViewportSize
	local w = self.sel.AbsoluteSize.X / s
	local x = math.clamp(screenPos.X / s, w / 2 + 8, v.X / s - w / 2 - 8)
	local y = math.clamp((screenPos.Y - inset.Y) / s - 14, 120, (v.Y - inset.Y) / s - 260)
	self.sel.Position = UDim2.fromOffset(x, y)
end

-- screenPos: viewport position (UserInputService:GetMouseLocation); nil text hides the tag
function UI:SetTag(t: string?, screenPos: Vector2?, kind: string?)
	if not t or not screenPos then
		self.tag.Visible = false
		return
	end
	local P = self.P
	local inset = GuiService:GetGuiInset()
	local s = self.scale.Scale
	self.tag.Text = t
	self.tagStroke.Color = if kind == "ok" then P.ok elseif kind == "warn" then P.warn elseif kind == "info" then P.line else P.bad
	self.tag.Position = UDim2.fromOffset((screenPos.X + 18) / s, (screenPos.Y - inset.Y + 14) / s)
	self.tag.Visible = true
end

-- Is the pointer over one of our panels? (then the world preview is hidden)
function UI:IsOverPanel(screenPos: Vector2): boolean
	local inset = GuiService:GetGuiInset()
	local pg = self.gui.Parent :: PlayerGui
	for _, o in pg:GetGuiObjectsAtPosition(screenPos.X, screenPos.Y - inset.Y) do
		if o:IsDescendantOf(self.root) and o.Name ~= "Hint" and o.Parent ~= self.hints then
			if o:IsA("GuiButton") or (o:IsA("Frame") and o.BackgroundTransparency < 1) then
				return true
			end
		end
	end
	return false
end

function UI:Toast(t: string, kind: string?)
	local P = self.P
	self.toast.Text = t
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
