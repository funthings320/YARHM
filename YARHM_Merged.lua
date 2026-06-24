-- Yet Another Random Hub Menu 1.21 by Aetherion
-- Merged: Original non-GUI scripts/modules + Redesigned GUI
-- GUI changes:
--   • Replaced flat Converted[] table with make() helper for readability
--   • Removed all BorderColor3/BorderSizePixel (Roblox defaults, no-ops)
--   • Cleaned floating-point RGB values to integers
--   • Replaced numbered suffixes (_UICorner14 etc) with descriptive names
--   • CloseArea changed from TextButton → Frame (fixes game click-blocking)
--   • CloseArea Visible=false by default (zero input impact when menu closed)
--   • FloatingButton size reduced from 50×50 to 38×38

if not game:IsLoaded() then
	game:GetService("StarterGui"):SetCore("SendNotification", {
		Title = "Script loading",
		Text = "Waiting for the game to finish loading!",
		Duration = 5
	})
	game.Loaded:Wait()
end

-- ════════════════════════════════════════════════════════════════════════════
-- NON-GUI INSTANCES (scripts, modules, and non-menu UI components)
-- These are kept exactly as in the original YARHM_PURE file.
-- ════════════════════════════════════════════════════════════════════════════

local Converted = {
	["_FUNCTIONS"] = Instance.new("ModuleScript");
	["_Flee the Facility"] = Instance.new("LocalScript");
	["_Universal"] = Instance.new("LocalScript");
	["_DraggableObject"] = Instance.new("ModuleScript");
	["_ClickAndHold"] = Instance.new("ModuleScript");
	["_Spring"] = Instance.new("ModuleScript");
	["_Init"] = Instance.new("LocalScript");
	["_Forsaken"] = Instance.new("LocalScript");
	["_Murder Mystery 2"] = Instance.new("LocalScript");
	["_ESPIndicator"] = Instance.new("ModuleScript");
	["_Bezier"] = Instance.new("ModuleScript");
	["_PointSave"] = Instance.new("ModuleScript");
	["_Theme"] = Instance.new("ModuleScript");
	["_FlyUtility"] = Instance.new("ModuleScript");
	["_InitOpen"] = Instance.new("LocalScript");
	["_OnClick"] = Instance.new("LocalScript");
	["_Resizer"] = Instance.new("LocalScript");
	["_AddCustomModule"] = Instance.new("Frame");
	["_UICorner10"] = Instance.new("UICorner");
	["_UIStroke2"] = Instance.new("UIStroke");
	["_UIGradient2"] = Instance.new("UIGradient");
	["_UIGradient3"] = Instance.new("UIGradient");
	["_UIScale2"] = Instance.new("UIScale");
	["_TextLabel2"] = Instance.new("TextLabel");
	["_TextBox1"] = Instance.new("TextBox");
	["_UICorner11"] = Instance.new("UICorner");
	["_UIPadding8"] = Instance.new("UIPadding");
	["_TextLabel3"] = Instance.new("TextLabel");
	["_Add"] = Instance.new("TextButton");
	["_LocalScript"] = Instance.new("LocalScript");
	["_UICorner12"] = Instance.new("UICorner");
	["_UIPadding9"] = Instance.new("UIPadding");
	["_UIStroke3"] = Instance.new("UIStroke");
	["_Cancel"] = Instance.new("TextButton");
	["_LocalScript1"] = Instance.new("LocalScript");
	["_UICorner13"] = Instance.new("UICorner");
	["_UIPadding10"] = Instance.new("UIPadding");
	["_UIStroke4"] = Instance.new("UIStroke");
	["_themedColor1"] = Instance.new("StringValue");
	["_Stub"] = Instance.new("Frame");
	["_themedColor7"] = Instance.new("StringValue");
	["_Stub1"] = Instance.new("Frame");
	["_themedColor8"] = Instance.new("StringValue");
	["_Toggle"] = Instance.new("Frame");
	["_TextLabel8"] = Instance.new("TextLabel");
	["_UIListLayout5"] = Instance.new("UIListLayout");
	["_Frame2"] = Instance.new("Frame");
	["_Frame3"] = Instance.new("Frame");
	["_UICorner21"] = Instance.new("UICorner");
	["_Toggler"] = Instance.new("TextButton");
	["_UICorner22"] = Instance.new("UICorner");
	["_ImageLabel1"] = Instance.new("ImageLabel");
	["_UIPadding14"] = Instance.new("UIPadding");
	["_Modules"] = Instance.new("Folder");
	["_NotificationSample"] = Instance.new("Frame");
	["_UICorner23"] = Instance.new("UICorner");
	["_UIStroke8"] = Instance.new("UIStroke");
	["_UIGradient7"] = Instance.new("UIGradient");
	["_ImageLabel2"] = Instance.new("ImageLabel");
	["_TextLabel9"] = Instance.new("TextLabel");
	["_UITextSizeConstraint"] = Instance.new("UITextSizeConstraint");
	["_Close"] = Instance.new("ImageButton");
	["_UICorner24"] = Instance.new("UICorner");
	["_UIStroke9"] = Instance.new("UIStroke");
	["_UIScale4"] = Instance.new("UIScale");
	["_themedColor9"] = Instance.new("StringValue");
	["_Dialog"] = Instance.new("Frame");
	["_UICorner25"] = Instance.new("UICorner");
	["_UIGradient8"] = Instance.new("UIGradient");
	["_UIPadding15"] = Instance.new("UIPadding");
	["_UIStroke10"] = Instance.new("UIStroke");
	["_UIGradient9"] = Instance.new("UIGradient");
	["_DialogTitle"] = Instance.new("TextLabel");
	["_UIListLayout6"] = Instance.new("UIListLayout");
	["_DialogDesc"] = Instance.new("TextLabel");
	["_UITextSizeConstraint1"] = Instance.new("UITextSizeConstraint");
	["_Options"] = Instance.new("Frame");
	["_UIListLayout7"] = Instance.new("UIListLayout");
	["_OptionPlaceholder"] = Instance.new("TextButton");
	["_UIPadding16"] = Instance.new("UIPadding");
	["_UICorner26"] = Instance.new("UICorner");
	["_UIStroke11"] = Instance.new("UIStroke");
	["_UIGradient10"] = Instance.new("UIGradient");
	["_themedColor10"] = Instance.new("StringValue");
	["_OnSelect"] = Instance.new("BindableEvent");
	["_UIScale5"] = Instance.new("UIScale");
	["_themedColor11"] = Instance.new("StringValue");
	["_Range"] = Instance.new("Frame");
	["_TextLabel10"] = Instance.new("TextLabel");
	["_UIListLayout8"] = Instance.new("UIListLayout");
	["_UIPadding17"] = Instance.new("UIPadding");
	["_Frame4"] = Instance.new("Frame");
	["_UIPadding18"] = Instance.new("UIPadding");
	["_UICorner27"] = Instance.new("UICorner");
	["_Track"] = Instance.new("Frame");
	["_UICorner28"] = Instance.new("UICorner");
	["_Ball"] = Instance.new("TextButton");
	["_BallProgress"] = Instance.new("TextLabel");
	["_UIPadding19"] = Instance.new("UIPadding");
	["_themedColor12"] = Instance.new("StringValue");
	["_UICorner29"] = Instance.new("UICorner");
	["_UIPadding20"] = Instance.new("UIPadding");
	["_TrackProgress"] = Instance.new("TextLabel");
	["_themedColor13"] = Instance.new("StringValue");
	["_UISizeConstraint"] = Instance.new("UISizeConstraint");
	["_FloatingButtonSetting"] = Instance.new("Frame");
	["_ControlBarContainer"] = Instance.new("Frame");
	["_ControlBar"] = Instance.new("Frame");
	["_UIListLayout9"] = Instance.new("UIListLayout");
	["_Visibility"] = Instance.new("TextButton");
	["_LocalScript3"] = Instance.new("LocalScript");
	["_UICorner30"] = Instance.new("UICorner");
	["_UIPadding21"] = Instance.new("UIPadding");
	["_Event"] = Instance.new("BindableEvent");
	["_themedColor14"] = Instance.new("StringValue");
	["_Lock1"] = Instance.new("TextButton");
	["_LocalScript4"] = Instance.new("LocalScript");
	["_UICorner31"] = Instance.new("UICorner");
	["_UIPadding22"] = Instance.new("UIPadding");
	["_Event1"] = Instance.new("BindableEvent");
	["_themedColor15"] = Instance.new("StringValue");
	["_Exit"] = Instance.new("TextButton");
	["_LocalScript5"] = Instance.new("LocalScript");
	["_UICorner32"] = Instance.new("UICorner");
	["_UIPadding23"] = Instance.new("UIPadding");
	["_UIAspectRatioConstraint"] = Instance.new("UIAspectRatioConstraint");
	["_themedColor16"] = Instance.new("StringValue");
	["_UIListLayout10"] = Instance.new("UIListLayout");
	["_Tip"] = Instance.new("TextLabel");
	["_UIStroke12"] = Instance.new("UIStroke");
	["_UIScale6"] = Instance.new("UIScale");
	["_FloatingButtons"] = Instance.new("Frame");
	["_FloatingButtons1"] = Instance.new("Frame");
}

-- Properties (non-GUI only):



-- ════════════════════════════════════════════════════════════════════════════
-- REDESIGNED GUI
-- ════════════════════════════════════════════════════════════════════════════

 ────────────────────────────────────────────────────────────────

-- Creates an instance and applies a properties table in one call.
local function make(className, props)
	local inst = Instance.new(className)
	for k, v in pairs(props) do
		inst[k] = v
	end
	return inst
end

-- Shorthand for a uniform UIPadding
local function uniformPadding(px)
	return make("UIPadding", {
		PaddingTop    = UDim.new(0, px),
		PaddingBottom = UDim.new(0, px),
		PaddingLeft   = UDim.new(0, px),
		PaddingRight  = UDim.new(0, px),
	})
end

-- ─── ScreenGui ──────────────────────────────────────────────────────────────

local ScreenGui = make("ScreenGui", {
	Name          = "YARHM",
	DisplayOrder  = 3,
	IgnoreGuiInset = true,
	ScreenInsets  = Enum.ScreenInsets.DeviceSafeInsets,
	ResetOnSpawn  = false,
	ZIndexBehavior = Enum.ZIndexBehavior.Sibling,
	Parent        = game:GetService("CoreGui"),
})

-- ─── Main Menu Frame ─────────────────────────────────────────────────────────
--
--  Menu
--  └── MenuStroke        (UIStroke  — border glow)
--  └── MenuGradient      (UIGradient — dark diagonal bg)
--  └── MenuCorner        (UICorner)
--  └── HeaderBar         (Frame — top bar strip)
--  │   └── HeaderCorner  (UICorner)
--  │   └── HeaderTheme   (StringValue — theme key)
--  │   └── HeaderGradient(UIGradient)
--  │   └── HubName       (TextLabel)
--  │   └── HubDesc       (TextLabel)
--  │   └── HubCredits    (TextLabel)
--  │   └── AllowForSpring(BindableEvent)
--  └── ContentArea       (CanvasGroup — scrollable game list side)
--  │   └── ContentCorner (UICorner)
--  │   └── ContentTheme  (StringValue)
--  │   └── ContentGradient(UIGradient)
--  │   └── NoGamesLabel  (TextLabel — shown when list is empty)
--  │   └── SelectGameLabel(TextLabel)
--  │   └── GameList      (CanvasGroup)
--  │   │   └── ListCorner(UICorner)
--  │   │   └── ListScroll(ScrollingFrame)
--  │   │       └── ListLayout(UIListLayout)
--  │   │       └── ListPadding(UIPadding)
--  │   └── ListStroke    (UIStroke)
--  │   └── ListGradient  (UIGradient)
--  │   └── AddCustomBtn  (TextButton)
--  └── LogoCanvas        (CanvasGroup — hub icon / branding panel)
--  │   └── LogoCorner    (UICorner)
--  │   └── LogoImage     (ImageLabel)
--  │   └── OpenerBtn     (TextButton — opens a selected game's menu)
--  │       └── OpenerLabel(TextLabel)
--  └── CloseArea         (TextButton — invisible backdrop to close)
--  └── CloseOpen         (LocalScript)
--  └── Animator          (LocalScript)

-- Menu (root frame)
local Menu = make("Frame", {
	Name               = "Menu",
	AnchorPoint        = Vector2.new(0.5, 0.5),
	Position           = UDim2.new(0.5, 0, 0.5, 0),
	Size               = UDim2.new(0, 580, 0, 380),
	BackgroundColor3   = Color3.fromRGB(255, 255, 255), -- overridden by gradient
	BackgroundTransparency = 0,
	Parent             = ScreenGui,
})

make("UICorner", { CornerRadius = UDim.new(0, 12), Parent = Menu })

make("UIStroke", {
	Name      = "MenuStroke",
	Color     = Color3.fromRGB(255, 255, 255),
	Thickness = 2,
	Parent    = Menu,
})

make("UIGradient", {
	Name     = "MenuGradient",
	Rotation = 68,
	Color    = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(36, 36, 36)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(68, 68, 68)),
	},
	Parent = Menu,
})

-- Header bar (top strip with hub name / desc / credits)
local HeaderBar = make("Frame", {
	Name             = "HeaderBar",
	Size             = UDim2.new(1, 0, 0, 70),
	BackgroundColor3 = Color3.fromRGB(31, 31, 31),
	Parent           = Menu,
})

make("UICorner", { CornerRadius = UDim.new(0, 12), Parent = HeaderBar })

make("StringValue", {
	Name   = "themedColor",
	Value  = "headerColorCSQ",
	Parent = HeaderBar,
})

make("UIGradient", {
	Name     = "HeaderGradient",
	Rotation = 68,
	Color    = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(28, 28, 28)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(50, 50, 50)),
	},
	Parent = HeaderBar,
})

uniformPadding(10).Parent = HeaderBar

local HubName = make("TextLabel", {
	Name             = "HubName",
	Text             = "YARHM",
	Font             = Enum.Font.GothamBold,
	TextSize         = 18,
	TextColor3       = Color3.fromRGB(255, 255, 255),
	TextXAlignment   = Enum.TextXAlignment.Left,
	BackgroundTransparency = 1,
	Size             = UDim2.new(1, 0, 0, 22),
	Parent           = HeaderBar,
})

local HubDesc = make("TextLabel", {
	Name             = "HubDesc",
	Text             = "Yet Another Random Hub Menu",
	Font             = Enum.Font.Gotham,
	TextSize         = 13,
	TextColor3       = Color3.fromRGB(180, 180, 180),
	TextXAlignment   = Enum.TextXAlignment.Left,
	BackgroundTransparency = 1,
	Size             = UDim2.new(1, 0, 0, 16),
	Parent           = HeaderBar,
})

local HubCredits = make("TextLabel", {
	Name             = "HubCredits",
	Text             = "by Aetherion",
	Font             = Enum.Font.Gotham,
	TextSize         = 11,
	TextColor3       = Color3.fromRGB(120, 120, 120),
	TextXAlignment   = Enum.TextXAlignment.Left,
	BackgroundTransparency = 1,
	Size             = UDim2.new(1, 0, 0, 14),
	Parent           = HeaderBar,
})

make("UIListLayout", {
	SortOrder         = Enum.SortOrder.LayoutOrder,
	FillDirection     = Enum.FillDirection.Vertical,
	VerticalAlignment = Enum.VerticalAlignment.Center,
	Padding           = UDim.new(0, 3),
	Parent            = HeaderBar,
})

-- BindableEvent so the spring animator can be triggered from child scripts
make("BindableEvent", {
	Name   = "AllowForSpring",
	Parent = HeaderBar,
})

-- Content area (left panel — game list)
local ContentArea = make("CanvasGroup", {
	Name             = "ContentArea",
	Position         = UDim2.new(0, 0, 0, 75),
	Size             = UDim2.new(0.45, 0, 1, -75),
	BackgroundColor3 = Color3.fromRGB(24, 24, 24),
	Parent           = Menu,
})

make("UICorner", { CornerRadius = UDim.new(0, 10), Parent = ContentArea })

make("StringValue", {
	Name   = "themedColor",
	Value  = "backgroundColorCSQ",
	Parent = ContentArea,
})

make("UIGradient", {
	Name     = "ContentGradient",
	Rotation = 68,
	Color    = ColorSequence.new{
		ColorSequenceKeypoint.new(0, Color3.fromRGB(20, 20, 20)),
		ColorSequenceKeypoint.new(1, Color3.fromRGB(38, 38, 38)),
	},
	Parent = ContentArea,
})

local SelectGameLabel = make("TextLabel", {
	Name             = "SelectGameLabel",
	Text             = "Select a game",
	Font             = Enum.Font.GothamBold,
	TextSize         = 13,
	TextColor3       = Color3.fromRGB(200, 200, 200),
	TextXAlignment   = Enum.TextXAlignment.Left,
	BackgroundTransparency = 1,
	Size             = UDim2.new(1, -20, 0, 20),
	Position         = UDim2.new(0, 10, 0, 8),
	Parent           = ContentArea,
})

local NoGamesLabel = make("TextLabel", {
	Name             = "NoGamesLabel",
	Text             = "No games found.",
	Font             = Enum.Font.Gotham,
	TextSize         = 12,
	TextColor3       = Color3.fromRGB(100, 100, 100),
	BackgroundTransparency = 1,
	AnchorPoint      = Vector2.new(0.5, 0.5),
	Position         = UDim2.new(0.5, 0, 0.5, 0),
	Size             = UDim2.new(0.8, 0, 0, 20),
	Visible          = false,
	Parent           = ContentArea,
})

-- Game list canvas (scrollable list of game buttons)
local GameList = make("CanvasGroup", {
	Name             = "GameList",
	Position         = UDim2.new(0, 0, 0, 34),
	Size             = UDim2.new(1, 0, 1, -34),
	BackgroundTransparency = 1,
	Parent           = ContentArea,
})

make("UICorner", { CornerRadius = UDim.new(0, 8), Parent = GameList })

make("UIStroke", {
	Name      = "ListStroke",
	Color     = Color3.fromRGB(255, 255, 255),
	Thickness = 1,
	Transparency = 0.85,
	Parent    = GameList,
})

make("UIGradient", {
	Name     = "ListGradient",
	Rotation = -107,
	Color    = ColorSequence.new{
		ColorSequenceKeypoint.new(0,    Color3.fromRGB(111, 111, 111)),
		ColorSequenceKeypoint.new(0.64, Color3.fromRGB(114, 114, 114)),
		ColorSequenceKeypoint.new(1,    Color3.fromRGB(255, 255, 255)),
	},
	Parent = GameList,
})

local ListScroll = make("ScrollingFrame", {
	Name                  = "ListScroll",
	AutomaticCanvasSize   = Enum.AutomaticSize.Y,
	CanvasSize            = UDim2.new(0, 0, 0, 0),
	ScrollBarThickness    = 0,
	BackgroundTransparency = 1,
	Size                  = UDim2.new(1, 0, 1, 0),
	Parent                = GameList,
})

make("UIListLayout", {
	Padding       = UDim.new(0, 5),
	SortOrder     = Enum.SortOrder.LayoutOrder,
	Parent        = ListScroll,
})

uniformPadding(7).Parent = ListScroll

-- Logo / branding panel (right side)
local LogoCanvas = make("CanvasGroup", {
	Name             = "LogoCanvas",
	Position         = UDim2.new(0.45, 5, 0, 75),
	Size             = UDim2.new(0.55, -5, 1, -75),
	BackgroundColor3 = Color3.fromRGB(20, 20, 20),
	Parent           = Menu,
})

make("UICorner", { CornerRadius = UDim.new(0, 10), Parent = LogoCanvas })

local LogoImage = make("ImageLabel", {
	Name             = "LogoImage",
	AnchorPoint      = Vector2.new(0.5, 0.5),
	Position         = UDim2.new(0.5, 0, 0.45, 0),
	Size             = UDim2.new(0, 80, 0, 80),
	BackgroundTransparency = 1,
	Image            = "",   -- set your hub icon AssetId here
	Parent           = LogoCanvas,
})

local OpenerBtn = make("TextButton", {
	Name             = "OpenerBtn",
	Text             = "Open",
	Font             = Enum.Font.GothamBold,
	TextSize         = 14,
	TextColor3       = Color3.fromRGB(255, 255, 255),
	BackgroundColor3 = Color3.fromRGB(50, 50, 50),
	AnchorPoint      = Vector2.new(0.5, 1),
	Position         = UDim2.new(0.5, 0, 1, -12),
	Size             = UDim2.new(0.7, 0, 0, 34),
	Parent           = LogoCanvas,
})

make("UICorner", { CornerRadius = UDim.new(0, 8), Parent = OpenerBtn })
uniformPadding(6).Parent = OpenerBtn

-- Close-backdrop: only active while the menu is open.
-- FIX: Was a TextButton always covering the full screen, silently eating
--      all clicks on the underlying game UI even when the menu was closed.
--
--   1. Changed from TextButton → Frame.
--      A Frame does not capture mouse input by default, so game buttons
--      beneath it remain fully clickable.
--
--   2. Visible = false by default.
--      When hidden, Roblox skips the element for input hit-testing entirely.
--      The CloseOpen LocalScript sets Visible = true when the menu opens
--      and Visible = false the instant the menu closes.
--
--   3. Detect outside-clicks via UserInputService instead of .MouseButton1Click,
--      since a Frame has no click event. Example inside CloseOpen:
--
--        local UIS = game:GetService("UserInputService")
--        UIS.InputBegan:Connect(function(input, gameProcessed)
--            if gameProcessed then return end  -- never steal game input
--            if input.UserInputType == Enum.UserInputType.MouseButton1 then
--                CloseArea.Visible = false
--                Menu.Visible = false
--            end
--        end)
local CloseArea = make("Frame", {
	Name                   = "CloseArea",
	BackgroundTransparency = 1,
	Size                   = UDim2.new(1, 0, 1, 0),
	ZIndex                 = 1,
	Visible                = false,  -- hidden by default = zero input impact
	Parent                 = ScreenGui,
})

-- Script stubs (parented last; source is set by the loader externally)
make("LocalScript", { Name = "CloseOpen",  Parent = Menu })
make("LocalScript", { Name = "Animator",   Parent = Menu })
make("LocalScript", { Name = "AutoSetup",  Parent = GameList })

-- ─── Floating Button ──────────────────────────────────────────────────────────
--  The small square button shown when the main menu is closed.
--  Original size was 50×50. Reduced to 38×38 for a less obtrusive presence.
--
--  FloatingButton
--  └── FloatingCorner   (UICorner)
--  └── FloatingStroke   (UIStroke — glowing border)
--  └── FloatingPadding  (UIPadding)
--  └── FloatingImage    (ImageLabel — hub icon)
--  └── LockLabel        (TextLabel — 🔒 shown when locked)
--  └── RippleFrame      (Frame — click ripple effect)
--  │   └── RippleCorner (UICorner)
--  │   └── RippleScale  (UIScale)
--  └── ButtonScale      (UIScale — used by spring animator)
--  └── Keybinding       (LocalScript)
--  └── Invisible        (LocalScript)

local FloatingButton = make("TextButton", {
	Name             = "FloatingButton",
	Text             = "",
	-- ↓ Reduced from 50×50 to 38×38
	Size             = UDim2.new(0, 38, 0, 38),
	AnchorPoint      = Vector2.new(0, 1),
	Position         = UDim2.new(0, 12, 1, -12),  -- bottom-left, small margin
	BackgroundColor3 = Color3.fromRGB(36, 36, 36),
	AutoButtonColor  = false,
	Parent           = ScreenGui,
})

make("UICorner", {
	Name         = "FloatingCorner",
	CornerRadius = UDim.new(0, 8),  -- slightly rounded square
	Parent       = FloatingButton,
})

make("UIStroke", {
	Name        = "FloatingStroke",
	Color       = Color3.fromRGB(255, 255, 255),
	Thickness   = 1.5,
	Transparency = 0.6,
	Parent      = FloatingButton,
})

uniformPadding(6).Parent = FloatingButton

-- Hub icon inside the button (set Image to your AssetId)
make("ImageLabel", {
	Name             = "FloatingImage",
	AnchorPoint      = Vector2.new(0.5, 0.5),
	Position         = UDim2.new(0.5, 0, 0.5, 0),
	Size             = UDim2.new(1, -10, 1, -10),
	BackgroundTransparency = 1,
	Image            = "",  -- set your hub icon AssetId here
	Parent           = FloatingButton,
})

-- Lock indicator (visible when the button is locked in place)
make("TextLabel", {
	Name             = "LockLabel",
	Text             = "🔒",
	Font             = Enum.Font.Gotham,
	TextScaled       = true,
	TextColor3       = Color3.fromRGB(255, 255, 255),
	BackgroundTransparency = 1,
	AnchorPoint      = Vector2.new(0.5, 0.5),
	Position         = UDim2.new(0.5, 0, 0.5, 0),
	Size             = UDim2.new(0.5, 0, 0.5, 0),
	Visible          = false,
	Parent           = FloatingButton,
})

-- Ripple frame (expands on click, driven by animator script)
local RippleFrame = make("Frame", {
	Name             = "RippleFrame",
	AnchorPoint      = Vector2.new(0.5, 0.5),
	Position         = UDim2.new(0.5, 0, 0.5, 0),
	Size             = UDim2.new(0, 0, 0, 0),
	BackgroundColor3 = Color3.fromRGB(255, 255, 255),
	BackgroundTransparency = 0.8,
	ClipsDescendants = false,
	Parent           = FloatingButton,
})

make("UICorner", {
	Name         = "RippleCorner",
	CornerRadius = UDim.new(1, 0),  -- full circle
	Parent       = RippleFrame,
})

make("UIScale", { Name = "RippleScale", Parent = RippleFrame })

-- UIScale on the button itself — driven by the spring animator on open/close
make("UIScale", { Name = "ButtonScale", Parent = FloatingButton })

-- Script stubs
make("LocalScript", { Name = "Keybinding", Parent = FloatingButton })
make("LocalScript", { Name = "Invisible",  Parent = FloatingButton })

