```


local Players = game:GetService("Players")

local LocalPlayer = Players.LocalPlayer
if not LocalPlayer then
    Players:GetPropertyChangedSignal("LocalPlayer"):Wait()
    LocalPlayer = Players.LocalPlayer
end
local Workspace = game:GetService("Workspace")
local RunService = game:GetService("RunService")

local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local GuiService = game:GetService("GuiService")

local dbg: {[string]: any} = debug :: any
local charfolder = Workspace:WaitForChild("Characters", 10)
local hitboxsafe = false
local function get_t() return charfolder and charfolder:FindFirstChild("Terrorists") end
local function get_ct() return charfolder and charfolder:FindFirstChild("Counter-Terrorists") end

local function get_player_team(player)
    if not player then return nil end

    local ok, teamName = pcall(function()
        return player.Team and player.Team.Name or nil
    end)
    if ok and (teamName == "Terrorists" or teamName == "Counter-Terrorists") then
        return teamName
    end

    if getgenv().ParsaTeamFn == nil then
        getgenv().ParsaTeamFn = false
        pcall(function()
            local components = ReplicatedStorage:FindFirstChild("Components")
            local common = components and components:FindFirstChild("Common")
            local node = common and common:FindFirstChild("IsPlayingTeam")
            if node then
                local gotIt, value = pcall(require, node)
                if gotIt and typeof(value) == "function" then
                    getgenv().ParsaTeamFn = value
                end
            end
        end)
    end

    if getgenv().ParsaTeamFn then
        local gotIt, result = pcall(getgenv().ParsaTeamFn, player)
        if gotIt then
            if result == "Terrorists" or result == "Counter-Terrorists" then
                return result
            end

            if typeof(result) == "Instance" and result.Name then
                local name = result.Name
                if name == "Terrorists" or name == "Counter-Terrorists" then
                    return name
                end
            end
        end
    end

    local character = player.Character
    if character then
        local attr = character:GetAttribute("Team")
        if attr == "Terrorists" or attr == "Counter-Terrorists" then
            return attr
        end

        local parent = character.Parent
        local parentName = parent and parent.Name
        if parentName == "Terrorists" or parentName == "Counter-Terrorists" then
            return parentName
        end
    end

    if charfolder then
        local t, ct = get_t(), get_ct()
        if t and t:FindFirstChild(player.Name) then
            return "Terrorists"
        end
        if ct and ct:FindFirstChild(player.Name) then
            return "Counter-Terrorists"
        end
    end

    local esp = getgenv().esplib
    if esp and esp.side_of and player.Character then
        local side = esp.side_of(player.Character)
        if side == "CT" then
            return "Counter-Terrorists"
        elseif side == "T" then
            return "Terrorists"
        end
    end

    return nil
end

local Rayfield = loadstring(game:HttpGet("https://sirius.menu/gen2"))()

local Options: {[string]: any} = {}
local Toggles: {[string]: any} = {}

local SorkhabIconIds = {
    Brand    = 103557199152715,
    Combat   = 112548623516694,
    Visuals  = 134438300273108,
    Weapons  = 78000563650152,
    Skins    = 85801275086239,
    Settings = 93075636732765,
}

local RayfieldIconIds = {
    Brand    = 80387863064905,
    Combat   = 91452555903853,
    Visuals  = 100604009889706,
    Weapons  = 88479147175134,
    Skins    = 111263549366178,
    Settings = 129180860773723,
}

local Icons: {[string]: any} = {}
for key, fallback in pairs(RayfieldIconIds) do
    local id = SorkhabIconIds[key]
    Icons[key] = (type(id) == "number" and id > 0) and id or fallback
end

local Sorkhab = {

    Surface0      = Color3.fromRGB(15, 15, 15),
    Surface1      = Color3.fromRGB(20, 20, 20),
    Surface2      = Color3.fromRGB(25, 25, 25),
    Surface3      = Color3.fromRGB(38, 38, 38),
    Surface4      = Color3.fromRGB(64, 64, 64),
    SurfaceHover  = Color3.fromRGB(51, 51, 51),

    TextPrimary   = Color3.fromRGB(230, 230, 230),
    TextSecondary = Color3.fromRGB(204, 204, 204),
    TextMuted     = Color3.fromRGB(179, 179, 179),
    TextDisabled  = Color3.fromRGB(76, 76, 76),
    TextOnAccent  = Color3.fromRGB(230, 230, 230),

    Stroke        = Color3.fromRGB(38, 38, 38),
    StrokeSubtle  = Color3.fromRGB(25, 25, 25),

    Accent        = Color3.fromRGB(0, 186, 186),
    AccentBase    = Color3.fromRGB(0, 112, 112),
    AccentHover   = Color3.fromRGB(0, 93, 93),
    AccentSoft    = Color3.fromRGB(0, 37, 37),
    AccentSelect  = Color3.fromRGB(0, 74, 74),

    Error         = Color3.fromRGB(222, 75, 77),
    ErrorText     = Color3.fromRGB(230, 120, 121),
    Focus         = Color3.fromRGB(1, 143, 225),
}

local SorkhabTheme = {

    WindowColor       = ColorSequence.new(Sorkhab.Surface1, Sorkhab.Surface1),
    ElementGradient   = ColorSequence.new(Sorkhab.Surface2, Sorkhab.Surface2),
    ElementStrokeGradient = ColorSequence.new(Sorkhab.StrokeSubtle, Sorkhab.StrokeSubtle),
    TabBackground     = ColorSequence.new(Sorkhab.Surface2, Sorkhab.Surface2),
    StatBackground    = Sorkhab.Surface2,
    FieldBackground   = Sorkhab.Surface3,
    SliderBackground  = Sorkhab.Surface3,
    SliderBackgroundHover = Sorkhab.SurfaceHover,
    NeutralButton     = Sorkhab.Surface3,
    NeutralButtonHover = Sorkhab.SurfaceHover,
    ToggleTrack       = Sorkhab.Surface4,
    ShadowColor       = Sorkhab.Surface0,

    ElementStrokeTransparency      = 1,
    ElementStrokeHoverTransparency = 1,
    ElementStroke      = Sorkhab.StrokeSubtle,
    ElementStrokeHover = Sorkhab.Stroke,
    SurfaceStroke      = Sorkhab.StrokeSubtle,
    TabStroke          = Sorkhab.StrokeSubtle,
    SliderStroke       = Sorkhab.AccentBase,

    ContentColor         = Sorkhab.TextPrimary,
    TitlingColor         = Sorkhab.TextPrimary,
    TabColor             = Sorkhab.TextMuted,
    PlaceholderColor     = Sorkhab.TextDisabled,
    ElementTextHoverColor = Sorkhab.TextPrimary,

    DarkToggleOverlay = false,
    AccentColor       = Sorkhab.AccentBase,
    AccentStroke      = Sorkhab.AccentBase,
    AccentGlow        = 1,
    SliderProgress    = ColorSequence.new(Sorkhab.AccentBase, Sorkhab.AccentBase),
    SliderHandle      = Sorkhab.TextPrimary,
    DropdownHighlight = Sorkhab.AccentSelect,
    FieldGlow         = Sorkhab.AccentSoft,

    ErrorColor       = Sorkhab.ErrorText,
    ErrorStrokeColor = Sorkhab.Error,
}

local window = Rayfield:CreateWindow({
    name = "G6938",
    subtitle = "Telegram @G6938",
    icon = Icons.Brand,

    theme = SorkhabTheme,
    configuration = {
        autoSave = true,
        autoLoad = true,
        fileName = "BloxStrike",
        customFolder = "Parsa",
    },
})

local function applyTheme(theme)
    local baseline = window.theme
    if type(baseline) ~= "table" then
        pcall(function() window:ChangeTheme(theme) end)
        return
    end
    local safe = {}
    for key, value in pairs(theme) do
        local expected = baseline[key]
        if expected == nil then

        elseif typeof(expected) == typeof(value) then
            safe[key] = value
        elseif typeof(expected) == "ColorSequence" and typeof(value) == "Color3" then

            safe[key] = value
        end
    end
    pcall(function() window:ChangeTheme(safe) end)
end

applyTheme(SorkhabTheme)

local function flattenSurfaces()
    local screenGui = window.screenGui
    if typeof(screenGui) ~= "Instance" then return end

    local sink = Instance.new("Folder")
    sink.Name = "SorkhabFlattened"

    local function strip(descendant)
        if descendant:IsA("UIShadow") and descendant.Parent ~= sink then
            descendant.Transparency = 1
            descendant.Parent = sink
        end
    end

    for _, descendant in ipairs(screenGui:GetDescendants()) do
        strip(descendant)
    end
    screenGui.DescendantAdded:Connect(strip)
end

pcall(flattenSurfaces)

task.spawn(function()
    while true do
        task.wait(1)
        pcall(function()
            local screenGui = window.screenGui
            if typeof(screenGui) ~= "Instance" then return end

            for _, child in ipairs(screenGui:GetChildren()) do
                if child.Name == "ParsaShade" then

                    local hasPanel = false
                    for _, inner in ipairs(child:GetChildren()) do
                        if inner:IsA("Frame") then
                            hasPanel = true
                            break
                        end
                    end
                    if not hasPanel then
                        child:Destroy()
                        pcall(function()
                            Dump.recordError("ui", "removed a stranded popup shade")
                        end)
                    end
                end
            end
        end)
    end
end)

task.spawn(function()
    local container = (gethui and gethui()) or game:GetService("CoreGui")
    while true do
        task.wait(1)
        pcall(function()
            for _, gui in ipairs(container:GetChildren()) do

                local isGuid = #gui.Name == 36
                    and gui.Name:sub(9, 9) == "-"
                    and gui.Name:sub(14, 14) == "-"
                    and gui.Name:sub(19, 19) == "-"
                    and gui.Name:sub(24, 24) == "-"

                if isGuid and gui:IsA("ScreenGui") and gui.Enabled then
                    local backdrop = gui:FindFirstChild("Backdrop")

                    local card = gui:FindFirstChild("Card")
                    local cardAlive = card ~= nil
                        and card:IsA("GuiObject")
                        and card.Visible

                    if backdrop
                        and backdrop:IsA("GuiObject")
                        and backdrop.Active
                        and backdrop.BackgroundTransparency >= 0.99
                        and not cardAlive then

                        backdrop.Active = false
                        pcall(function()
                            Dump.recordError("ui",
                                "released an orphaned popup backdrop in " .. gui.Name)
                        end)
                    end
                end
            end
        end)
    end
end)

local function createState(registry, id, value, tab)
    local state = { Value = value, Default = value, listeners = {}, _tab = tab }
    function state:OnChanged(callback)
        table.insert(self.listeners, callback)
    end
    function state:Set(value, syncControl)
        self.Value = value
        if syncControl and self.Control then
            self.Control:Set(value, true)
        end
        for _, callback in ipairs(self.listeners) do
            callback(value)
        end
    end
    function state:GetState()
        return self.Value == true
    end
    function state:AddKeyPicker(keyId, config)
        local keyState = createState(Options, keyId, false, self._tab)
        keyState.Control = self._tab:CreateKeybind({
            name = config.Text or keyId,
            value = config.Default or "MB2",
            hold = config.Mode == "Hold",
            flag = keyId,
            callback = function(value) keyState:Set(value, false) end,
        })
        return keyState
    end
    registry[id] = state
    return state
end

local Groupbox: {[string]: any} = {}
Groupbox.__index = Groupbox

local TOGGLE_TRACK_W, TOGGLE_TRACK_H = 40, 20
local TOGGLE_THUMB = 12
local TOGGLE_OFF_X = 5 - TOGGLE_TRACK_W
local TOGGLE_ON_X  = 25 - TOGGLE_TRACK_W

local ToggleSkin = {

    TrackOn   = Color3.fromRGB(0, 112, 112),
    ThumbOn   = Color3.fromRGB(230, 230, 230),

    BorderOff = Color3.fromRGB(179, 179, 179),
    ThumbOff  = Color3.fromRGB(179, 179, 179),
}

local ToggleRepaints: {any} = {}

local function styleToggle(control, getValue)
    if typeof(control) ~= "table" then return end
    local track = control.functionContainer
    local knob = control.indicator
    if typeof(track) ~= "Instance" or typeof(knob) ~= "Instance" then return end

    track.Size = UDim2.fromOffset(TOGGLE_TRACK_W, TOGGLE_TRACK_H)
    knob.Size = UDim2.fromOffset(TOGGLE_THUMB, TOGGLE_THUMB)
    knob.AnchorPoint = Vector2.new(0, 0.5)

    for _, child in ipairs(track:GetChildren()) do
        if child:IsA("UICorner") then
            child.CornerRadius = UDim.new(0, TOGGLE_TRACK_H)
        end
    end
    for _, child in ipairs(knob:GetChildren()) do
        if child:IsA("UICorner") then
            child.CornerRadius = UDim.new(1, 0)
        end
    end

    local tweenService = game:GetService("TweenService")
    local info = TweenInfo.new(0.3, Enum.EasingStyle.Quad, Enum.EasingDirection.Out)
    local knobTween = nil

    local applying, animating = false, false

    local function paintStatics(on)
        local containerStroke = control.containerStroke
        if typeof(containerStroke) == "Instance" and containerStroke:IsA("UIStroke") then

            containerStroke.Color = ToggleSkin.BorderOff
            containerStroke.Thickness = 1
            containerStroke.Transparency = on and 1 or 0
        end

        local knobStroke = control.indicatorStroke
        if typeof(knobStroke) == "Instance" and knobStroke:IsA("UIStroke") then
            knobStroke.Transparency = 1
        end
        local glow = control.indicatorGlow
        if typeof(glow) == "Instance" then
            glow.Transparency = 1
        end
        knob.BackgroundTransparency = 0
        knob.Size = UDim2.fromOffset(TOGGLE_THUMB, TOGGLE_THUMB)
    end

    local function apply(on, animate)
        if knobTween then knobTween:Cancel() end
        applying = true

        local knobGoal = {
            Position = UDim2.new(1, on and TOGGLE_ON_X or TOGGLE_OFF_X, 0.5, 0),
            BackgroundColor3 = on and ToggleSkin.ThumbOn or ToggleSkin.ThumbOff,
        }

        local trackGoal = {
            BackgroundColor3 = ToggleSkin.TrackOn,
            BackgroundTransparency = on and 0 or 1,
        }

        paintStatics(on)

        track.BackgroundColor3 = trackGoal.BackgroundColor3
        track.BackgroundTransparency = trackGoal.BackgroundTransparency

        if animate then
            knobTween = tweenService:Create(knob, info, knobGoal)
            knobTween.Completed:Connect(function()
                animating = false
            end)
            animating = true
            knobTween:Play()
        else
            knob.Position = knobGoal.Position
            knob.BackgroundColor3 = knobGoal.BackgroundColor3
        end
        applying = false
    end

    control._animateIndicator = function(self)
        apply(self.value == true, true)
    end

    control._refreshTheme = function(self)
        apply(self.value == true, false)
    end

    local setShown = control._setShown
    if typeof(setShown) == "function" then
        control._setShown = function(self, shown, ...)
            setShown(self, shown, ...)
            task.defer(function()
                pcall(function() apply(self.value == true, false) end)
            end)
        end
    end

    local function repaint()
        apply(getValue() == true, false)
    end

    local function guard(instance, property)
        if typeof(instance) ~= "Instance" then return end
        instance:GetPropertyChangedSignal(property):Connect(function()
            if applying or animating then return end
            repaint()
        end)
    end

    guard(knob, "BackgroundColor3")
    guard(knob, "BackgroundTransparency")
    guard(knob, "Position")
    guard(track, "BackgroundColor3")
    guard(track, "BackgroundTransparency")
    guard(control.containerStroke, "Transparency")
    guard(control.indicatorStroke, "Transparency")
    guard(control.indicatorGlow, "Transparency")

    repaint()
    return repaint
end

function Groupbox:AddToggle(id, config)
    local state = createState(Toggles, id, config.Default == true, self.tab)
    state.Control = self.group:CreateToggle({
        name = config.Text or id,
        value = state.Value,
        flag = id,
        callback = function(value) state:Set(value, false) end,
    })
    local repaint = nil
    pcall(function()
        repaint = styleToggle(state.Control, function() return state.Value end)
    end)
    if repaint then
        table.insert(ToggleRepaints, repaint)

        state:OnChanged(function()
            task.defer(function() pcall(repaint) end)
        end)
    end
    return state
end

local SliderSkin = {

    Fill   = Color3.fromRGB(0, 112, 112),

    Handle = Color3.fromRGB(230, 230, 230),
}

local function styleSlider(control)
    if typeof(control) ~= "table" then return end
    for _, key in ipairs({ "progressGlow", "handleGlow" }) do
        local glow = control[key]
        if typeof(glow) == "Instance" then
            glow.Transparency = 1
        end
    end
    local handleStroke = control.handleStroke
    if typeof(handleStroke) == "Instance" and handleStroke:IsA("UIStroke") then
        handleStroke.Transparency = 1
    end

    local fill = control.progress
    local handle = control.handle

    local painting = false
    local function paint()
        if painting then return end
        painting = true
        if typeof(fill) == "Instance" then

            local gradient = fill:FindFirstChildOfClass("UIGradient")
            if gradient then
                gradient.Color = ColorSequence.new(SliderSkin.Fill)
            end
            pcall(function() fill.BackgroundColor3 = SliderSkin.Fill end)
        end
        if typeof(handle) == "Instance" then
            pcall(function() handle.BackgroundColor3 = SliderSkin.Handle end)
        end

        for _, key in ipairs({ "progressGlow", "handleGlow" }) do
            local glow = control[key]
            if typeof(glow) == "Instance" then
                pcall(function() glow.Transparency = 1 end)
            end
        end
        if typeof(fill) == "Instance" then
            pcall(function() fill.BackgroundTransparency = 0 end)
        end
        painting = false
    end

    local function guard(instance)
        if typeof(instance) ~= "Instance" then return end
        instance:GetPropertyChangedSignal("BackgroundColor3"):Connect(paint)
    end
    guard(fill)
    guard(handle)

    control._refreshTheme = function() paint() end

    local setShown = control._setShown
    if typeof(setShown) == "function" then
        control._setShown = function(self, shown, ...)
            setShown(self, shown, ...)

            task.defer(function() pcall(paint) end)
        end
    end

    paint()
    return paint
end

function Groupbox:AddSlider(id, config)
    local state = createState(Options, id, config.Default, self.tab)
    state.Control = self.group:CreateSlider({
        name = config.Text or id,
        range = { config.Min, config.Max },
        increment = 1 / (10 ^ (config.Rounding or 0)),
        value = state.Value,
        flag = id,
        callback = function(value) state:Set(value, false) end,
    })
    local repaint = nil
    pcall(function() repaint = styleSlider(state.Control) end)
    if repaint then

        table.insert(ToggleRepaints, repaint)

        state:OnChanged(function()
            task.defer(function() pcall(repaint) end)
        end)
    end
    return state
end

local function openDropdownPopup(anchor, labels, currentLabel, onPick)
    local screenGui = window.screenGui
    if typeof(screenGui) ~= "Instance" then

        pcall(function()
            local d = getgenv().ParsaDump
            if d then d.recordError("ui", "dropdown: window.screenGui missing") end
        end)
        return
    end

    local shade = Instance.new("TextButton")
    shade.Size = UDim2.fromScale(1, 1)
    shade.BackgroundColor3 = Color3.new(0, 0, 0)
    shade.BackgroundTransparency = 0.45
    shade.BorderSizePixel = 0
    shade.Text = ""
    shade.AutoButtonColor = false
    shade.ZIndex = 300
    shade.Name = "ParsaShade"
    shade.Parent = screenGui

    local rowHeight = 30
    local shown = math.min(#labels, 8)
    local panel = Instance.new("Frame")
    panel.Size = UDim2.fromOffset(240, shown * rowHeight + 16)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.BackgroundColor3 = Sorkhab.Surface2
    panel.BorderSizePixel = 0
    panel.ZIndex = 301
    panel.Parent = shade

    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, 10)
    corner.Parent = panel

    local scroll = Instance.new("ScrollingFrame")
    scroll.Size = UDim2.new(1, -16, 1, -16)
    scroll.Position = UDim2.fromOffset(8, 8)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0
    scroll.ScrollBarThickness = 0
    scroll.TopImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
    scroll.MidImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
    scroll.BottomImage = "rbxasset://textures/ui/Scroll/scroll-middle.png"
    scroll.ScrollBarImageTransparency = 1
    scroll.CanvasSize = UDim2.new()
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.ZIndex = 302
    scroll.Parent = panel

    local layout = Instance.new("UIListLayout")
    layout.Padding = UDim.new(0, 2)
    layout.SortOrder = Enum.SortOrder.LayoutOrder
    layout.Parent = scroll

    local closeConn = nil
    local function close()
        if closeConn then
            closeConn:Disconnect()
            closeConn = nil
        end
        shade:Destroy()
    end

    closeConn = UserInputService.InputBegan:Connect(function(input)

        if input.KeyCode == Enum.KeyCode.Backspace then close() end
    end)

    task.spawn(function()
        while shade.Parent do
            task.wait(0.25)
            local main = window and window.main
            local hidden = window and window.hidden
            if hidden == true or (typeof(main) == "Instance" and not main.Visible) then
                close()
                return
            end
        end
    end)

    shade.AncestryChanged:Connect(function(_, parent)
        if not parent then
            if closeConn then
                closeConn:Disconnect()
                closeConn = nil
            end
        end
    end)
    shade.MouseButton1Click:Connect(close)
    panel.Active = true

    for index, label in ipairs(labels) do
        local row = Instance.new("TextButton")
        row.Size = UDim2.new(1, 0, 0, rowHeight - 2)
        row.BackgroundColor3 = label == currentLabel and Sorkhab.AccentSoft or Sorkhab.Surface3
        row.BorderSizePixel = 0
        row.Text = "  " .. label
        row.TextXAlignment = Enum.TextXAlignment.Left
        row.TextColor3 = label == currentLabel and Sorkhab.Accent or Sorkhab.TextSecondary
        row.TextSize = 13
        row.Font = Enum.Font.Gotham
        row.AutoButtonColor = false
        row.LayoutOrder = index
        row.ZIndex = 303
        row.Parent = scroll

        local rowCorner = Instance.new("UICorner")
        rowCorner.CornerRadius = UDim.new(0, 6)
        rowCorner.Parent = row

        row.MouseEnter:Connect(function()
            row.BackgroundColor3 = Sorkhab.SurfaceHover
        end)
        row.MouseLeave:Connect(function()
            row.BackgroundColor3 = label == currentLabel and Sorkhab.AccentSoft or Sorkhab.Surface3
        end)
        row.MouseButton1Click:Connect(function()

            close()

            local ok, err = pcall(onPick, label)
            if not ok then
                pcall(function()
                    local d = getgenv().ParsaDump
                    if d then
                        d.recordError("ui",
                            ("dropdown pick %q failed: %s"):format(
                                tostring(label), tostring(err)))
                    end
                end)
            end
        end)
    end
end

function Groupbox:AddDropdown(id, config)
    local rawValues = config.Values or {}
    local labels, lookup = {}, {}
    for _, value in ipairs(rawValues) do
        local label = typeof(value) == "Instance" and value.Name or tostring(value)
        table.insert(labels, label)
        lookup[label] = value
    end
    local default = config.Default
    if type(default) == "number" then default = rawValues[default] end
    local defaultLabel = typeof(default) == "Instance" and default.Name
        or tostring(default or labels[1] or "")

    local state = createState(Options, id, lookup[defaultLabel] or default, self.tab)
    state.Labels = labels
    state.Lookup = lookup

    local currentLabel = defaultLabel
    local valueLabel = nil

    local button
    button = self:AddButton({
        Text = config.Text or id,
        Variant = "ghost",
        Callback = function()

            pcall(function()
                local d = getgenv().ParsaDump
                if d then d.recordError("ui", ("dropdown %q opened"):format(tostring(id))) end
            end)
            pcall(openDropdownPopup, button, labels, currentLabel, function(picked)
                currentLabel = picked
                state:Set(lookup[picked] or picked, false)
                if valueLabel then
                    valueLabel.Text = picked
                end
            end)
        end,
    })

    pcall(function()
        local d = getgenv().ParsaDump
        if d then
            d.recordError("ui",
                ("dropdown %q built: button=%s main=%s"):format(
                    tostring(id), typeof(button),
                    typeof(button) == "table" and typeof(button.main) or "n/a"))
        end
    end)

    pcall(function()
        local frame = button.main
        if typeof(frame) ~= "Instance" then return end
        valueLabel = Instance.new("TextLabel")
        valueLabel.Size = UDim2.fromOffset(150, 16)
        valueLabel.Position = UDim2.new(1, -20, 0.5, 0)
        valueLabel.AnchorPoint = Vector2.new(1, 0.5)
        valueLabel.BackgroundTransparency = 1
        valueLabel.Text = currentLabel
        valueLabel.TextColor3 = Sorkhab.TextMuted
        valueLabel.TextSize = 13
        valueLabel.Font = Enum.Font.Gotham
        valueLabel.TextXAlignment = Enum.TextXAlignment.Right
        valueLabel.TextTruncate = Enum.TextTruncate.AtEnd
        valueLabel.ZIndex = 3
        valueLabel.Parent = frame
    end)

    state.Control = {
        Set = function(_, label)
            local value = lookup[label]
            if value ~= nil then
                currentLabel = label
                state:Set(value, false)
                if valueLabel then
                    valueLabel.Text = label
                end
            end
        end,
    }

    return state
end

function Groupbox:AddLabel(text)
    local box = self
    if text then

        box.group:CreateSection({ name = text })
    end
    return {
        AddColorPicker = function(_, id, config)
            local state = createState(Options, id, config.Default, box.tab)
            state.Control = box.tab:CreateColorPicker({
                name = config.Title or id,
                color = state.Value,
                flag = id,
                callback = function(value) state:Set(value, false) end,
            })
            return state
        end,
    }
end

function Groupbox:AddDivider()

    return nil
end

local ButtonVariants = {

    primary = {
        Background      = Sorkhab.AccentBase,
        BackgroundHover = Color3.fromRGB(0, 93, 93),
        Text            = Sorkhab.TextOnAccent,
    },

    secondary = {
        Background      = Color3.fromRGB(76, 76, 76),
        BackgroundHover = Color3.fromRGB(51, 51, 51),
        Text            = Sorkhab.TextOnAccent,
    },

    tertiary = {
        Background      = nil,
        BackgroundHover = Color3.fromRGB(38, 38, 38),
        Text            = Sorkhab.TextSecondary,
        Stroke          = Color3.fromRGB(102, 102, 102),
        StrokeHover     = Color3.fromRGB(76, 76, 76),
    },

    ghost = {
        Background      = nil,
        BackgroundHover = Color3.fromRGB(38, 38, 38),
        Text            = Sorkhab.TextSecondary,
    },

    ["primary-danger"] = {
        Background      = Color3.fromRGB(171, 24, 26),
        BackgroundHover = Color3.fromRGB(193, 27, 29),
        Text            = Sorkhab.TextOnAccent,
    },

    ["tertiary-danger"] = {
        Background      = nil,
        BackgroundHover = Color3.fromRGB(38, 38, 38),
        Text            = Sorkhab.ErrorText,
        Stroke          = Sorkhab.Error,
        StrokeHover     = Sorkhab.ErrorText,
    },
    ["ghost-danger"] = {
        Background      = nil,
        BackgroundHover = Color3.fromRGB(38, 38, 38),
        Text            = Sorkhab.ErrorText,
    },
}

local WHITE_SEQUENCE = ColorSequence.new(Color3.new(1, 1, 1))

local function neutraliseGradient(frame)
    for _, child in ipairs(frame:GetChildren()) do
        if child:IsA("UIGradient") then
            child.Enabled = true
            child.Color = WHITE_SEQUENCE
        end
    end
end

local function paintButton(button, variantName)
    local variant = ButtonVariants[variantName]
    if not variant or typeof(button) ~= "table" then return end
    local frame = button.main
    if typeof(frame) ~= "Instance" then return end

    neutraliseGradient(frame)

    local overlay = button.hoverOverlay
    if typeof(overlay) == "Instance" then
        overlay.BackgroundTransparency = 1
        overlay.Visible = false
    end

    for _, child in ipairs(frame:GetDescendants()) do
        if child:IsA("UIGradient") then
            child.Color = ColorSequence.new(Color3.new(1, 1, 1))
        end
    end

    local function setFill(color)
        frame.BackgroundColor3 = color or Sorkhab.Surface2
        frame.BackgroundTransparency = 0
    end

    setFill(variant.Background)

    local stroke = button.stroke
    if typeof(stroke) == "Instance" and stroke:IsA("UIStroke") then
        if variant.Stroke then
            stroke.Color = variant.Stroke
            stroke.Thickness = 1
            stroke.Transparency = 0
        else
            stroke.Transparency = 1
        end
    end

    local title = button.title
    if typeof(title) == "Instance" and title:IsA("TextLabel") then
        title.TextColor3 = variant.Text
    end

    if typeof(button.iconLabel) == "Instance" then
        button.iconLabel.ImageColor3 = variant.Text
    end

    local hoverBackground = variant.BackgroundHover
    frame.MouseEnter:Connect(function()
        setFill(hoverBackground or variant.Background)
        if typeof(stroke) == "Instance" and stroke:IsA("UIStroke") then
            stroke.Transparency = variant.Stroke and 0 or 1
            if variant.StrokeHover then stroke.Color = variant.StrokeHover end
        end
        if typeof(title) == "Instance" then title.TextColor3 = variant.Text end
        if typeof(overlay) == "Instance" then overlay.BackgroundTransparency = 1 end
    end)
    frame.MouseLeave:Connect(function()
        setFill(variant.Background)
        if typeof(stroke) == "Instance" and stroke:IsA("UIStroke") then
            stroke.Transparency = variant.Stroke and 0 or 1
            if variant.Stroke then stroke.Color = variant.Stroke end
        end
        if typeof(title) == "Instance" then title.TextColor3 = variant.Text end
        if typeof(overlay) == "Instance" then overlay.BackgroundTransparency = 1 end
    end)
end

function Groupbox:AddButton(config)
    local button = self.group:CreateButton({
        name = config.Text or config.Name,
        description = config.Description,
        icon = config.Icon,
        callback = config.Callback,
    })

    local variant = config.Variant or "ghost"
    pcall(paintButton, button, variant)

    table.insert(ToggleRepaints, function()
        paintButton(button, variant)
    end)
    return button
end

function Groupbox:AddDependencyBox()
    return self
end

function Groupbox:SetupDependencies()
end

local Tab: {[string]: any} = {}
Tab.__index = Tab

local function tightenSection(section)
    if typeof(section) ~= "table" then return end

    local main = section.main
    if typeof(main) == "Instance" then
        main.Size = UDim2.new(1, -40, 0, 26)
        for _, child in ipairs(main:GetChildren()) do
            if child:IsA("UIPadding") then
                child.PaddingTop = UDim.new(0, 14)
            end
        end
    end

    local title = section.title
    if typeof(title) == "Instance" and title:IsA("TextLabel") then
        title.TextSize = 12
        title.Font = Enum.Font.GothamMedium
        title.TextColor3 = Sorkhab.TextSecondary

        title:GetPropertyChangedSignal("TextTransparency"):Connect(function()
            if title.TextTransparency > 0 then
                title.TextTransparency = 0
            end
        end)
        title.TextTransparency = 0
    end
end

function Tab:AddGroupbox(title, side)
    local column = side == "right" and self.right or self.left
    local section = column:CreateSection({ name = title })
    pcall(tightenSection, section)
    return setmetatable({ tab = self.tab, group = column }, Groupbox)
end

function Tab:AddLeftGroupbox(title)
    return self:AddGroupbox(title, "left")
end

function Tab:AddRightGroupbox(title)
    return self:AddGroupbox(title, "right")
end

local Window: {[string]: any} = {}

local SorkhabIcon = {
    Slate     = Color3.fromRGB(52, 68, 86),
    Accent    = Color3.fromRGB(0, 186, 186),
    Highlight = Color3.fromRGB(191, 238, 238),
}

local function tintTabIcon(tab, icon)
    local iconLabel = tab.topbarItemIcon
    if typeof(iconLabel) ~= "Instance" or not iconLabel:IsA("ImageLabel") then
        return
    end

    if SorkhabIconIds and icon then
        for _, id in pairs(SorkhabIconIds) do
            if id == icon then
                return
            end
        end
    end
    iconLabel.ImageColor3 = SorkhabIcon.Slate
end

function Window:AddTab(name, icon)
    local tab = window:CreateTab({ name = name, icon = icon })
    pcall(tintTabIcon, tab, icon)
    local grid = tab:CreateGroup()
    return setmetatable({
        tab = tab,
        left = grid:CreateGroup({ direction = "column" }),
        right = grid:CreateGroup({ direction = "column" }),
    }, Tab)
end

local Library: {[string]: any} = {}
function Library:Notify(data)
    window:Notify({ title = data.Title, content = data.Description, duration = data.Time })
end

local DUMP_FOLDER = "parsa_dumps"

local Dump = {
    remotes = {},
    order = {},
    errors = {},
    started = os.time(),

    capturing = false,
    maxSamples = 4,
}

getgenv().ParsaDump = Dump

local function describe(value, depth)
    depth = depth or 0
    local kind = typeof(value)

    if kind == "Instance" then
        local ok, full = pcall(function() return value:GetFullName() end)
        return ("<%s %s>"):format(value.ClassName, ok and full or value.Name)
    elseif kind == "Vector3" then
        return ("Vector3(%.1f, %.1f, %.1f)"):format(value.X, value.Y, value.Z)
    elseif kind == "CFrame" then
        local p = value.Position
        return ("CFrame(%.1f, %.1f, %.1f)"):format(p.X, p.Y, p.Z)
    elseif kind == "table" then
        if depth >= 4 then return "{...}" end
        local parts, count = {}, 0
        for key, inner in pairs(value) do
            count += 1
            if count > 16 then
                table.insert(parts, "...")
                break
            end
            table.insert(parts, ("%s = %s"):format(tostring(key), describe(inner, depth + 1)))
        end
        if count == 0 then return "{}" end
        return "{ " .. table.concat(parts, ", ") .. " }"
    elseif kind == "string" then
        return ("%q"):format(value)
    end
    return tostring(value)
end
Dump.describe = describe

local remoteByInstance: {[any]: any} = {}

function Dump.recordRemote(remote, method, args)
    if not Dump.capturing then return end

    local perMethod = remoteByInstance[remote]
    if not perMethod then
        perMethod = {}
        remoteByInstance[remote] = perMethod
    end

    local entry = perMethod[method]
    if not entry then

        local ok, key = pcall(function()
            return ("%s | %s | %s"):format(remote.ClassName, remote:GetFullName(), method)
        end)
        if not ok then return end

        entry = { key = key, count = 0, samples = {} }
        perMethod[method] = entry
        Dump.remotes[key] = entry
        table.insert(Dump.order, key)
    end

    entry.count += 1

    if #entry.samples >= Dump.maxSamples then return end

    entry.pending = entry.pending or {}
    table.insert(entry.pending, args)
    table.insert(entry.samples, true)

    if typeof(args[1]) == "buffer" then
        entry.raw = entry.raw or {}
        if #entry.raw < 2 then
            table.insert(entry.raw, { buffer = args[1], refs = args[2] })
        end
    end
end

function Dump.recordError(source, message, trace)
    table.insert(Dump.errors, {
        at = os.date("%H:%M:%S"),
        source = tostring(source),
        message = tostring(message),
        trace = trace and tostring(trace) or nil,
    })
end

Dump.engineRepeats = {}

pcall(function()
    game:GetService("LogService").MessageOut:Connect(function(message, messageType)
        if messageType ~= Enum.MessageType.MessageError
            and messageType ~= Enum.MessageType.MessageWarning then
            return
        end
        local seen = Dump.engineRepeats
        local entry = seen[message]
        if entry then
            entry.count += 1
            return
        end
        seen[message] = { count = 1 }
        Dump.recordError("engine", message)
    end)
end)

local INTERESTING_KEYS = {
    "shoot", "Shoot", "fire", "Fire", "reload", "Reload",
    "Rounds", "Ammo", "FireRate", "Damage", "Recoil", "Spread",
    "GetCharacterModel", "ApplySkinTextures", "SkinHandler",
    "Inventory", "ShootWeapon", "CurrentEquipped", "getCurrentEquipped",
    "Equip", "Unequip", "Hitbox", "Health", "Knife", "Penetration",
    "Capacity", "Automatic", "WalkSpeed", "Range",
}

function Dump.scanGame()
    local found, order = {}, {}
    local ok = pcall(function()
        for _, obj in next, getgc(true) do
            if type(obj) == "table" then
                local hits = {}
                for _, key in ipairs(INTERESTING_KEYS) do
                    local value = rawget(obj, key)
                    if value ~= nil then
                        table.insert(hits, ("%s:%s"):format(key, typeof(value)))
                    end
                end
                if #hits >= 2 then
                    local signature = table.concat(hits, " ")
                    if not found[signature] then
                        local fields = {}
                        for key, value in pairs(obj) do
                            if #fields < 60 then
                                local rendered = typeof(value)

                                if rendered == "number" or rendered == "boolean"
                                    or rendered == "string" then
                                    rendered = ("%s = %s"):format(rendered, tostring(value))
                                end
                                table.insert(fields, ("%s : %s"):format(tostring(key), rendered))
                            end
                        end
                        table.sort(fields)
                        found[signature] = { count = 0, fields = fields }
                        table.insert(order, signature)
                    end
                    found[signature].count += 1
                end
            end
        end
    end)
    return ok, found, order
end

local function describeTree(root, maxDepth, maxNodes)
    local lines, nodes = {}, 0
    local function walk(instance, depth, prefix)
        if depth > maxDepth or nodes >= maxNodes then return end
        local ok, children = pcall(function() return instance:GetChildren() end)
        if not ok then return end
        for _, child in ipairs(children) do
            if nodes >= maxNodes then
                table.insert(lines, prefix .. "... (truncated)")
                return
            end
            nodes += 1
            table.insert(lines, ("%s%s (%s)"):format(prefix, child.Name, child.ClassName))
            walk(child, depth + 1, prefix .. "  ")
        end
    end
    pcall(walk, root, 1, "  ")
    return lines
end

function Dump.scanModules()
    local results = {}
    if typeof(getloadedmodules) ~= "function" then
        return results, "getloadedmodules unavailable"
    end

    local ok, modules = pcall(getloadedmodules)
    if not ok then return results, "getloadedmodules failed" end

    for _, module in ipairs(modules) do
        local entry = { path = "?", fields = {} }
        pcall(function() entry.path = module:GetFullName() end)

        local gotIt, value = pcall(require, module)
        if gotIt and type(value) == "table" then
            local count = 0
            for key, inner in pairs(value) do
                count += 1
                if count > 50 then
                    table.insert(entry.fields, "...")
                    break
                end
                local kind = typeof(inner)
                if kind == "number" or kind == "boolean" or kind == "string" then
                    kind = ("%s = %s"):format(kind, tostring(inner))
                end
                table.insert(entry.fields, ("%s : %s"):format(tostring(key), kind))
            end
            table.sort(entry.fields)
        elseif gotIt then
            entry.fields = { ("<returns %s>"):format(typeof(value)) }
        else
            entry.fields = { "<require failed>" }
        end

        if #entry.fields > 0 then
            table.insert(results, entry)
        end
    end

    return results
end

function Dump.scanFunctions()
    local results = {}
    if typeof(getgc) ~= "function" then return results end

    local getinfo = dbg.getinfo
    if not getinfo then return results end

    local seen = {}
    pcall(function()
        for _, obj in next, getgc(false) do
            if type(obj) == "function" and #results < 250 then
                local ok, info = pcall(getinfo, obj)
                if ok and type(info) == "table" and info.name and info.name ~= "" then
                    local key = ("%s|%s:%s"):format(
                        info.name, tostring(info.source), tostring(info.currentline))
                    if not seen[key] then
                        seen[key] = true
                        table.insert(results, ("%-34s %s"):format(
                            info.name, tostring(info.short_src or info.source)))
                    end
                end
            end
        end
    end)
    table.sort(results)
    return results
end

function Dump.findCodec()
    local rs = game:GetService("ReplicatedStorage")
    local ok, module = pcall(function()
        return rs.Database.Security.Network.BufferCodec
    end)
    if not ok or not module then return nil, "BufferCodec module not found" end

    local gotIt, codec = pcall(require, module)
    if not gotIt or type(codec) ~= "table" then
        return nil, "require(BufferCodec) failed"
    end
    if typeof(codec.Decode) ~= "function" then
        return nil, "codec has no Decode"
    end
    return codec
end

function Dump.decodeSamples()
    local out = {}
    local codec, err = Dump.findCodec()
    if not codec then
        table.insert(out, "  (" .. tostring(err) .. ")")
        return out
    end

    table.insert(out, "  codec: BufferCodec.Decode found")

    for _, key in ipairs(Dump.order) do
        local entry = Dump.remotes[key]
        if entry.raw and #entry.raw > 0 then
            table.insert(out, "")
            table.insert(out, "  " .. entry.key)
            for index, payload in ipairs(entry.raw) do
                if index > 2 then break end
                local decoded
                local okDecode = pcall(function()
                    decoded = codec.Decode(payload.buffer, payload.refs)
                end)
                if not okDecode then

                    okDecode = pcall(function()
                        decoded = codec.Decode(payload.buffer)
                    end)
                end
                if okDecode and decoded ~= nil then
                    table.insert(out, ("    decoded[%d] %s"):format(
                        index, describe(decoded)))
                else
                    table.insert(out, ("    decoded[%d] <decode failed>"):format(index))
                end
            end
        end
    end

    return out
end

local function buildReport()
    local lines = {}
    local function add(text) table.insert(lines, text) end

    add("Parsa dump - " .. os.date("%Y-%m-%d %H:%M:%S"))
    add(("game: %s   place: %d   job: %s"):format(
        tostring(game.Name), game.PlaceId, tostring(game.JobId)))
    add(("captured for %d seconds   capturing=%s"):format(
        os.time() - Dump.started, tostring(Dump.capturing)))
    add("")

    add("=== PANEL LOG ===")
    local panelLines = 0
    for _, err in ipairs(Dump.errors) do
        if err.source ~= "engine" then
            panelLines += 1
            add(("[%s] %s: %s"):format(err.at, err.source, err.message))
        end
    end
    if panelLines == 0 then
        add("(nothing logged -- no feature reported in, so either none were")
        add(" enabled or a module failed to load)")
    end

    add("")
    add("=== FRAME PROFILE ===")
    local profiler = getgenv().ParsaProfiler
    if not profiler or not profiler.enabled then
        add("  (off -- enable 'Profile frames' in Settings > Debug)")
    else

        local profileLines = profiler.report()
        if #profileLines == 0 then
            add("  (no samples yet)")
        end
        for _, line in ipairs(profileLines) do
            add("  " .. line)
        end

        local avgTotal, frames = profiler.summary()
        if avgTotal then
            add("")
            add(("  PANEL TOTAL  %.3fms per frame across %d frames"):format(avgTotal, frames))
            add(("  a 60fps frame is 16.7ms, so the panel costs %.1f%% of it"):format(
                (avgTotal / 16.7) * 100))
            add("  if the game still drops frames with this low, the cost is")
            add("  outside the panel -- the game itself or the executor.")
        end
    end

    add("")
    add("=== REMOTES CAPTURED ===")
    if #Dump.order == 0 then
        add("(nothing fired -- join a match and shoot, then Save dump)")
    end
    for _, key in ipairs(Dump.order) do
        local entry = Dump.remotes[key]
        add("")
        add(("%s   x%d"):format(entry.key, entry.count))

        for index, args in ipairs(entry.pending or {}) do
            add(("  -- sample %d"):format(index))
            local ok, rendered = pcall(function()
                local parts = {}
                for i = 1, math.max(#args, 1) do
                    table.insert(parts, ("    [%d] %s"):format(i, describe(args[i])))
                end
                return table.concat(parts, "\n")
            end)
            add(ok and rendered or "    <render failed>")
        end
    end

    add("")
    add("=== DECODED PACKETS ===")
    for _, line in ipairs(Dump.decodeSamples()) do
        add(line)
    end

    add("")
    add("=== REMOTE INSTANCES (whether fired or not) ===")
    local remoteCount = 0
    pcall(function()
        for _, descendant in ipairs(game:GetService("ReplicatedStorage"):GetDescendants()) do
            if descendant:IsA("RemoteEvent") or descendant:IsA("RemoteFunction")
                or descendant:IsA("UnreliableRemoteEvent") then
                remoteCount += 1
                if remoteCount <= 150 then
                    add(("  %-22s %s"):format(descendant.ClassName, descendant:GetFullName()))
                end
            end
        end
    end)
    add(("  (total: %d)"):format(remoteCount))

    add("")
    add("=== GAME OBJECTS (getgc) ===")
    local scanOk, found, order = Dump.scanGame()
    if not scanOk then
        add("(getgc unavailable)")
    elseif #order == 0 then
        add("(no matching objects)")
    end
    for _, signature in ipairs(order or {}) do
        local entry = found[signature]
        add("")
        add(("[%s]  x%d"):format(signature, entry.count))
        for _, field in ipairs(entry.fields) do
            add("    " .. field)
        end
    end

    add("")

    add("=== INPUT / GAMEPAD ===")
    pcall(function()
        local uis = game:GetService("UserInputService")
        add(("  GamepadEnabled     %s"):format(tostring(uis.GamepadEnabled)))
        add(("  KeyboardEnabled    %s"):format(tostring(uis.KeyboardEnabled)))
        add(("  MouseEnabled       %s"):format(tostring(uis.MouseEnabled)))
        add(("  MouseBehavior      %s"):format(tostring(uis.MouseBehavior)))
        add(("  MouseIconEnabled   %s"):format(tostring(uis.MouseIconEnabled)))

        local connected = uis:GetConnectedGamepads()
        add(("  connected pads     %d"):format(#connected))
        for _, pad in ipairs(connected) do
            add(("    %s enabled=%s"):format(tostring(pad),
                tostring(uis:GetGamepadConnected(pad))))
        end

        local gui = game:GetService("GuiService")
        add(("  SelectedObject     %s"):format(
            gui.SelectedObject and gui.SelectedObject:GetFullName() or "nil"))
        add(("  AutoSelectGuiEnabled %s"):format(tostring(gui.AutoSelectGuiEnabled)))

        local pads = game:GetService("UserInputService"):GetConnectedGamepads()
        if #pads > 0 and gui.AutoSelectGuiEnabled then
            add("  WARNING: a gamepad is connected AND gamepad GUI selection is")
            add("  on. Roblox will steal focus from the mouse -- single clicks")
            add("  land on selection instead of the button. Disconnect the")
            add("  controller, or turn off gamepad support in Roblox settings.")
        end
    end)
    add("")

    add("=== ROBLOX MENU ===")
    pcall(function()
        local gui = game:GetService("GuiService")
        local open = gui.MenuIsOpen
        add(("  MenuIsOpen  %s"):format(tostring(open)))
        if open then
            add("  The Roblox menu is OPEN. Nothing in the game is clickable")
            add("  until it is closed -- press Escape once to dismiss it.")
        end
    end)
    add("")

    add("=== GUI LAYERS ===")
    pcall(function()
        local roots = {}
        table.insert(roots, { name = "CoreGui", node = game:GetService("CoreGui") })
        local playerGui = Players.LocalPlayer
            and Players.LocalPlayer:FindFirstChildOfClass("PlayerGui")
        if playerGui then
            table.insert(roots, { name = "PlayerGui", node = playerGui })
        end
        if gethui then
            local ok, hidden = pcall(gethui)
            if ok and hidden then
                table.insert(roots, { name = "hidden", node = hidden })
            end
        end

        for _, root in ipairs(roots) do
            local ok, children = pcall(function() return root.node:GetChildren() end)
            if ok then
                for _, gui in ipairs(children) do
                    if gui:IsA("ScreenGui") then

                        local nav = "?"
                        pcall(function()
                            nav = tostring(gui.GuiNavigationEnabled)
                        end)
                        add(("  %-10s %-28s enabled=%-5s nav=%s")
                            :format(root.name, gui.Name,
                                tostring(gui.Enabled), nav))

                        for _, d in ipairs(gui:GetDescendants()) do
                            local interactive = d:IsA("TextButton")
                                or d:IsA("ImageButton")
                                or (d:IsA("Frame") and d.Active)
                            if interactive and d.Visible then
                                local size = d.AbsoluteSize
                                if size.X > 400 and size.Y > 400 then
                                    add(("      BLOCKER %s (%dx%d) z=%d bgTrans=%.2f")
                                        :format(d.Name, size.X, size.Y, d.ZIndex,
                                            d:IsA("GuiObject") and d.BackgroundTransparency or 0))
                                end
                            end
                        end
                    end
                end
            end
        end
    end)
    add("")

    add("=== PLAYERS / TEAMS ===")
    pcall(function()
        local localPlayer = game:GetService("Players").LocalPlayer
        for _, player in ipairs(game:GetService("Players"):GetPlayers()) do
            local teamObject = player.Team and player.Team.Name or "nil"
            local character = player.Character
            local parentName = character and character.Parent
                and character.Parent.Name or "nil"
            local attribute = character and character:GetAttribute("Team") or "nil"
            local dead = character and tostring(character:GetAttribute("Dead")) or "?"

            local marked = "no"
            if character then
                for _, child in ipairs(character:GetChildren()) do
                    if child:IsA("Highlight") and child.Name ~= "ParsaChams" then
                        marked = child.Name
                        break
                    end
                end
            end

            add(("  %-20s %s  player.Team=%-8s parent=%-12s attr=%-8s Dead=%-5s mark=%s")
                :format(player.Name,
                    player == localPlayer and "(you)" or "     ",
                    tostring(teamObject), parentName, tostring(attribute),
                    dead, marked))
        end
    end)
    add("")

    add("=== WORKSPACE CHARACTERS ===")
    local charRoot = game:GetService("Workspace"):FindFirstChild("Characters")
    if not charRoot then
        add("  Workspace.Characters MISSING -- every team lookup returns nil,")
        add("  so the ESP team filter cannot tell friend from enemy.")
        for _, child in ipairs(game:GetService("Workspace"):GetChildren()) do
            if child:IsA("Folder") or child:IsA("Model") then
                add(("  workspace child: %s (%s)"):format(child.Name, child.ClassName))
            end
        end
    else
        for _, line in ipairs(describeTree(charRoot, 3, 300)) do
            add("  " .. line)
        end
    end

    add("")
    add("=== REPLICATEDSTORAGE TREE ===")
    for _, line in ipairs(describeTree(game:GetService("ReplicatedStorage"), 5, 900)) do
        add(line)
    end

    add("")
    add("=== VIEWMODEL (CurrentCamera) ===")

    pcall(function()
        local camera = workspace.CurrentCamera
        if camera then
            for _, line in ipairs(describeTree(camera, 4, 200)) do
                add(line)
            end
        else
            add("  (no camera)")
        end
    end)

    add("")
    add("=== PLAYER CHARACTER ===")
    pcall(function()
        local character = LocalPlayer and LocalPlayer.Character
        if character then
            for _, line in ipairs(describeTree(character, 3, 120)) do
                add(line)
            end
        else
            add("  (no character -- dead or spectating)")
        end
    end)

    add("")
    add("=== LOADED MODULES (client API surface) ===")
    local modules, moduleErr = Dump.scanModules()
    if moduleErr then
        add("  (" .. moduleErr .. ")")
    end
    add(("  (%d modules)"):format(#modules))
    for _, entry in ipairs(modules) do
        add("")
        add("  " .. entry.path)
        for _, field in ipairs(entry.fields) do
            add("      " .. field)
        end
    end

    add("")
    add("=== NAMED FUNCTIONS IN MEMORY ===")
    local functions = Dump.scanFunctions()
    add(("  (%d named)"):format(#functions))
    for _, line in ipairs(functions) do
        add("  " .. line)
    end

    add("")
    add("=== GLOBALS AVAILABLE ===")
    for _, name in ipairs({
        "hookfunction", "hookmetamethod", "getrawmetatable", "setreadonly",
        "newcclosure", "checkcaller", "getgc", "getgenv", "getupvalue",
        "getsenv", "getconnections", "firesignal", "getcallbackvalue",
        "writefile", "readfile", "isfolder", "makefolder", "listfiles",
        "getcustomasset", "request", "setclipboard", "getcallingscript",
        "getnamecallmethod", "islclosure", "getloadedmodules", "require",
    }) do
        local exists = false
        pcall(function()
            exists = (rawget(getfenv(), name) ~= nil) or (getgenv()[name] ~= nil)
        end)
        add(("  %-22s %s"):format(name, exists and "yes" or "NO"))
    end

    add("")
    add(("=== ERRORS (%d) ==="):format(#Dump.errors))
    if #Dump.errors == 0 then
        add("(none)")
    end

    local repeats = Dump.engineRepeats or {}
    local noisiest, noisiestCount = nil, 0
    for message, entry in pairs(repeats) do
        if entry.count > noisiestCount then
            noisiest, noisiestCount = message, entry.count
        end
    end
    if noisiestCount > 50 then
        add(("NOISIEST: fired %d times -- %s"):format(noisiestCount, noisiest))
        add("  A line repeating this often is a broken loop somewhere. If the")
        add("  script name is not this panel, it is another script's bug.")
        add("")
    end

    for _, err in ipairs(Dump.errors) do
        local entry = repeats[err.message]
        local times = entry and entry.count or 1
        if times > 1 then
            add(("[%s] %s: (x%d) %s"):format(err.at, err.source, times, err.message))
        else
            add(("[%s] %s: %s"):format(err.at, err.source, err.message))
        end
        if err.trace then add("  " .. err.trace) end
    end

    return table.concat(lines, "\n")
end

function Dump.save()
    if typeof(writefile) ~= "function" then
        return false, "writefile is not available"
    end

    local ok, report = pcall(buildReport)
    if not ok then
        return false, "report failed: " .. tostring(report)
    end

    local name = ("%s/dump_%s.txt"):format(DUMP_FOLDER, os.date("%Y%m%d_%H%M%S"))
    local wrote = pcall(function()
        if typeof(makefolder) == "function" and typeof(isfolder) == "function" then
            if not isfolder(DUMP_FOLDER) then makefolder(DUMP_FOLDER) end
        end
        writefile(name, report)
    end)

    if not wrote then
        local flat = ("parsa_dump_%s.txt"):format(os.date("%Y%m%d_%H%M%S"))
        local retry, err = pcall(writefile, flat, report)
        if retry then return true, flat end
        return false, tostring(err)
    end

    return true, ("%s (%d remotes, %d errors)"):format(name, #Dump.order, #Dump.errors)
end

local Profiler = { sections = {}, order = {}, enabled = false }
getgenv().ParsaProfiler = Profiler

function Profiler.begin(name)
    if not Profiler.enabled then return nil end
    local entry = Profiler.sections[name]
    if not entry then
        entry = { name = name, total = 0, calls = 0, worst = 0 }
        Profiler.sections[name] = entry
        table.insert(Profiler.order, name)
    end
    return { entry = entry, started = os.clock() }
end

function Profiler.finish(token)
    if not token then return end
    local elapsed = os.clock() - token.started
    local entry = token.entry
    entry.total += elapsed
    entry.calls += 1
    if elapsed > entry.worst then
        entry.worst = elapsed
    end
end

function Profiler.summary()
    local total = 0
    local frames = 0
    for _, entry in pairs(Profiler.sections) do
        total += entry.total
        if entry.calls > frames then
            frames = entry.calls
        end
    end
    if frames == 0 then return nil end
    return (total / frames) * 1000, frames
end

Profiler.counters = {}

function Profiler.count(name, n)
    if not Profiler.enabled then return end
    Profiler.counters[name] = (Profiler.counters[name] or 0) + (n or 1)
end

Profiler.frames = { count = 0, total = 0, worst = 0, last = nil, buckets = {} }

function Profiler.tickFrame()

    if not Profiler.enabled then return end
    local now = os.clock()
    local f = Profiler.frames
    if f.last then
        local dt = now - f.last
        f.count += 1
        f.total += dt
        if dt > f.worst then f.worst = dt end

        local ms = dt * 1000
        local bucket = ms < 8 and "<8ms (120+)"
            or ms < 17 and "8-17ms (60-120)"
            or ms < 34 and "17-34ms (30-60)"
            or ms < 67 and "34-67ms (15-30)"
            or ">67ms (<15)"
        f.buckets[bucket] = (f.buckets[bucket] or 0) + 1
    end
    f.last = now
end

function Profiler.report()
    local lines = {}
    for _, name in ipairs(Profiler.order) do
        local entry = Profiler.sections[name]
        if entry.calls > 0 then
            local avgMs = (entry.total / entry.calls) * 1000

            table.insert(lines, ("%-28s avg %.3fms  worst %.3fms  calls %d")
                :format(name, avgMs, entry.worst * 1000, entry.calls))
        end
    end

    local f = Profiler.frames
    local frames = f.count > 0 and f.count or nil
    if frames then
        table.insert(lines, "")
        table.insert(lines, "-- per frame (total time / frames observed) --")
        local ranked = {}
        for _, name in ipairs(Profiler.order) do
            local entry = Profiler.sections[name]
            if entry.calls > 0 then
                table.insert(ranked, {
                    name = name,
                    perFrame = (entry.total / frames) * 1000,
                    perFrameCalls = entry.calls / frames,
                })
            end
        end
        table.sort(ranked, function(a, b) return a.perFrame > b.perFrame end)
        local panelTotal = 0
        for _, r in ipairs(ranked) do
            panelTotal += r.perFrame
            table.insert(lines, ("%-28s %.3fms/frame  (%.1f calls/frame)")
                :format(r.name, r.perFrame, r.perFrameCalls))
        end

        local avgFrameMs = (f.total / frames) * 1000
        local fps = avgFrameMs > 0 and (1000 / avgFrameMs) or 0
        table.insert(lines, "")
        table.insert(lines, "-- frames --")
        table.insert(lines, ("observed          %d"):format(frames))
        table.insert(lines, ("average           %.2fms (%.0f fps)"):format(avgFrameMs, fps))
        table.insert(lines, ("worst             %.2fms"):format(f.worst * 1000))
        for _, b in ipairs({ "<8ms (120+)", "8-17ms (60-120)", "17-34ms (30-60)",
                             "34-67ms (15-30)", ">67ms (<15)" }) do
            local n = f.buckets[b]
            if n then
                table.insert(lines, ("  %-18s %5d  (%.0f%%)")
                    :format(b, n, n / frames * 100))
            end
        end

        table.insert(lines, "")
        table.insert(lines, "-- verdict --")
        table.insert(lines, ("panel costs       %.2fms of the %.2fms frame (%.0f%%)")
            :format(panelTotal, avgFrameMs, avgFrameMs > 0 and panelTotal / avgFrameMs * 100 or 0))
        if avgFrameMs > 20 and panelTotal < avgFrameMs * 0.25 then
            table.insert(lines, "LOW FPS IS NOT THE PANEL: frames are slow but the panel is a")
            table.insert(lines, "small share of them. Cost is the game, the executor, or drawing.")
        elseif panelTotal >= avgFrameMs * 0.25 then
            table.insert(lines, "PANEL IS A MAJOR COST. Heaviest section is first in the list above.")
        else
            table.insert(lines, "Panel cost is minor and frames are healthy.")
        end
    end

    if next(Profiler.counters) then
        table.insert(lines, "")
        table.insert(lines, "-- counters (per frame) --")
        local names = {}
        for name in pairs(Profiler.counters) do table.insert(names, name) end
        table.sort(names)
        for _, name in ipairs(names) do
            local total = Profiler.counters[name]
            if frames then
                table.insert(lines, ("%-28s %.1f/frame  (%d total)")
                    :format(name, total / frames, total))
            else
                table.insert(lines, ("%-28s %d total"):format(name, total))
            end
        end
    end

    return lines
end

function Profiler.reset()
    for _, entry in pairs(Profiler.sections) do
        entry.total, entry.calls, entry.worst = 0, 0, 0
    end
    table.clear(Profiler.counters)
    Profiler.frames = { count = 0, total = 0, worst = 0, last = nil, buckets = {} }
end

pcall(function() Dump.recordError("load", "03-tabs: start") end)

local Tabs = {
    Combat = Window:AddTab("Combat", Icons.Combat),
    Visuals = Window:AddTab("Visuals", Icons.Visuals),
    Weapons = Window:AddTab("Weapons", Icons.Weapons),
    StyleChanger = Window:AddTab("Skins", Icons.Skins),
    Settings = Window:AddTab("Settings", Icons.Settings),
}

local ConfigBox = Tabs.Settings:AddLeftGroupbox("Configuration")

ConfigBox:AddButton({
    Text = "Save config",
    Variant = "tertiary",
    Callback = function()
        local ok = false
        pcall(function()
            ok = window:Save() ~= false
        end)
        Library:Notify({
            Title = ok and "Config saved" or "Save failed",
            Description = ok and "" or "Could not write the file.",
            Time = 4,
        })
    end,
})

ConfigBox:AddButton({
    Text = "Load config",
    Variant = "tertiary",
    Callback = function()
        local ok = false
        pcall(function()
            ok = window:Load() ~= false
        end)
        Library:Notify({
            Title = ok and "Config loaded" or "Load failed",
            Description = ok and "" or "No saved config found.",
            Time = 4,
        })
    end,
})

pcall(function() Dump.recordError("load", "03-tabs: end") end)

pcall(function() Dump.recordError("load", "03a-debug-ui: start") end)

local DebugBox = Tabs.Settings:AddRightGroupbox("Debug")

DebugBox:AddToggle("CaptureRemotes", {
    Text = "Capture remotes",
    Default = false,
})

Toggles.CaptureRemotes:OnChanged(function(value)
    Dump.capturing = value
    if value then
        Dump.started = os.time()
    end
end)

DebugBox:AddToggle("ProfileFrames", {
    Text = "Profile frames",
    Default = false,
})

Toggles.ProfileFrames:OnChanged(function(value)
    ParsaProfiler.enabled = value
    if value then
        ParsaProfiler.reset()
    end
end)

DebugBox:AddButton({
    Text = "Save dump",
    Variant = "tertiary",
    Callback = function()
        local ok, result = Dump.save()
        Library:Notify({
            Title = ok and "Dump saved" or "Dump failed",
            Description = tostring(result),
            Time = 8,
        })
    end,
})

DebugBox:AddButton({
    Text = "Clear capture",
    Variant = "ghost",
    Callback = function()
        Dump.remotes = {}
        Dump.order = {}
        Dump.errors = {}
        Dump.started = os.time()
        Library:Notify({ Title = "Capture cleared", Description = "", Time = 3 })
    end,
})

DebugBox:AddButton({
    Text = "What is under cursor",
    Variant = "ghost",
    Callback = function()
        task.spawn(function()
            for remaining = 3, 1, -1 do
                Library:Notify({
                    Title = ("Point at it -- %ds"):format(remaining),
                    Description = "Hover the thing you cannot click",
                    Time = 1,
                })
                task.wait(1)
            end

            local hits = {}
            pcall(function()
                local uis = game:GetService("UserInputService")
                local position = uis:GetMouseLocation()

                for _, root in ipairs({
                    game:GetService("CoreGui"),
                    LocalPlayer:FindFirstChildOfClass("PlayerGui"),
                }) do
                    if root then
                        for _, gui in ipairs(root:GetChildren()) do
                            if gui:IsA("ScreenGui") and gui.Enabled then
                                for _, d in ipairs(gui:GetDescendants()) do
                                    local interactive = d:IsA("TextButton")
                                        or d:IsA("ImageButton")
                                        or (d:IsA("Frame") and d.Active)
                                    if interactive and d.Visible then
                                        local topLeft = d.AbsolutePosition
                                        local size = d.AbsoluteSize

                                        local x, y = position.X, position.Y - 36
                                        if x >= topLeft.X and x <= topLeft.X + size.X
                                            and y >= topLeft.Y and y <= topLeft.Y + size.Y then
                                            table.insert(hits, {
                                                gui = gui.Name,
                                                name = d:GetFullName(),
                                                z = d.ZIndex,
                                            })
                                        end
                                    end
                                end
                            end
                        end
                    end
                end
            end)

            table.sort(hits, function(a, b) return a.z > b.z end)

            print("---- under the cursor, topmost first ----")
            if #hits == 0 then
                print("  nothing interactive is under the cursor")
            end
            for index, hit in ipairs(hits) do
                if index > 8 then break end
                print(("  z=%-4d [%s] %s"):format(hit.z, hit.gui, hit.name))
            end

            Library:Notify({
                Title = ("%d element(s) under cursor"):format(#hits),
                Description = "See console -- topmost is first",
                Time = 8,
            })
        end)
    end,
})

DebugBox:AddButton({
    Text = "Find blockers",
    Variant = "ghost",
    Callback = function()
        local lines = {}
        local blockers = 0

        local function scan(root, label)
            for _, gui in ipairs(root:GetChildren()) do
                if gui:IsA("ScreenGui") then
                    local enabled = gui.Enabled and "on " or "off"
                    local big = 0
                    for _, d in ipairs(gui:GetDescendants()) do

                        local interactive = d:IsA("TextButton")
                            or d:IsA("ImageButton")
                            or (d:IsA("Frame") and d.Active)
                        if interactive and d.Visible then
                            local size = d.AbsoluteSize
                            if size.X > 400 and size.Y > 400 then
                                big += 1
                                blockers += 1
                                table.insert(lines, ("  BLOCKER %s > %s (%dx%d) z=%d")
                                    :format(gui.Name, d.Name,
                                        size.X, size.Y, d.ZIndex))
                            end
                        end
                    end
                    table.insert(lines, ("%s [%s] %s  big=%d")
                        :format(label, enabled, gui.Name, big))
                end
            end
        end

        pcall(function() scan(game:GetService("CoreGui"), "CoreGui") end)
        pcall(function()
            scan(LocalPlayer:FindFirstChildOfClass("PlayerGui"), "PlayerGui")
        end)
        pcall(function()
            if gethui then scan(gethui(), "hidden") end
        end)

        print("---- click blockers ----")
        for _, line in ipairs(lines) do print(line) end
        print(("---- %d blocker(s) ----"):format(blockers))

        Library:Notify({
            Title = blockers > 0
                and ("%d click blocker(s)"):format(blockers)
                or "No blockers found",
            Description = "See console for the list",
            Time = 6,
        })
    end,
})

pcall(function() Dump.recordError("load", "03a-debug-ui: end") end)

pcall(function() Dump.recordError("load", "04-skins: start") end)

local SkinControlsBox = Tabs.StyleChanger:AddLeftGroupbox("Skins")
local SkinsBox = SkinControlsBox
local CustomLoadoutBox = Tabs.StyleChanger:AddRightGroupbox("Loadout")
local Skins2Box = CustomLoadoutBox

SkinControlsBox:AddToggle("SkinChanger", {
    Text = "Skins",
    Default = false,
})

CustomLoadoutBox:AddToggle("CustomKnife", {
    Text = "Knife",
    Default = false,
})

CustomLoadoutBox:AddDropdown("CustomKnifeModel", {
    Text = "Model",
    Values = {"Butterfly Knife", "Karambit", "M9 Bayonet", "Flip Knife", "Gut Knife"},
    Default = "Butterfly Knife",
    Multi = false,
})

CustomLoadoutBox:AddButton({
    Text = "Next model",
    Variant = "ghost",
    Callback = function()
        local option = Options.CustomKnifeModel
        if not option then return end

        local labels = option.Labels
        if type(labels) ~= "table" or #labels == 0 then return end

        local current = tostring(option.Value)
        local index = 1
        for position, label in ipairs(labels) do
            if label == current then
                index = position
                break
            end
        end

        local nextLabel = labels[index % #labels + 1]

        local applied = false
        if option.Control and typeof(option.Control.Set) == "function" then
            applied = pcall(function() option.Control:Set(nextLabel) end)
        end
        if not applied then
            option:Set(nextLabel, false)
        end

        pcall(function()
            Library:Notify({
                Title = "Knife: " .. nextLabel,
                Time = 3,
            })
        end)
    end,
})

CustomLoadoutBox:AddToggle("CustomGloves", {
    Text = "Gloves",
    Default = false,
})

local ApplySkinTextures = nil

local function getFunctionName(fn)

    local getinfo = dbg.getinfo
    if not getinfo then return nil end
    local ok, info = pcall(getinfo, fn)
    return ok and type(info) == "table" and info.name or nil
end

local function getUpvalue(fn, index)
    local getupvalue = dbg.getupvalue
    if not getupvalue then return nil end
    local ok, value = pcall(getupvalue, fn, index)
    return ok and value or nil
end

for _, obj in next, getgc() do
    if type(obj) == "function" and getFunctionName(obj) == "ApplySkinTextures" then
        ApplySkinTextures = obj
        break
    end
end

if not ApplySkinTextures and Toggles.SkinChanger then
    Toggles.SkinChanger:Set(false, true)
end

local function getCurrentWeapon()
    local currentCamera = Workspace.CurrentCamera
    if not currentCamera then return nil end

    for _, child in ipairs(currentCamera:GetChildren()) do
        if child:IsA("Model") and child.Name ~= "ParsaCustomKnife" then
            return child
        end
    end
    return nil
end

local Skins = nil
pcall(function()
    local assets = ReplicatedStorage:WaitForChild("Assets", 10)
    Skins = assets and assets:WaitForChild("Skins", 10)
end)

if not Skins then
    pcall(function()
        Dump.recordError("load", "04-skins: Assets.Skins missing (lobby?) -- skin features off")
    end)
end

local skinList: {any} = {}
if Skins then
    for key, skin in next, Skins:GetChildren() do
        if #skin:GetChildren() > 1 then
            table.insert(skinList, skin)
        end
    end
end

table.sort(skinList, function(a, b)
    return a.Name:lower() < b.Name:lower()
end)

local SKIN_GRID = {
    Cell = 140,
    Gap = 10,
    Columns = 4,
    Pad = 18,
    Scrollbar = 6,
}

local function readTextureProperty(instance)

    local property
    if instance:IsA("SurfaceAppearance") then
        property = "ColorMap"
    elseif instance:IsA("Decal") or instance:IsA("Texture") then
        property = "Texture"
    elseif instance:IsA("MeshPart") then
        property = "TextureID"
    elseif instance:IsA("SpecialMesh") then
        property = "TextureId"
    else
        return nil
    end

    local ok, value = pcall(function()
        return instance[property]
    end)
    if ok and type(value) == "string" and value ~= "" and value ~= "rbxassetid://0" then
        return value
    end
    return nil
end

local function findSkinTexture(skinChild)

    local roots = {}
    local camera = skinChild:FindFirstChild("Camera")
    local wear = camera and camera:FindFirstChild("Factory New")
    if wear then table.insert(roots, wear) end
    if camera then table.insert(roots, camera) end
    table.insert(roots, skinChild)

    for _, root in ipairs(roots) do
        local ok, descendants = pcall(function()
            return root:GetDescendants()
        end)
        if ok then
            for _, descendant in ipairs(descendants) do
                local texture = readTextureProperty(descendant)
                if texture then
                    return texture
                end
            end
        end
    end
    return nil
end

local weaponModelCache: {[string]: any} = {}

local function countParts(instance)
    local parts = 0
    for _, descendant in ipairs(instance:GetDescendants()) do
        if descendant:IsA("BasePart") then
            parts += 1
        end
    end
    return parts
end

local function normaliseName(name)

    return (name:lower():gsub("[^%w]", ""))
end

local SKIN_PREVIEW_DEBUG = false

local function findWeaponModel(weaponName)
    local cached = weaponModelCache[weaponName]
    if cached and cached.Parent then
        return cached
    end

    local assets = ReplicatedStorage:FindFirstChild("Assets")
    local weapons = assets and assets:FindFirstChild("Weapons")
    local entry = weapons and weapons:FindFirstChild(weaponName)

    if entry then

        local best, bestParts = nil, 0
        for _, child in ipairs(entry:GetChildren()) do
            if child.Name ~= "Camera" and (child:IsA("Model") or child:IsA("BasePart")) then
                local parts = countParts(child)
                if child:IsA("BasePart") then parts = math.max(parts, 1) end
                if parts > bestParts then
                    best, bestParts = child, parts
                end
            end
        end

        if best then
            if SKIN_PREVIEW_DEBUG then
                print(("[skin] %s -> %s (world model) parts=%d"):format(
                    weaponName, best:GetFullName(), bestParts))
            end
            weaponModelCache[weaponName] = best
            return best
        end

        local rig = entry:FindFirstChild("Camera")
        if rig and countParts(rig) > 0 then
            if SKIN_PREVIEW_DEBUG then
                print(("[skin] %s -> %s (rig fallback) parts=%d"):format(
                    weaponName, rig:GetFullName(), countParts(rig)))
            end
            weaponModelCache[weaponName] = rig
            return rig
        end
    end

    local wanted = normaliseName(weaponName)
    if weapons then
        for _, child in ipairs(weapons:GetChildren()) do
            if normaliseName(child.Name) == wanted then
                local candidate = child:FindFirstChild("Camera")
                if candidate and countParts(candidate) > 0 then
                    weaponModelCache[weaponName] = candidate
                    return candidate
                end
            end
        end
    end

    local equipped = getCurrentWeapon()
    if equipped and countParts(equipped) > 0
        and normaliseName(equipped.Name) == wanted then
        weaponModelCache[weaponName] = equipped
        return equipped
    end

    if SKIN_PREVIEW_DEBUG and not weaponModelCache[weaponName .. "|logged"] then
        weaponModelCache[weaponName .. "|logged"] = true
        print(("[skin] %s (normalised '%s') -> NO MODEL FOUND"):format(weaponName, wanted))
        if weapons then
            print(("[skin]   Assets.Weapons has %d children"):format(#weapons:GetChildren()))
        else
            print("[skin]   Assets.Weapons is missing")
        end
    end

    return nil
end

local function keepOnlyWeaponParts(model, skinChild)
    local source = skinChild:FindFirstChild("Camera")
    source = source and source:FindFirstChild("Factory New")
    if not source then return false end

    local weaponNames = {}
    local count = 0
    for _, descendant in ipairs(source:GetDescendants()) do
        if descendant:IsA("SurfaceAppearance") then
            local owner = descendant.Parent
            if owner and not weaponNames[owner.Name] then
                weaponNames[owner.Name] = true
                count += 1
            end
        end
    end

    if count < 2 then return false end

    local doomed = {}
    for _, descendant in ipairs(model:GetDescendants()) do
        if descendant:IsA("BasePart") and not weaponNames[descendant.Name] then
            table.insert(doomed, descendant)
        end
    end
    for _, descendant in ipairs(doomed) do
        if descendant.Parent then
            descendant:Destroy()
        end
    end
    return true
end

local function applyFinishToClone(model, skinChild)
    local source = skinChild:FindFirstChild("Camera")
    source = source and source:FindFirstChild("Factory New")
    if not source then return false end

    local byName = {}
    for _, descendant in ipairs(source:GetDescendants()) do
        if descendant:IsA("SurfaceAppearance") then
            local owner = descendant.Parent
            if owner then
                byName[owner.Name] = descendant
            end
            byName[descendant.Name] = byName[descendant.Name] or descendant
        end
    end

    local applied = false
    for _, part in ipairs(model:GetDescendants()) do
        if part:IsA("BasePart") then

            for _, child in ipairs(part:GetChildren()) do
                if child:IsA("SurfaceAppearance")
                    or child:IsA("Texture")
                    or child:IsA("Decal") then
                    child:Destroy()
                end
            end
            if part:IsA("MeshPart") then
                pcall(function()
                    part.TextureID = ""
                end)
            end

            local match = byName[part.Name]
            if match then
                local clone = match:Clone()
                clone.Parent = part
                applied = true
            end
        end
    end
    return applied
end

local function createSkinPreview(parent, skinChild, weaponName)

    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, 0, 1, 0)
    holder.BackgroundTransparency = 1
    holder.BorderSizePixel = 0
    holder.ClipsDescendants = true
    holder.ZIndex = 203
    holder.Parent = parent

    local weapon = weaponName and findWeaponModel(weaponName)
    if weapon then
        local ok, err = pcall(function()
            local clone = weapon:Clone()
            if not clone:IsA("Model") then

                local wrapper = Instance.new("Model")
                clone.Parent = wrapper
                wrapper.PrimaryPart = clone
                clone = wrapper
            end

            local ARM_NAMES = {
                ["left arm"] = true, ["right arm"] = true,
                ["arms"] = true, ["hands"] = true,
                ["left hand"] = true, ["right hand"] = true,
                ["glove"] = true, ["gloves"] = true, ["customglove"] = true,
                ["sleeve"] = true, ["sleeves"] = true,
                ["character"] = true, ["torso"] = true, ["head"] = true,
            }
            local doomed = {}
            for _, descendant in ipairs(clone:GetDescendants()) do
                if ARM_NAMES[descendant.Name:lower()] then
                    table.insert(doomed, descendant)
                end
            end
            for _, descendant in ipairs(doomed) do
                if descendant.Parent then
                    descendant:Destroy()
                end
            end

            local rigParts = {}
            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("Motor6D") or descendant:IsA("AnimationController")
                    or descendant:IsA("Humanoid") then
                    table.insert(rigParts, descendant)
                end
            end
            for _, descendant in ipairs(rigParts) do
                if descendant.Parent then
                    descendant:Destroy()
                end
            end

            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("BasePart") then
                    descendant.Anchored = true
                    descendant.CanCollide = false

                    descendant.CastShadow = false
                elseif descendant:IsA("Script") or descendant:IsA("LocalScript")
                    or descendant:IsA("ParticleEmitter") or descendant:IsA("Beam")
                    or descendant:IsA("Trail") or descendant:IsA("Light")
                    or descendant:IsA("Sound") or descendant:IsA("Decal")
                    or descendant:IsA("Attachment") or descendant:IsA("Humanoid")
                    or descendant:IsA("AnimationController") then
                    descendant:Destroy()
                end
            end

            if not keepOnlyWeaponParts(clone, skinChild) then

                local rigged = {}
                for _, descendant in ipairs(clone:GetDescendants()) do
                    if descendant:IsA("Motor6D") then
                        local part = descendant.Part1 or descendant.Parent
                        if part and part:IsA("BasePart") then
                            table.insert(rigged, part)
                        end
                    end
                end
                for _, part in ipairs(rigged) do
                    if part.Parent then
                        part:Destroy()
                    end
                end
            end
            applyFinishToClone(clone, skinChild)

            local viewport = Instance.new("ViewportFrame")
            viewport.Size = UDim2.fromScale(1, 1)
            viewport.BackgroundTransparency = 1
            viewport.BorderSizePixel = 0

            viewport.Ambient = Color3.fromRGB(245, 245, 245)
            viewport.LightColor = Color3.fromRGB(255, 255, 255)
            viewport.LightDirection = Vector3.new(-0.2, -1, -0.35)
            viewport.ZIndex = 204
            viewport.Parent = holder

            clone.Parent = viewport

            local viewportCamera = Instance.new("Camera")
            viewportCamera.Parent = viewport
            viewport.CurrentCamera = viewportCamera

            local anchor = clone.PrimaryPart
            if not anchor then
                local widest = 0
                for _, descendant in ipairs(clone:GetDescendants()) do
                    if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                        local m = descendant.Size.Magnitude
                        if m > widest then
                            widest, anchor = m, descendant
                        end
                    end
                end
            end
            if not anchor then
                error("no visible parts")
            end

            local frame = anchor.CFrame
            local minV, maxV
            for _, descendant in ipairs(clone:GetDescendants()) do
                if descendant:IsA("BasePart") and descendant.Transparency < 1 then
                    local half = descendant.Size * 0.5
                    for i = 0, 7 do
                        local sign = Vector3.new(
                            (i % 2 == 0) and -1 or 1,
                            (math.floor(i / 2) % 2 == 0) and -1 or 1,
                            (math.floor(i / 4) % 2 == 0) and -1 or 1)
                        local corner = frame:PointToObjectSpace(
                            descendant.CFrame:PointToWorldSpace(half * sign))
                        if not minV then
                            minV, maxV = corner, corner
                        else
                            minV = Vector3.new(math.min(minV.X, corner.X), math.min(minV.Y, corner.Y), math.min(minV.Z, corner.Z))
                            maxV = Vector3.new(math.max(maxV.X, corner.X), math.max(maxV.Y, corner.Y), math.max(maxV.Z, corner.Z))
                        end
                    end
                end
            end
            if not minV then
                error("no visible parts")
            end

            local size = maxV - minV
            local boxCFrame = frame * CFrame.new((minV + maxV) * 0.5)

            local axes = {
                { size.X, Vector3.new(1, 0, 0) },
                { size.Y, Vector3.new(0, 1, 0) },
                { size.Z, Vector3.new(0, 0, 1) },
            }
            table.sort(axes, function(x, y) return x[1] > y[1] end)
            local longAxis, midAxis, shortAxis = axes[1], axes[2], axes[3]

            local right = frame:VectorToWorldSpace(longAxis[2]).Unit
            local look = frame:VectorToWorldSpace(shortAxis[2]).Unit

            local up = look:Cross(right).Unit
            if up.Y < 0 then
                look = -look
                up = look:Cross(right).Unit
            end
            look = right:Cross(up).Unit

            local oriented = CFrame.fromMatrix(boxCFrame.Position, right, up, look)
            local extents = Vector3.new(longAxis[1], midAxis[1], shortAxis[1])

            local fov = math.rad(viewportCamera.FieldOfView)
            local halfFov = math.tan(fov * 0.5)

            local distance = (extents.X * 0.5) / halfFov * 0.92

            distance += extents.Z * 0.5

            viewportCamera.CFrame = CFrame.lookAt(
                oriented.Position + look * math.max(distance, 0.35),
                oriented.Position,
                up)
        end)
        if ok then
            return holder, true
        end
        if SKIN_PREVIEW_DEBUG then
            print(("[skin] %s 3D render FAILED: %s"):format(
                tostring(weaponName), tostring(err)))
        end
    end

    local texture = findSkinTexture(skinChild)
    if texture then
        local image = Instance.new("ImageLabel")
        image.Size = UDim2.fromScale(1, 1)
        image.BackgroundTransparency = 1
        image.BorderSizePixel = 0
        image.Image = texture
        image.ScaleType = Enum.ScaleType.Fit
        image.ZIndex = 204
        image.Parent = holder
        return holder, true
    end

    local dash = Instance.new("TextLabel")
    dash.Size = UDim2.fromScale(1, 1)
    dash.BackgroundTransparency = 1
    dash.Text = "\u{2014}"
    dash.TextColor3 = Sorkhab.TextDisabled
    dash.TextSize = 20
    dash.Font = Enum.Font.Gotham
    dash.ZIndex = 204
    dash.Parent = holder
    return holder, false
end

local function openSkinPicker(skin, state)
    local screenGui = window.screenGui
    if typeof(screenGui) ~= "Instance" then return end

    local options = state.Labels or {}
    local lookup = state.Lookup or {}
    if #options == 0 then return end

    local rows = math.ceil(#options / SKIN_GRID.Columns)

    local width = SKIN_GRID.Columns * SKIN_GRID.Cell
        + (SKIN_GRID.Columns - 1) * SKIN_GRID.Gap
        + SKIN_GRID.Pad * 2
        + SKIN_GRID.Scrollbar
    local height = math.min(rows, 4) * (SKIN_GRID.Cell + 28)
        + (math.min(rows, 4) - 1) * SKIN_GRID.Gap + SKIN_GRID.Pad * 2 + 44

    local shade = Instance.new("TextButton")
    shade.Size = UDim2.fromScale(1, 1)
    shade.BackgroundColor3 = Color3.new(0, 0, 0)
    shade.BackgroundTransparency = 0.35
    shade.BorderSizePixel = 0
    shade.Text = ""
    shade.AutoButtonColor = false

    shade.ZIndex = 200
    shade.Name = "ParsaShade"
    shade.Parent = screenGui

    local panel = Instance.new("Frame")
    panel.Size = UDim2.fromOffset(width, height)
    panel.Position = UDim2.fromScale(0.5, 0.5)
    panel.AnchorPoint = Vector2.new(0.5, 0.5)
    panel.BackgroundColor3 = Sorkhab.Surface1
    panel.BorderSizePixel = 0
    panel.ZIndex = 201
    panel.Parent = shade

    local panelCorner = Instance.new("UICorner")
    panelCorner.CornerRadius = UDim.new(0, 12)
    panelCorner.Parent = panel

    local title = Instance.new("TextLabel")
    title.Size = UDim2.new(1, -SKIN_GRID.Pad * 2, 0, 24)
    title.Position = UDim2.fromOffset(SKIN_GRID.Pad, SKIN_GRID.Pad)
    title.BackgroundTransparency = 1
    title.Text = skin.Name
    title.TextColor3 = Sorkhab.TextPrimary
    title.TextSize = 16
    title.Font = Enum.Font.GothamMedium
    title.TextXAlignment = Enum.TextXAlignment.Left
    title.ZIndex = 202
    title.Parent = panel

    local scroll = Instance.new("ScrollingFrame")

    scroll.Size = UDim2.new(
        1, -(SKIN_GRID.Pad * 2 + SKIN_GRID.Scrollbar),
        1, -(SKIN_GRID.Pad * 2 + 44))
    scroll.Position = UDim2.fromOffset(SKIN_GRID.Pad, SKIN_GRID.Pad + 44)
    scroll.BackgroundTransparency = 1
    scroll.BorderSizePixel = 0

    local BLANK = "rbxasset://textures/ui/Scroll/scroll-middle.png"
    scroll.ScrollBarThickness = 0
    scroll.ScrollBarImageTransparency = 1
    scroll.TopImage = BLANK
    scroll.MidImage = BLANK
    scroll.BottomImage = BLANK
    scroll.VerticalScrollBarInset = Enum.ScrollBarInset.None
    scroll.HorizontalScrollBarInset = Enum.ScrollBarInset.None
    scroll.ScrollingDirection = Enum.ScrollingDirection.Y
    scroll.CanvasSize = UDim2.new()
    scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
    scroll.ZIndex = 202
    scroll.Parent = panel

    local grid = Instance.new("UIGridLayout")
    grid.CellSize = UDim2.fromOffset(SKIN_GRID.Cell, SKIN_GRID.Cell + 28)
    grid.CellPadding = UDim2.fromOffset(SKIN_GRID.Gap, SKIN_GRID.Gap)
    grid.SortOrder = Enum.SortOrder.LayoutOrder

    grid.HorizontalAlignment = Enum.HorizontalAlignment.Center
    grid.FillDirectionMaxCells = SKIN_GRID.Columns
    grid.Parent = scroll

    local closeConn = nil
    local function close()
        if closeConn then
            closeConn:Disconnect()
            closeConn = nil
        end
        shade:Destroy()
    end

    shade.MouseButton1Click:Connect(function()
        close()
    end)

    closeConn = UserInputService.InputBegan:Connect(function(input)

        if input.KeyCode == Enum.KeyCode.Backspace then close() end
    end)

    task.spawn(function()
        while shade.Parent do
            task.wait(0.25)
            local main = window and window.main
            local hidden = window and window.hidden
            if hidden == true or (typeof(main) == "Instance" and not main.Visible) then
                close()
                return
            end
        end
    end)

    shade.AncestryChanged:Connect(function(_, parent)
        if not parent and closeConn then
            closeConn:Disconnect()
            closeConn = nil
        end
    end)

    panel.InputBegan:Connect(function() end)
    panel.Active = true

    for index, label in ipairs(options) do
        local child = lookup[label]
        if child then
            local tile = Instance.new("TextButton")
            tile.BackgroundColor3 = Sorkhab.Surface2
            tile.BackgroundTransparency = 0
            tile.BorderSizePixel = 0
            tile.Text = ""
            tile.AutoButtonColor = false
            tile.LayoutOrder = index
            tile.ZIndex = 203
            tile.Parent = scroll

            local tileCorner = Instance.new("UICorner")
            tileCorner.CornerRadius = UDim.new(0, 8)
            tileCorner.Parent = tile

            local holder = Instance.new("Frame")
            holder.Size = UDim2.new(1, -8, 1, -32)
            holder.Position = UDim2.fromOffset(4, 4)
            holder.BackgroundTransparency = 1
            holder.ZIndex = 203
            holder.Parent = tile

            local _, rendered = createSkinPreview(holder, child, skin.Name)

            local caption = Instance.new("TextLabel")
            caption.Size = UDim2.new(1, -8, 0, 24)
            caption.Position = UDim2.new(0, 4, 1, -26)
            caption.BackgroundTransparency = 1
            caption.Text = label
            caption.TextColor3 = Sorkhab.TextSecondary
            caption.TextSize = 12
            caption.Font = Enum.Font.Gotham
            caption.TextTruncate = Enum.TextTruncate.AtEnd
            caption.ZIndex = 204
            caption.Parent = tile

            if not rendered then
                caption.TextColor3 = Sorkhab.TextMuted
            end

            local selectedStroke = Instance.new("UIStroke")
            selectedStroke.Color = Sorkhab.Accent
            selectedStroke.Thickness = 1
            selectedStroke.Transparency = (state.Value == child) and 0 or 1
            selectedStroke.Parent = tile

            tile.MouseEnter:Connect(function()
                tile.BackgroundColor3 = Sorkhab.SurfaceHover
            end)
            tile.MouseLeave:Connect(function()
                tile.BackgroundColor3 = Sorkhab.Surface2
            end)
            tile.MouseButton1Click:Connect(function()

                close()
                pcall(function()
                    state.Control:Set(label)
                end)
            end)
        end
    end
end

local function addSkinRow(box, skin)
    local values = skin:GetChildren()
    local labels, lookup = {}, {}
    for _, value in ipairs(values) do
        table.insert(labels, value.Name)
        lookup[value.Name] = value
    end
    table.sort(labels)

    local state = createState(Options, skin.Name, lookup[labels[1]], box.tab)
    state.Labels = labels
    state.Lookup = lookup

    state.Control = {
        Set = function(_, label)
            local value = lookup[label]
            if value then
                state:Set(value, false)
            end
        end,
    }

    local button = box:AddButton({
        Text = skin.Name,
        Variant = "ghost",
        Callback = function()
            pcall(openSkinPicker, skin, state)
        end,
    })

    pcall(function()
        local frame = button.main
        if typeof(frame) ~= "Instance" then return end
        local valueLabel = Instance.new("TextLabel")
        valueLabel.Size = UDim2.fromOffset(180, 16)
        valueLabel.Position = UDim2.new(1, -20, 0.5, 0)
        valueLabel.AnchorPoint = Vector2.new(1, 0.5)
        valueLabel.BackgroundTransparency = 1
        valueLabel.Text = labels[1] or ""
        valueLabel.TextColor3 = Sorkhab.TextMuted
        valueLabel.TextSize = 13
        valueLabel.Font = Enum.Font.Gotham
        valueLabel.TextXAlignment = Enum.TextXAlignment.Right
        valueLabel.TextTruncate = Enum.TextTruncate.AtEnd
        valueLabel.ZIndex = 3
        valueLabel.Parent = frame

        state:OnChanged(function(value)
            valueLabel.Text = typeof(value) == "Instance" and value.Name or tostring(value)
        end)
    end)

    return state
end

local midPoint = math.ceil(#skinList / 2)

for i = 1, midPoint do
    addSkinRow(SkinsBox, skinList[i])
end

for i = midPoint + 1, #skinList do
    addSkinRow(Skins2Box, skinList[i])
end

SkinControlsBox:AddButton({
    Text = "Randomize",
    Variant = "tertiary",
    Callback = function()
        if getgenv().ParsaRandomizing then return end
        getgenv().ParsaRandomizing = true

        for _, skin in ipairs(skinList) do
            local state = Options[skin.Name]
            local labels = state and state.Labels
            if state and state.Control and labels and #labels > 0 then
                local pick = labels[math.random(1, #labels)]

                pcall(function()
                    state.Control:Set(pick)
                end)
            end
        end

        getgenv().ParsaRandomizing = false
        pcall(function()
            Library:Notify({
                Title = "Skins randomized",
                Time = 3,
            })
        end)
    end,
})

local lastWeapon = nil
local lastSkinValue = nil
local lastGloveValue = nil

local function applySelectedGloves()

    local spectating = getgenv().ParsaIsSpectating
    if spectating and spectating() then return end

    local option = Options["Sports Gloves"]
    local skinValue = option and option.Value
    local camera = skinValue and skinValue:FindFirstChild("Camera")
    local source = camera and camera:FindFirstChild("Factory New")
    if not source then
        return
    end

    for _, viewmodel in ipairs(Workspace.CurrentCamera:GetChildren()) do
        for _, armName in ipairs({ "Left Arm", "Right Arm" }) do
            local arm = viewmodel:FindFirstChild(armName)
            local glove = arm and arm:FindFirstChild("Glove")

            local holder = source:FindFirstChild(armName, true)
            local appearance = holder
                and (holder:IsA("SurfaceAppearance") and holder
                    or holder:FindFirstChildOfClass("SurfaceAppearance"))

            if glove and appearance then
                local existing = glove:FindFirstChildOfClass("SurfaceAppearance")
                if existing then
                    existing:Destroy()
                end
                local clone = appearance:Clone()
                clone.Name = "SurfaceAppearance"
                clone.Parent = glove
            end
        end
    end
end

local customKnifeViewmodel = nil
local customKnifeAnimator = nil
local customKnifeTracks: {[string]: any} = {}
local hiddenKnifeParts: {[any]: any} = {}
setmetatable(hiddenKnifeParts, { __mode = "k" })
local knifeOffsets: {[string]: CFrame} = {

    ["T Knife"] = CFrame.new(0, -1.5, 1),
    ["Karambit"] = CFrame.new(0, -1.5, 1.5),
    ["Butterfly Knife"] = CFrame.new(0, -1.5, 1.5),
    ["M9 Bayonet"] = CFrame.new(0, -1.5, 1),
    ["Flip Knife"] = CFrame.new(0, -1.5, 1.25),
    ["Gut Knife"] = CFrame.new(0, -1.5, 0.5),
}

local TweenService = game:GetService("TweenService")

local ACTION_INSPECT = "ParsaKnifeInspect"
local ACTION_ATTACK = "ParsaKnifeAttack"
local ATTACK_COOLDOWN = 0.4

local knifeAnims: {[string]: any} = {}
local knifeState = { inspecting = false, swinging = false, lastAttack = 0 }

local function getCameraKnife()
    return Workspace.CurrentCamera:FindFirstChild("T Knife")
        or Workspace.CurrentCamera:FindFirstChild("CT Knife")
end

local function setPartProperties(instance)
    if instance:IsA("BasePart") then
        instance.CanCollide = false
        instance.CanTouch = false
        instance.CanQuery = false
        instance.CastShadow = false
        instance.Anchored = false
    end
end

local function hideCameraKnife(knife)
    for _, instance in ipairs(knife:GetDescendants()) do
        if instance:IsA("BasePart") or instance:IsA("Decal") or instance:IsA("Texture") then
            if hiddenKnifeParts[instance] == nil then
                hiddenKnifeParts[instance] = instance.Transparency
            end
            instance.Transparency = 1
        end
    end
end

local function restoreCameraKnife()

    local restore = {}
    for instance, transparency in pairs(hiddenKnifeParts) do
        restore[instance] = transparency
    end
    for instance, transparency in pairs(restore) do
        if typeof(instance) == "Instance" and instance.Parent then
            instance.Transparency = transparency
        end
        hiddenKnifeParts[instance] = nil
    end
end

local function playKnifeSound(folder, name)
    local model = Options.CustomKnifeModel.Value
    local sounds = ReplicatedStorage:FindFirstChild("Sounds")
    local weaponSounds = sounds and sounds:FindFirstChild(model)
    if not weaponSounds then return nil end

    local ok, sound = pcall(function()
        return weaponSounds:WaitForChild(folder, 1):WaitForChild(name, 1):Clone()
    end)
    if not ok or not sound then return nil end

    sound.Parent = Workspace.CurrentCamera
    sound:Play()
    sound.Ended:Once(function() sound:Destroy() end)
    return sound
end

local function attachAsset(folder, armName, assetName, finalName, offset)
    if not customKnifeViewmodel then return end
    local arm = customKnifeViewmodel:FindFirstChild(armName, true)
    if not arm or not arm:IsA("BasePart") then return end

    local ok, asset = pcall(function()
        return folder:WaitForChild(assetName, 1):Clone()
    end)
    if not ok or not asset then return end

    setPartProperties(asset)
    asset.Name = finalName
    asset.Parent = arm

    local motor = Instance.new("Motor6D")
    motor.Part0 = arm
    motor.Part1 = asset
    motor.C0 = offset
    motor.Parent = arm
end

local function attachCustomGloves()
    if not Toggles.CustomGloves.Value then return end
    local weapons = ReplicatedStorage.Assets:FindFirstChild("Weapons")
    if not weapons then return end

    local character = LocalPlayer.Character
    local esp = getgenv().esplib
    local side = esp and esp.side_of and character and esp.side_of(character)
    local isT = side == "T"

    if isT then
        local gloves = weapons:FindFirstChild("T Glove")
        if gloves then
            attachAsset(gloves, "Left Arm", "Left Arm", "Glove", CFrame.new(0, 0, -1.5))
            attachAsset(gloves, "Right Arm", "Right Arm", "Glove", CFrame.new(0, 0, -1.5))
        end
    else
        local sleevesFolder = ReplicatedStorage.Assets:FindFirstChild("Sleeves")
        local sleeves = sleevesFolder and sleevesFolder:FindFirstChild("IDF")
        local gloves = weapons:FindFirstChild("CT Glove")
        if sleeves then
            attachAsset(sleeves, "Left Arm", "Left Arm", "Sleeve", CFrame.new(0, 0, 0.5))
            attachAsset(sleeves, "Right Arm", "Right Arm", "Sleeve", CFrame.new(0, 0, 0.5))
        end
        if gloves then
            attachAsset(gloves, "Left Arm", "Left Arm", "Glove", CFrame.new(0, 0, -1.5))
            attachAsset(gloves, "Right Arm", "Right Arm", "Glove", CFrame.new(0, 0, -1.5))
        end
    end
end

local function clearCustomKnife()

    if customKnifeViewmodel then
        pcall(function()
            Dump.recordError("skins", "knife: cleared")
        end)
    end

    knifeState.building = false
    knifeState.swinging = false
    knifeState.inspecting = false

    if knifeState.attackConn then
        knifeState.attackConn:Disconnect()
        knifeState.attackConn = nil
    end
    if knifeState.attackTriggerConn then
        knifeState.attackTriggerConn:Disconnect()
        knifeState.attackTriggerConn = nil
    end
    if knifeState.inspectConn then
        knifeState.inspectConn:Disconnect()
        knifeState.inspectConn = nil
    end
    if customKnifeViewmodel then
        customKnifeViewmodel:Destroy()
        customKnifeViewmodel = nil
    end
    customKnifeAnimator = nil
    table.clear(customKnifeTracks)
    table.clear(knifeAnims)
    knifeState.inspecting = false
    knifeState.swinging = false
    restoreCameraKnife()
end

local function handleKnifeAction(actionName, inputState)

    pcall(function()
        Dump.recordError("skins",
            ("knife: action %s state=%s vm=%s animator=%s"):format(
                tostring(actionName), tostring(inputState),
                customKnifeViewmodel and "yes" or "NO",
                customKnifeAnimator and "yes" or "NO"))
    end)

    if inputState ~= Enum.UserInputState.Begin
        or not customKnifeViewmodel
        or not customKnifeAnimator then
        return Enum.ContextActionResult.Pass
    end

    local equip = knifeAnims.Equip
    if equip and equip.IsPlaying then
        return Enum.ContextActionResult.Pass
    end

    if actionName == ACTION_INSPECT then
        if knifeState.inspecting or knifeState.swinging then
            return Enum.ContextActionResult.Pass
        end
        local inspect = knifeAnims.Inspect
        if inspect then
            knifeState.inspecting = true
            if knifeAnims.Idle then knifeAnims.Idle:Stop() end
            inspect:Play()
            inspect.Stopped:Once(function() knifeState.inspecting = false end)
            local inspectId = os.clock()
            knifeState.inspectId = inspectId
            task.delay(5, function()
                if knifeState.inspecting and knifeState.inspectId == inspectId then
                    knifeState.inspecting = false
                end
            end)
        end
    elseif actionName == ACTION_ATTACK then
        local now = os.clock()
        if now - knifeState.lastAttack < ATTACK_COOLDOWN then
            return Enum.ContextActionResult.Pass
        end
        knifeState.lastAttack = now

        if knifeState.inspecting then
            knifeState.inspecting = false
            if knifeAnims.Inspect then knifeAnims.Inspect:Stop() end
        end

        local swings = {}
        for _, name in ipairs({ "HeavySwing", "Swing1", "Swing2" }) do
            if knifeAnims[name] then table.insert(swings, { name, knifeAnims[name] }) end
        end
        if #swings > 0 then
            local pick = swings[math.random(1, #swings)]
            knifeState.swinging = true
            if knifeAnims.Idle then knifeAnims.Idle:Stop() end
            pick[2]:Play()

            task.defer(function()
                pcall(function()
                    Dump.recordError("skins",
                        ("knife: swing %s playing=%s length=%.2f"):format(
                            pick[1], tostring(pick[2].IsPlaying),
                            pick[2].Length or 0))
                end)
            end)

            local folder = pick[1] == "HeavySwing" and "HitOne"
                or pick[1] == "Swing1" and "HitTwo" or "HitThree"
            local sound = playKnifeSound(folder, "1")
            if sound then sound.Volume = 5 end
            pick[2].Stopped:Once(function() knifeState.swinging = false end)

            local swingId = knifeState.lastAttack
            task.delay(2, function()
                if knifeState.swinging and knifeState.lastAttack == swingId then
                    knifeState.swinging = false
                end
            end)
        else

            knifeState.swinging = false
        end
    end

    return Enum.ContextActionResult.Pass
end

local function createCustomKnife(knife)
    if customKnifeViewmodel or not knife then
        return
    end

    if knifeState.building then return end
    knifeState.building = true

    local model = Options.CustomKnifeModel.Value
    local weaponRoot = ReplicatedStorage.Assets:FindFirstChild("Weapons")
    if not weaponRoot then return end

    local weapon = nil
    pcall(function()
        weapon = weaponRoot:WaitForChild(model, 5)
    end)
    if not weapon then
        pcall(function()
            Dump.recordError("skins",
                ("knife: %q has not streamed in yet"):format(tostring(model)))
        end)
        knifeState.building = false
        return
    end

    local cameraModel = nil
    pcall(function()
        cameraModel = weapon:WaitForChild("Camera", 5)
    end)
    if not cameraModel then
        pcall(function()
            Dump.recordError("skins",
                ("knife: no model for %q -- Assets.Weapons has %d loaded")
                    :format(tostring(model),
                        weaponRoot and #weaponRoot:GetChildren() or 0))
        end)
        knifeState.building = false
        return
    end

    pcall(function()
        Dump.recordError("skins", ("knife: spawning %q"):format(tostring(model)))
    end)

    customKnifeViewmodel = cameraModel:Clone()
    customKnifeViewmodel.Name = "ParsaCustomKnife"

    if not customKnifeViewmodel.PrimaryPart then

        local root = customKnifeViewmodel:FindFirstChild("HumanoidRootPart")
        if not root then

            for _, child in ipairs(customKnifeViewmodel:GetChildren()) do
                if child:IsA("BasePart")
                    and not child:FindFirstChildOfClass("Motor6D") then
                    root = child
                    break
                end
            end
        end
        if root then
            customKnifeViewmodel.PrimaryPart = root
        end
        pcall(function()
            Dump.recordError("skins",
                ("knife: PrimaryPart was missing, set to %s")
                    :format(root and root.Name or "NOTHING FOUND"))
        end)
    end

    pcall(function()
        local primary = customKnifeViewmodel.PrimaryPart
        Dump.recordError("skins",
            ("knife: PrimaryPart = %s (motor=%s)"):format(
                primary and primary.Name or "NONE",
                primary and tostring(
                    primary:FindFirstChildOfClass("Motor6D") ~= nil) or "n/a"))
    end)

    for _, child in ipairs(Workspace.CurrentCamera:GetChildren()) do
        if child ~= customKnifeViewmodel and child.Name == "ParsaCustomKnife" then
            pcall(function() child:Destroy() end)
            pcall(function()
                Dump.recordError("skins", "knife: removed a stale viewmodel")
            end)
        end
    end

    customKnifeViewmodel.Parent = Workspace.CurrentCamera
    for _, instance in ipairs(customKnifeViewmodel:GetDescendants()) do
        setPartProperties(instance)
    end

    hideCameraKnife(knife)
    attachCustomGloves()

    pcall(function()
        local option = Options[model]
        local skinValue = option and option.Value
        if not skinValue then return end

        local skinCamera = skinValue:FindFirstChild("Camera")
        local source = skinCamera and skinCamera:FindFirstChild("Factory New")
        local weaponFolder = customKnifeViewmodel:FindFirstChild("Weapon")
        if not source or not weaponFolder then return end

        for _, part in ipairs(weaponFolder:GetDescendants()) do
            if part:IsA("BasePart") then
                local replacement = source:FindFirstChild(part.Name)
                if replacement then
                    local existing = part:FindFirstChildOfClass("SurfaceAppearance")
                    if existing then existing:Destroy() end
                    local clone = replacement:Clone()
                    clone.Name = "SurfaceAppearance"
                    clone.Parent = part
                end
            end
        end
        Dump.recordError("skins", ("knife: skinned as %q"):format(model))
    end)

    local controller = customKnifeViewmodel:FindFirstChildOfClass("AnimationController")
        or customKnifeViewmodel:FindFirstChildOfClass("Animator")
    customKnifeAnimator = controller
        and (controller:FindFirstChildWhichIsA("Animator") or controller)

    pcall(function()
        Dump.recordError("skins",
            ("knife: controller=%s animator=%s"):format(
                controller and controller.ClassName or "NONE",
                customKnifeAnimator and customKnifeAnimator.ClassName or "NONE"))
    end)

    if customKnifeAnimator then

        local animsRoot = ReplicatedStorage.Assets:FindFirstChild("WeaponAnimations")
        local folder, cameraAnims = nil, nil
        if animsRoot then
            pcall(function()
                folder = animsRoot:WaitForChild(weapon.Name, 5)
            end)
        end
        if folder then
            pcall(function()
                cameraAnims = folder:WaitForChild("CameraAnimations", 5)
            end)
        end
        if cameraAnims then
            for _, name in ipairs({
                "Equip", "Idle", "Inspect", "Heavy Swing", "Swing1", "Swing2",
            }) do

                local animation = nil
                pcall(function()
                    animation = cameraAnims:WaitForChild(name, 3)
                end)
                if animation then
                    local ok, track = pcall(function()
                        return customKnifeAnimator:LoadAnimation(animation)
                    end)
                    if ok and track then
                        knifeAnims[name:gsub("%s", "")] = track
                    end
                end
            end
        end
    end

    pcall(function()
        local loaded = {}
        for name in pairs(knifeAnims) do table.insert(loaded, name) end
        table.sort(loaded)
        Dump.recordError("skins",
            ("knife: animations loaded = %s"):format(
                #loaded > 0 and table.concat(loaded, ", ") or "NONE"))
    end)

    customKnifeTracks.Equip = knifeAnims.Equip
    customKnifeTracks.Idle = knifeAnims.Idle

    local offset = knifeOffsets[model] or CFrame.new()
    if customKnifeViewmodel.PrimaryPart then
        customKnifeViewmodel:PivotTo(Workspace.CurrentCamera.CFrame * CFrame.new(0, -1.5, 5))
        TweenService:Create(
            customKnifeViewmodel.PrimaryPart,
            TweenInfo.new(0.2, Enum.EasingStyle.Quad, Enum.EasingDirection.Out),
            { CFrame = Workspace.CurrentCamera.CFrame * offset }
        ):Play()
    end

    if knifeAnims.Equip then knifeAnims.Equip:Play() end
    playKnifeSound("Equip", "1")

    if knifeState.inspectConn then
        knifeState.inspectConn:Disconnect()
    end
    knifeState.inspectConn = UserInputService.InputBegan:Connect(function(input)
        if input.KeyCode ~= Enum.KeyCode.F then return end
        handleKnifeAction(ACTION_INSPECT, Enum.UserInputState.Begin)
    end)

    local function isOverOwnGui()
        local hit = false
        pcall(function()
            local ownGui = window and window.screenGui
            if typeof(ownGui) ~= "Instance" then return end
            local playerGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
            if not playerGui then return end
            local pos = UserInputService:GetMouseLocation()
            for _, object in ipairs(playerGui:GetGuiObjectsAtPosition(pos.X, pos.Y)) do
                if object == ownGui or object:IsDescendantOf(ownGui) then
                    hit = true
                    return
                end
            end
        end)
        return hit
    end

    if knifeState.attackConn then
        knifeState.attackConn:Disconnect()
    end
    if knifeState.attackTriggerConn then
        knifeState.attackTriggerConn:Disconnect()
    end

    knifeState.attackConn = UserInputService.InputBegan:Connect(function(input, processed)
        if input.UserInputType ~= Enum.UserInputType.MouseButton1 then return end
        if processed and isOverOwnGui() then return end
        handleKnifeAction(ACTION_ATTACK, Enum.UserInputState.Begin)
    end)

    local TRIGGERS = {
        [Enum.KeyCode.ButtonL2] = true,
        [Enum.KeyCode.ButtonR2] = true,
    }
    local TRIGGER_ON, TRIGGER_OFF = 0.6, 0.4
    knifeState.triggerHeld = knifeState.triggerHeld or {}
    knifeState.attackTriggerConn = UserInputService.InputChanged:Connect(function(input)
        if input.UserInputType ~= Enum.UserInputType.Gamepad1 then return end
        if not TRIGGERS[input.KeyCode] then return end

        local pos = input.Position.Z
        local held = knifeState.triggerHeld[input.KeyCode]
        if not held and pos >= TRIGGER_ON then
            knifeState.triggerHeld[input.KeyCode] = true
            handleKnifeAction(ACTION_ATTACK, Enum.UserInputState.Begin)
        elseif held and pos <= TRIGGER_OFF then
            knifeState.triggerHeld[input.KeyCode] = false
        end
    end)

    knifeState.building = false
end

task.spawn(function()
    while task.wait(0.2) do

        if not Toggles.CustomKnife.Value then
            if customKnifeViewmodel then
                clearCustomKnife()
            end
            continue
        end

        local isDead = getgenv().ParsaIsDead
        local alive
        if isDead then
            alive = not isDead()
        else
            local character = LocalPlayer.Character
            alive = character ~= nil
                and character:GetAttribute("Dead") ~= true
        end

        local knife = getCameraKnife()

        local spectating = getgenv().ParsaIsSpectating
        if spectating and spectating() then
            if customKnifeViewmodel then clearCustomKnife() end
            continue
        end

        if knife and alive then
            createCustomKnife(knife)
        elseif customKnifeViewmodel then
            clearCustomKnife()
        end
    end
end)

Workspace.CurrentCamera.ChildAdded:Connect(function()
    if not Toggles.SkinChanger.Value and not Toggles.CustomGloves.Value then
        return
    end

    task.wait(0.1)
    pcall(applySelectedGloves)
end)

local hiddenOriginalKnife = nil

RunService.RenderStepped:Connect(function()
    if not customKnifeViewmodel or not customKnifeViewmodel.PrimaryPart then
        hiddenOriginalKnife = nil
        return
    end

    local original = getCameraKnife()
    if original ~= hiddenOriginalKnife then
        hiddenOriginalKnife = original
        if original then
            for _, instance in ipairs(original:GetDescendants()) do
                if instance:IsA("BasePart") and instance.Transparency < 1 then
                    instance.Transparency = 1
                end
            end
        end
    end

    local offset = knifeOffsets[Options.CustomKnifeModel.Value] or CFrame.new()

    customKnifeViewmodel.PrimaryPart.CFrame =
        Workspace.CurrentCamera.CFrame * offset

    local equip = knifeAnims.Equip
    if not (equip and equip.IsPlaying)
        and not knifeState.inspecting
        and not knifeState.swinging then
        local idle = knifeAnims.Idle
        if idle and not idle.IsPlaying then
            idle:Play()
        end
    end
end)

Options.CustomKnifeModel:OnChanged(function(value)
    pcall(function()
        Dump.recordError("skins",
            ("knife: model changed to %q"):format(tostring(value)))
    end)

    knifeState.pendingModel = nil
    if customKnifeViewmodel then
        clearCustomKnife()
    end
end)

Toggles.CustomGloves:OnChanged(function()
    if customKnifeViewmodel then
        clearCustomKnife()
    end
end)

task.spawn(function()
    while task.wait(0.2) do

        if not Toggles.SkinChanger.Value then
            lastWeapon, lastSkinValue, lastGloveValue = nil, nil, nil
            knifeState.gloveWeapon = nil
            continue
        end

        local spectating = getgenv().ParsaIsSpectating
        if spectating and spectating() then
            lastWeapon, lastSkinValue, lastGloveValue = nil, nil, nil
            knifeState.gloveWeapon = nil
            continue
        end

        local currweapon = getCurrentWeapon()
        if currweapon then
            local option = Options[currweapon.Name]
            local skinValue = option and option.Value
            local gloveOption = Options["Sports Gloves"]
            local gloveValue = gloveOption and gloveOption.Value

            if currweapon ~= lastWeapon or skinValue ~= lastSkinValue then
                pcall(function()
                    if not skinValue then return end

                    local camera = skinValue:FindFirstChild("Camera")
                    local source = camera and camera:FindFirstChild("Factory New")
                    local weaponFolder = currweapon:FindFirstChild("Weapon")
                    if not source or not weaponFolder then return end

                    for _, part in ipairs(weaponFolder:GetDescendants()) do
                        if part:IsA("BasePart") then
                            local replacement = source:FindFirstChild(part.Name)
                            if replacement then
                                local existing =
                                    part:FindFirstChildOfClass("SurfaceAppearance")
                                if existing then existing:Destroy() end
                                local clone = replacement:Clone()
                                clone.Name = "SurfaceAppearance"
                                clone.Parent = part
                            end
                        end
                    end
                end)
                lastWeapon = currweapon
                lastSkinValue = skinValue
            end

            if gloveValue ~= lastGloveValue or currweapon ~= knifeState.gloveWeapon then
                pcall(applySelectedGloves)
                lastGloveValue = gloveValue
                knifeState.gloveWeapon = currweapon
            end
        else
            lastWeapon = nil
            lastSkinValue = nil
            lastGloveValue = nil
            knifeState.gloveWeapon = nil
        end
    end
end)

pcall(function() Dump.recordError("load", "04-skins: end") end)

pcall(function() Dump.recordError("load", "05-weapons: start") end)

local WeaponModsBox = Tabs.Weapons:AddLeftGroupbox("Weapon control")
local GernadesBox = Tabs.Weapons:AddRightGroupbox("Grenades")

GernadesBox:AddToggle("Antiflashbang", {
    Text = "No flashbang",
    Default = false,
    Disabled = typeof(hookfunction) ~= "function",
    DisabledTooltip = "This feature is not available on your executor.",
})

GernadesBox:AddToggle("Antismoke", {
    Text = "No smoke",
    Default = false,
    Disabled = typeof(hookfunction) ~= "function",
    DisabledTooltip = "This feature is not available on your executor.",
})

WeaponModsBox:AddToggle("Firerate", {
    Text = "Fire rate override",
    Default = false,
    Disabled = typeof(hookfunction) ~= "function",
    DisabledTooltip = "This feature is not available on your executor.",
})

WeaponModsBox:AddSlider("FirerateSlider", {
    Text = "Fire rate",
    Default = 0.01,
    Min = 0,
    Max = 1,
    Rounding = 3
})

WeaponModsBox:AddToggle("NoRecoil", {
    Text = "No recoil",
    Default = false,
    Disabled = typeof(hookfunction) ~= "function",
    DisabledTooltip = "This feature is not available on your executor.",
})

WeaponModsBox:AddToggle("NoSpread", {
    Text = "No spread",
    Default = false,
    Disabled = typeof(hookfunction) ~= "function",
    DisabledTooltip = "This feature is not available on your executor.",
})

pcall(function() Dump.recordError("load", "05-weapons: end") end)

pcall(function() Dump.recordError("load", "06-combat: start") end)

local CombatLegitBox = Tabs.Combat:AddLeftGroupbox("Aim")

CombatLegitBox:AddToggle("Aimbot", {
    Text = "Aimbot",
    Default = false,
    Disabled = typeof(hookfunction) ~= "function",
    DisabledTooltip = "This feature is not available on your executor.",
})

Toggles.Aimbot:AddKeyPicker("AimbotHoldkey", {
    Text = "Hold key",
    Default = "MB2",
    Mode = "Hold",
})

local LegitDependencyBox = CombatLegitBox:AddDependencyBox()

LegitDependencyBox:AddToggle("AimbotUseFovCircle", {
    Text = "FOV circle",
    Default = false,
})

LegitDependencyBox:AddSlider("AimbotFovCircleRadius", {
    Text = "FOV radius",
    Default = 50,
    Min = 0,
    Max = 300,
    Rounding = 0
})

LegitDependencyBox:AddDropdown("AimbotHitPart", {
    Text = "Target part",
    Values = {
        "UpperTorso",
        "Head",
        "LeftLowerArm",
        "LowerTorso",
        "RightHand",
        "RightLowerArm",
        "LeftFoot",
        "LeftHand",
        "RightFoot",
        "RightLowerLeg",
        "LeftLowerLeg",
        "RightUpperArm",
        "LeftUpperArm",
        "UpperTorso",
        "RightUpperLeg",
        "LeftUpperLeg"
    },
    Default = "Head",
    Multi = false,
})

LegitDependencyBox:AddToggle("AimbotTeamCheck", {
    Text = "Team check",
    Default = true,
})

LegitDependencyBox:AddToggle("AimbotWallCheck", {
    Text = "Wall check",
    Default = true,
})

CombatLegitBox:AddDivider()

CombatLegitBox:AddToggle("Triggerbot", {
    Text = "Triggerbot",
    Default = false,
})

local LegitDependencyBox2 = CombatLegitBox:AddDependencyBox()

LegitDependencyBox2:AddSlider("TriggerbotDelay", {
    Text = "Delay",
    Default = 0.01,
    Min = 0,
    Max = 1,
    Rounding = 3
})

LegitDependencyBox:SetupDependencies({
    {Toggles.Aimbot, true}
})

LegitDependencyBox2:SetupDependencies({
    {Toggles.Triggerbot, true}
})

local HitboxBox = Tabs.Combat:AddLeftGroupbox("Hitbox")

HitboxBox:AddToggle("Hitbox", {
    Text = "Hitbox expander",
    Default = false,
    Disabled = typeof(hookmetamethod) ~= "function",
    DisabledTooltip = "This feature is not available on your executor.",
})

local HitboxDependencyBox = HitboxBox:AddDependencyBox()

HitboxDependencyBox:AddSlider("HitboxSize", {
    Text = "Hitbox size",
    Default = 3,
    Min = 2,
    Max = 8,
    Rounding = 1
})

HitboxDependencyBox:AddSlider("HitboxTransparency", {
    Text = "Transparency",
    Default = 0,
    Min = 0,
    Max = 1,
    Rounding = 2
})

HitboxDependencyBox:SetupDependencies({
    {Toggles.Hitbox, true}
})

local CombatBlatantBox = Tabs.Combat:AddRightGroupbox("Silent")

CombatBlatantBox:AddToggle("SilentAim", {
    Text = "Silent aim",
    Default = false,
    Disabled = typeof(hookfunction) ~= "function",
    DisabledTooltip = "This feature is not available on your executor.",
})

local BlatantDependencyBox = CombatBlatantBox:AddDependencyBox()

BlatantDependencyBox:AddToggle("SilentWallbang", {
    Text = "Wallbang",
    Default = false,
})

BlatantDependencyBox:AddToggle("SilentUseFovCircle", {
    Text = "FOV circle",
    Default = false,
})

BlatantDependencyBox:AddSlider("SilentFovCircleRadius", {
    Text = "FOV radius",
    Default = 50,
    Min = 0,
    Max = 300,
    Rounding = 0
})

BlatantDependencyBox:AddDropdown("SilentHitPart", {
    Text = "Target part",
    Values = {
        "UpperTorso",
        "Head",
        "LeftLowerArm",
        "LowerTorso",
        "RightHand",
        "RightLowerArm",
        "LeftFoot",
        "LeftHand",
        "RightFoot",
        "RightLowerLeg",
        "LeftLowerLeg",
        "RightUpperArm",
        "LeftUpperArm",
        "UpperTorso",
        "RightUpperLeg",
        "LeftUpperLeg"
    },
    Default = "Head",
    Multi = false,
})

BlatantDependencyBox:AddToggle("SilentTeamCheck", {
    Text = "Team check",
    Default = true,
})

BlatantDependencyBox:SetupDependencies({
    {Toggles.SilentAim, true}
})

local RageBlatantBox = Tabs.Combat:AddLeftGroupbox("Rage")

RageBlatantBox:AddToggle("Ragebot", {
    Text = "Ragebot",
    Default = false,
    Disabled = typeof(hookfunction) ~= "function",
    DisabledTooltip = "This feature is not available on your executor.",
})

local RageDependencyBox = RageBlatantBox:AddDependencyBox()

RageDependencyBox:AddSlider("RageDelay", {
    Text = "Delay",
    Default = 0.01,
    Min = 0,
    Max = 1,
    Rounding = 3
})

RageDependencyBox:AddDropdown("RageHitPart", {
    Text = "Target part",
    Values = {
        "UpperTorso",
        "Head",
        "LeftLowerArm",
        "LowerTorso",
        "RightHand",
        "RightLowerArm",
        "LeftFoot",
        "LeftHand",
        "RightFoot",
        "RightLowerLeg",
        "LeftLowerLeg",
        "RightUpperArm",
        "LeftUpperArm",
        "UpperTorso",
        "RightUpperLeg",
        "LeftUpperLeg"
    },
    Default = "Head",
    Multi = false,
})

RageDependencyBox:AddToggle("RagebotVisibleCheck", {
    Text = "Visible check",
    Default = false,
})

RageDependencyBox:AddToggle("RagebotTeamCheck", {
    Text = "Team check",
    Default = true,
})

RageDependencyBox:AddToggle("RagebotWallCheck", {
    Text = "Wall check",
    Default = false,
})

RageDependencyBox:SetupDependencies({
    {Toggles.Ragebot , true}
})

pcall(function() Dump.recordError("load", "06-combat: end") end)

pcall(function() Dump.recordError("load", "07-visuals: start") end)

local VisualsESPBox = Tabs.Visuals:AddLeftGroupbox("ESP")
local VisualsDetailsBox = Tabs.Visuals:AddRightGroupbox("Info")

VisualsESPBox:AddToggle("ESPEnabled", {
    Text = "Enabled",
    Default = false,
})

VisualsESPBox:AddDropdown("ESPBoxType", {
    Text = "Box",
    Values = {"2D Box", "3D Box", "Corner Box", "Disabled"},
    Default = "2D Box",
})

VisualsESPBox:AddToggle("ESPName", {
    Text = "Name",
    Default = false,
})

VisualsESPBox:AddToggle("ESPTeamCheck", {
    Text = "Enemies",
    Default = true,
})

VisualsESPBox:AddSlider("ESPMaxDistance", {
    Text = "Range",
    Default = 2000,
    Min = 50,
    Max = 5000,
    Rounding = 0,
})

VisualsESPBox:AddLabel():AddColorPicker("ESPNameColor", {
    Default = Color3.new(1, 1, 1),
    Title = "Name colour",
})

VisualsDetailsBox:AddToggle("ESPHealth", {
    Text = "Health",
    Default = false,
})

VisualsDetailsBox:AddToggle("ESPDistance", {
    Text = "Distance",
    Default = false,
})

VisualsDetailsBox:AddToggle("ESPTracer", {
    Text = "Tracer",
    Default = false,
})

VisualsDetailsBox:AddDropdown("ESPTracerOrigin", {
    Text = "Origin",
    Values = {"Bottom", "Top", "Center", "Mouse"},
    Default = "Bottom",
})

VisualsDetailsBox:AddToggle("ESPSkeleton", {
    Text = "Skeleton",
    Default = false,
})

VisualsDetailsBox:AddToggle("ESPTeamColors", {
    Text = "Teams",
    Default = true,
})

VisualsDetailsBox:AddSlider("ESPLineThickness", {
    Text = "Lines",
    Default = 1,
    Min = 1,
    Max = 4,
    Rounding = 0,
})

VisualsDetailsBox:AddSlider("ESPTextSize", {
    Text = "Text",
    Default = 13,
    Min = 10,
    Max = 20,
    Rounding = 0,
})

VisualsDetailsBox:AddLabel():AddColorPicker("ESPEnemyColor", {
    Default = Color3.fromRGB(0, 112, 112),
    Title = "Enemy color",
})

VisualsDetailsBox:AddLabel():AddColorPicker("ESPTeamColor", {
    Default = Color3.fromRGB(179, 179, 179),
    Title = "Team color",
})

local TEAM_COLORS = {
    ["Terrorists"] = Color3.fromRGB(204, 170, 80),
    ["Counter-Terrorists"] = Color3.fromRGB(100, 149, 200),
}

pcall(function() Dump.recordError("load", "07-visuals: end") end)

pcall(function() Dump.recordError("load", "08-esp: start") end)

local DEFAULT_ESP_COLOR = Color3.fromRGB(204, 204, 204)

local function getPlayerTeamColor(player)
    local team = get_player_team(player)
    if team == get_player_team(LocalPlayer) and Options.ESPTeamColor then
        return Options.ESPTeamColor.Value
    end
    if Toggles.ESPTeamColors and Toggles.ESPTeamColors.Value and team and TEAM_COLORS[team] then
        return TEAM_COLORS[team]
    end
    return Options.ESPEnemyColor and Options.ESPEnemyColor.Value or DEFAULT_ESP_COLOR
end

getgenv().esplib_get_color = function(character)
    local player = Players:GetPlayerFromCharacter(character)
    if not player then return DEFAULT_ESP_COLOR end
    return getPlayerTeamColor(player)
end

getgenv().esplib = {
    box = {
        enabled = false,
        type = "2D",
        padding = 1.15,
        fill = Color3.fromRGB(204, 204, 204),
        outline = Color3.fromRGB(15, 15, 15),
        color = Color3.fromRGB(204, 204, 204),
    },
    healthbar = {
        enabled = false,
        fill = Color3.fromRGB(0, 112, 112),
        outline = Color3.new(0, 0, 0),
        position = "Top",
    },
    name = {
        enabled = false,
        fill = Color3.new(1, 1, 1),
        size = 13,
    },
    distance = {
        enabled = false,
        fill = Color3.new(1, 1, 1),
        size = 13,
    },
    tracer = {
        enabled = false,
        fill = Color3.new(1, 1, 1),
        outline = Color3.new(0, 0, 0),
        from = "bottom",
    },
    skeleton = {
        enabled = false,
        color = Color3.new(1, 1, 1),
        thickness = 2,
        transparency = 1,
    }
}

local esplib = getgenv().esplib

pcall(function() Dump.recordError("load", "08-esp: config done") end)

local espinstances: {[any]: any} = {}
getgenv().esplib_instances = espinstances

local espfunctions: {[string]: any} = {}

local run_service = game:GetService("RunService")
local players = game:GetService("Players")
local user_input_service = game:GetService("UserInputService")

local camera = workspace.CurrentCamera
if not camera then
    camera = workspace:WaitForChild("Camera", 10)
end

local abs = math.abs
local huge = math.huge
local min_fn = math.min
local floor = math.floor
local clamp = math.clamp

local SKELETON_BONES_R6 = {
    {"Head", "Torso"},
    {"Torso", "Left Arm"},
    {"Torso", "Right Arm"},
    {"Torso", "Left Leg"},
    {"Torso", "Right Leg"},
}

local SKELETON_BONES_R15 = {
    {"Head", "UpperTorso"},
    {"UpperTorso", "LowerTorso"},
    {"UpperTorso", "LeftUpperArm"},
    {"LeftUpperArm", "LeftLowerArm"},
    {"LeftLowerArm", "LeftHand"},
    {"UpperTorso", "RightUpperArm"},
    {"RightUpperArm", "RightLowerArm"},
    {"RightLowerArm", "RightHand"},
    {"LowerTorso", "LeftUpperLeg"},
    {"LeftUpperLeg", "LeftLowerLeg"},
    {"LeftLowerLeg", "LeftFoot"},
    {"LowerTorso", "RightUpperLeg"},
    {"RightUpperLeg", "RightLowerLeg"},
    {"RightLowerLeg", "RightFoot"},
}

local AABB_CORNER_SIGNS = {
    {0,0,0}, {1,0,0}, {0,1,0}, {1,1,0},
    {0,0,1}, {1,0,1}, {0,1,1}, {1,1,1},
}

local BOX_3D_EDGES = {
    {1,2},{2,4},{4,3},{3,1},
    {5,6},{6,8},{8,7},{7,5},
    {1,5},{2,6},{3,7},{4,8},
}

local WorldToViewportPoint = camera.WorldToViewportPoint

local boxCfg = esplib.box
local healthCfg = esplib.healthbar
local nameCfg = esplib.name
local distCfg = esplib.distance
local tracerCfg = esplib.tracer
local skeletonCfg = esplib.skeleton

local headCfg = esplib.headcircle or { enabled = false }

local partHalfExtentCache: {[any]: any} = {}
setmetatable(partHalfExtentCache, { __mode = "k" })

local BOX_EXTREMITY_PARTS = {
    Head = true, HumanoidRootPart = true,

    Torso = true,
    ["Left Arm"] = true, ["Right Arm"] = true,
    ["Left Leg"] = true, ["Right Leg"] = true,

    UpperTorso = true, LowerTorso = true,
    LeftHand = true, RightHand = true,
    LeftFoot = true, RightFoot = true,
    LeftUpperArm = true, RightUpperArm = true,
    LeftUpperLeg = true, RightUpperLeg = true,
}

pcall(function() Dump.recordError("load", "08-esp: helpers") end)

esplib.teammateCache = setmetatable({}, { __mode = "k" })
esplib.ctArmour = { Helmet = true, HeadCover = true }
esplib.tArmour = { Balaclava = true }

function esplib.side_of(character)
    if not character then return nil end

    local cached = esplib.teammateCache[character]
    if cached then return cached end

    local armour = character:FindFirstChild("CharacterArmor")
    if not armour then return nil end

    for _, part in ipairs(armour:GetChildren()) do
        if esplib.ctArmour[part.Name] then
            esplib.teammateCache[character] = "CT"
            return "CT"
        end
        if esplib.tArmour[part.Name] then
            esplib.teammateCache[character] = "T"
            return "T"
        end
    end
    return nil
end

function esplib.is_teammate(character)
    local theirs = esplib.side_of(character)
    if not theirs then return false end

    local mine = esplib.side_of(LocalPlayer.Character)
    if not mine then return false end

    return theirs == mine
end

local function get_part_half_extent(part)
    local padding = boxCfg.padding
    local cache = partHalfExtentCache[part]

    if not cache or cache.padding ~= padding then
        local size = part.Size
        cache = {
            hx = size.X * 0.5 * padding,
            hy = size.Y * 0.5 * padding,
            hz = size.Z * 0.5 * padding,
            padding = padding,
        }
        partHalfExtentCache[part] = cache
    end

    return cache.hx, cache.hy, cache.hz
end

local function compute_world_aabb(parts)
    local minX, minY, minZ = huge, huge, huge
    local maxX, maxY, maxZ = -huge, -huge, -huge

    for i = 1, #parts do
        local part = parts[i]

        if not part.Parent then
            continue
        end
        local hx, hy, hz = get_part_half_extent(part)

        local px, py, pz, r00, r01, r02, r10, r11, r12, r20, r21, r22 = part.CFrame:GetComponents()

        local ehx = abs(r00) * hx + abs(r01) * hy + abs(r02) * hz
        local ehy = abs(r10) * hx + abs(r11) * hy + abs(r12) * hz
        local ehz = abs(r20) * hx + abs(r21) * hy + abs(r22) * hz

        local x1, x2 = px - ehx, px + ehx
        local y1, y2 = py - ehy, py + ehy
        local z1, z2 = pz - ehz, pz + ehz

        if x1 < minX then minX = x1 end
        if y1 < minY then minY = y1 end
        if z1 < minZ then minZ = z1 end
        if x2 > maxX then maxX = x2 end
        if y2 > maxY then maxY = y2 end
        if z2 > maxZ then maxZ = z2 end
    end

    if minX == huge then
        return nil
    end

    return minX, minY, minZ, maxX, maxY, maxZ
end

local function project_aabb_to_screen(minX, minY, minZ, maxX, maxY, maxZ)
    local sMinX, sMinY = huge, huge
    local sMaxX, sMaxY = -huge, -huge
    local onscreen = false

    for i = 1, 8 do
        local s = AABB_CORNER_SIGNS[i]
        local wx = s[1] == 0 and minX or maxX
        local wy = s[2] == 0 and minY or maxY
        local wz = s[3] == 0 and minZ or maxZ

        local pos, visible = WorldToViewportPoint(camera, Vector3.new(wx, wy, wz))
        if visible then
            onscreen = true
            local x, y = pos.X, pos.Y
            if x < sMinX then sMinX = x end
            if y < sMinY then sMinY = y end
            if x > sMaxX then sMaxX = x end
            if y > sMaxY then sMaxY = y end
        end
    end

    if not onscreen then
        return nil, nil, false
    end

    return Vector2.new(sMinX, sMinY), Vector2.new(sMaxX, sMaxY), true
end

local function project_aabb_corners_3d(minX, minY, minZ, maxX, maxY, maxZ)
    local screenCorners = {}
    local cornerVisible = {}
    local onscreen = false

    for i = 1, 8 do
        local s = AABB_CORNER_SIGNS[i]
        local wx = s[1] == 0 and minX or maxX
        local wy = s[2] == 0 and minY or maxY
        local wz = s[3] == 0 and minZ or maxZ

        local pos, visible = WorldToViewportPoint(camera, Vector3.new(wx, wy, wz))
        screenCorners[i] = Vector2.new(pos.X, pos.Y)
        cornerVisible[i] = visible
        if visible then onscreen = true end
    end

    return screenCorners, onscreen, cornerVisible
end

local function get_instance_color(instance, colorGetter)
    if colorGetter then
        return colorGetter(instance)
    end
    return boxCfg.fill
end

local function ensure_character_parts(instance, data)
    if data.partlist then
        return data.partlist
    end

    local list = {}

    local indexMap = {}

    local function addPart(p)
        if p:IsA("BasePart") and not indexMap[p] then
            list[#list + 1] = p
            indexMap[p] = #list

            local conn
            conn = p:GetPropertyChangedSignal("Size"):Connect(function()
                partHalfExtentCache[p] = nil
            end)
            data.sizeConns = data.sizeConns or {}
            data.sizeConns[p] = conn
        end
    end

    local function removePart(p)
        local idx = indexMap[p]
        if idx then
            local lastIdx = #list
            local lastPart = list[lastIdx]
            list[idx] = lastPart
            indexMap[lastPart] = idx
            list[lastIdx] = nil
            indexMap[p] = nil

            if data.sizeConns and data.sizeConns[p] then
                data.sizeConns[p]:Disconnect()
                data.sizeConns[p] = nil
            end
        end
    end

    if instance:IsA("Model") then

        local wanted = BOX_EXTREMITY_PARTS
        local found = 0
        for _, p in next, instance:GetChildren() do
            if wanted[p.Name] then
                addPart(p)
                found += 1
            end
        end

        if found == 0 then
            for _, p in next, instance:GetDescendants() do
                if wanted[p.Name] then
                    addPart(p)
                    found += 1
                end
            end
        end

        data.partConnAdd = instance.DescendantAdded:Connect(function(p)
            if wanted[p.Name] then addPart(p) end
        end)
        data.partConnRemove = instance.DescendantRemoving:Connect(removePart)
    elseif instance:IsA("BasePart") then
        addPart(instance)
    end

    data.partlist = list
    return list
end

function espfunctions.add_box(instance)
    if not instance or (espinstances[instance] and espinstances[instance].box) then return end

    local box = {}

    local outline = Drawing.new("Square")
    outline.Thickness = 2
    outline.Filled = false
    outline.Transparency = 0.5
    outline.Visible = false

    local fill = Drawing.new("Square")
    fill.Thickness = 1
    fill.Filled = false
    fill.Transparency = 0.85
    fill.Visible = false

    box.outline = outline
    box.fill = fill
    box.corner_fill = {}
    box.corner_outline = {}

    box.ensureCorners = function()
        if #box.corner_outline > 0 then return end
        for i = 1, 8 do
            local o = Drawing.new("Line")
            o.Thickness = 2
            o.Transparency = 0.5
            o.Visible = false

            local f = Drawing.new("Line")
            f.Thickness = 1
            f.Transparency = 0.85
            f.Visible = false

            box.corner_fill[i] = f
            box.corner_outline[i] = o
        end
    end

    box.box_3d_lines = {}
    box.ensure3D = function()
        if #box.box_3d_lines > 0 then return box.box_3d_lines end
        for i = 1, 12 do
            local line = Drawing.new("Line")
            line.Thickness = 1
            line.Transparency = 0.85
            line.Visible = false
            box.box_3d_lines[i] = line
        end
        return box.box_3d_lines
    end

    espinstances[instance] = espinstances[instance] or {}
    espinstances[instance].box = box
end

function espfunctions.add_healthbar(instance)
    if not instance or (espinstances[instance] and espinstances[instance].healthbar) then return end

    local outline = Drawing.new("Square")
    outline.Thickness = 1
    outline.Filled = true
    outline.Transparency = 1

    local fill = Drawing.new("Square")
    fill.Filled = true
    fill.Transparency = 1

    espinstances[instance] = espinstances[instance] or {}
    espinstances[instance].healthbar = {
        outline = outline,
        fill = fill,
    }
end

function espfunctions.add_name(instance)
    if not instance or (espinstances[instance] and espinstances[instance].name) then return end

    local text = Drawing.new("Text")
    text.Center = true
    text.Outline = true
    text.Font = 1
    text.Transparency = 1

    espinstances[instance] = espinstances[instance] or {}
    espinstances[instance].name = text
end

function espfunctions.add_distance(instance)
    if not instance or (espinstances[instance] and espinstances[instance].distance) then return end

    local text = Drawing.new("Text")
    text.Center = true
    text.Outline = true
    text.Font = 1
    text.Transparency = 1

    espinstances[instance] = espinstances[instance] or {}
    espinstances[instance].distance = text
end

function espfunctions.add_tracer(instance)
    if not instance or (espinstances[instance] and espinstances[instance].tracer) then return end

    local outline = Drawing.new("Line")
    outline.Thickness = 3
    outline.Transparency = 1

    local fill = Drawing.new("Line")
    fill.Thickness = 1
    fill.Transparency = 1

    espinstances[instance] = espinstances[instance] or {}
    espinstances[instance].tracer = {
        outline = outline,
        fill = fill,
    }
end

function espfunctions.add_skeleton(instance, options)
    if not instance or (espinstances[instance] and espinstances[instance].skeleton) then return end

    if not skeletonCfg.enabled then return end

    options = options or {}
    local thickness = options.thickness or skeletonCfg.thickness

    local isR15 = instance:FindFirstChild("UpperTorso") ~= nil
    local boneNames = isR15 and SKELETON_BONES_R15 or SKELETON_BONES_R6

    local lines = {}
    local bone_parts = {}

    for i = 1, #boneNames do
        local line = Drawing.new("Line")
        line.Thickness = thickness
        line.Transparency = 1
        line.Visible = false
        lines[i] = line

        local partA = instance:FindFirstChild(boneNames[i][1])
        local partB = instance:FindFirstChild(boneNames[i][2])
        bone_parts[i] = { partA, partB }
    end

    espinstances[instance] = espinstances[instance] or {}
    espinstances[instance].skeleton = {
        lines = lines,
        bone_parts = bone_parts,
        screenCache = {},
    }
end

local function hide_all(data)

    if data.hidden then return end
    data.hidden = true

    if data.box then
        data.box.outline.Visible = false
        data.box.fill.Visible = false
        local cf, co, l3 = data.box.corner_fill, data.box.corner_outline, data.box.box_3d_lines
        for i = 1, #cf do cf[i].Visible = false end
        for i = 1, #co do co[i].Visible = false end
        for i = 1, #l3 do l3[i].Visible = false end
    end
    if data.healthbar then
        data.healthbar.outline.Visible = false
        data.healthbar.fill.Visible = false
    end
    if data.name then data.name.Visible = false end
    if data.distance then data.distance.Visible = false end
    if data.tracer then
        data.tracer.outline.Visible = false
        data.tracer.fill.Visible = false
    end
    if data.skeleton then
        local lines = data.skeleton.lines
        for i = 1, #lines do lines[i].Visible = false end
    end
    if data.headcircle then data.headcircle.Visible = false end
end

local function cleanup_instance(instance, data)
    if data.box then
        data.box.outline:Remove()
        data.box.fill:Remove()
        for _, line in next, (data.box.corner_fill) do line:Remove() end
        for _, line in next, (data.box.corner_outline) do line:Remove() end
        for _, line in next, (data.box.box_3d_lines) do line:Remove() end
    end
    if data.healthbar then
        data.healthbar.outline:Remove()
        data.healthbar.fill:Remove()
    end
    if data.name then data.name:Remove() end
    if data.distance then data.distance:Remove() end
    if data.tracer then
        data.tracer.outline:Remove()
        data.tracer.fill:Remove()
    end
    if data.skeleton then
        for _, line in next, (data.skeleton.lines) do line:Remove() end
    end
    if data.headcircle then data.headcircle:Remove() end

    if data.partConnAdd then data.partConnAdd:Disconnect() end
    if data.partConnRemove then data.partConnRemove:Disconnect() end
    if data.sizeConns then
        for _, conn in next, (data.sizeConns) do
            conn:Disconnect()
        end
    end
end

local function get_cached_screen_pos(cache, part)
    local cached = cache[part]
    if cached then
        return cached[1], cached[2]
    end
    local pos, vis = WorldToViewportPoint(camera, part.Position)
    local sp = Vector2.new(pos.X, pos.Y)
    cache[part] = { sp, vis }
    return sp, vis
end

pcall(function() Dump.recordError("load", "08-esp: before render loop") end)

local espWasDrawing = false
local espFrame = 0

run_service.RenderStepped:Connect(function()
    espFrame += 1
    ParsaProfiler.tickFrame()

    -- Cap heavy Drawing/AABB/skeleton updates to every other frame.
    if espFrame % 2 ~= 0 then
        return
    end
    local _prof = ParsaProfiler.begin("esp: draw")

    local boxEnabled = boxCfg.enabled
    local boxType = boxCfg.type
    local healthEnabled = healthCfg.enabled
    local nameEnabled = nameCfg.enabled
    local distEnabled = distCfg.enabled
    local tracerEnabled = tracerCfg.enabled
    local skeletonEnabled = skeletonCfg.enabled
    local headEnabled = headCfg and headCfg.enabled

    local anyEnabled = boxEnabled or healthEnabled or nameEnabled or distEnabled
        or tracerEnabled or skeletonEnabled or headEnabled

    if not anyEnabled then
        if espWasDrawing then
            espWasDrawing = false
            for _, data in next, espinstances do
                hide_all(data)
            end
        end
        ParsaProfiler.finish(_prof)
        return
    end
    espWasDrawing = true

    camera = Workspace.CurrentCamera
    if not camera then
        ParsaProfiler.finish(_prof)
        return
    end

    local spectating = getgenv().ParsaIsSpectating
    if spectating and spectating() then
        if espWasDrawing then
            espWasDrawing = false
            for _, data in next, espinstances do
                hide_all(data)
            end
        end
        ParsaProfiler.finish(_prof)
        return
    end

    local camPos = camera.CFrame.Position
    local colorGetter = getgenv().esplib_get_color
    local vp = camera.ViewportSize
    local tracerFrom = tracerCfg.from

    local localTeamThisFrame = get_player_team(LocalPlayer)

    for instance, data in next, espinstances do
        if not instance or not instance.Parent then
            cleanup_instance(instance, data)
            espinstances[instance] = nil
            continue
        end

        if instance:IsA("Model") and not (instance.PrimaryPart or instance:FindFirstChild("HumanoidRootPart") or instance:FindFirstChild("Head")) then
            hide_all(data)
            continue
        end

        if not data.humanoid or not data.humanoid.Parent then
            data.humanoid = instance:FindFirstChildOfClass("Humanoid")
        end
        local humanoid = data.humanoid

        local parentName = instance.Parent and instance.Parent.Name
        local isDead = (humanoid ~= nil and humanoid.Health <= 0)
            or instance:GetAttribute("Dead") == true
            or parentName == "Debris"

        if isDead then
            hide_all(data)
            continue
        end

        if instance:IsA("Model") then

            local root = data.root
            if not root or not root.Parent then
                root = instance.PrimaryPart
                    or instance:FindFirstChild("HumanoidRootPart")
                    or instance:FindFirstChild("Head")
                data.root = root
            end

            if root and Options.ESPMaxDistance
                and (camPos - root.Position).Magnitude > Options.ESPMaxDistance.Value then
                hide_all(data)
                continue
            end

            if Toggles.ESPTeamCheck.Value then
                local player = data.player or players:GetPlayerFromCharacter(instance)
                data.player = player
                local playerTeam = player and get_player_team(player)

                if not playerTeam then
                    local parent = instance.Parent
                    local folderName = parent and parent.Name
                    if folderName == "Terrorists"
                        or folderName == "Counter-Terrorists" then
                        playerTeam = folderName
                    end
                end

                if not playerTeam or not localTeamThisFrame then
                    if esplib.is_teammate(instance) then
                        hide_all(data)
                        continue
                    end
                end

                if playerTeam and localTeamThisFrame
                    and playerTeam == localTeamThisFrame then
                    hide_all(data)
                    continue
                end
            end
        end

        local needBox = boxEnabled and data.box ~= nil
        local needHealthbar = healthEnabled and data.healthbar ~= nil
        local needName = nameEnabled and data.name ~= nil
        local needDistance = distEnabled and data.distance ~= nil
        local needTracer = tracerEnabled and data.tracer ~= nil
        local needSkeleton = skeletonEnabled and data.skeleton ~= nil
        local needHeadcircle = headEnabled and data.headcircle ~= nil

        if data.box and not needBox then
            data.box.outline.Visible = false
            data.box.fill.Visible = false
            local cf, co, l3 = data.box.corner_fill, data.box.corner_outline, data.box.box_3d_lines
            for i = 1, 8 do
                if cf[i] then cf[i].Visible = false end
                if co[i] then co[i].Visible = false end
            end
            for i = 1, #l3 do l3[i].Visible = false end
        end
        if data.healthbar and not needHealthbar then
            data.healthbar.outline.Visible = false
            data.healthbar.fill.Visible = false
        end
        if data.name and not needName then
            data.name.Visible = false
        end
        if data.distance and not needDistance then
            data.distance.Visible = false
        end
        if data.tracer and not needTracer then
            data.tracer.outline.Visible = false
            data.tracer.fill.Visible = false
        end
        if data.skeleton and not needSkeleton then
            local lines = data.skeleton.lines
            for i = 1, #lines do lines[i].Visible = false end
        end
        if data.headcircle and not needHeadcircle then
            data.headcircle.Visible = false
        end

        if not (needBox or needHealthbar or needName or needDistance or needTracer or needSkeleton or needHeadcircle) then
            continue
        end

        if not data.colorTick or espFrame - data.colorTick > 30 then
            data.colorTick = espFrame
            data.teamColor = get_instance_color(instance, colorGetter)
        end

        data.hidden = false

        local teamColor = data.teamColor or DEFAULT_ESP_COLOR

        if data.root then
            local distance = (camPos - data.root.Position).Magnitude
            if distance > 150 and (espFrame + (data.stagger or 0)) % 3 ~= 0 then
                continue
            end
            if not data.stagger then

                data.stagger = math.random(0, 2)
            end
        end

        if data.root then
            local rootPos, rootVisible = WorldToViewportPoint(camera, data.root.Position)
            if not rootVisible then

                hide_all(data)
                continue
            end

            local margin = 250
            if rootPos.X < -margin or rootPos.X > vp.X + margin
                or rootPos.Y < -margin or rootPos.Y > vp.Y + margin then
                hide_all(data)
                continue
            end
        end

        local parts = ensure_character_parts(instance, data)

        local min, max, onscreen = nil, nil, false
        local corners_3d, _onscreen_3d, corner_vis_3d = nil, false, nil

        if needBox or needHealthbar or needName or needDistance or needTracer then
            local _pa = ParsaProfiler.begin("esp: aabb build")
            local aMinX, aMinY, aMinZ, aMaxX, aMaxY, aMaxZ = compute_world_aabb(parts)
            ParsaProfiler.finish(_pa)
            if aMinX then
                local _pp = ParsaProfiler.begin("esp: project")
                min, max, onscreen = project_aabb_to_screen(aMinX, aMinY, aMinZ, aMaxX, aMaxY, aMaxZ)
                ParsaProfiler.finish(_pp)
                if needBox and boxType == "3D" then
                    corners_3d, _onscreen_3d, corner_vis_3d = project_aabb_corners_3d(aMinX, aMinY, aMinZ, aMaxX, aMaxY, aMaxZ)
                end
            end
        end

        if data.box then
            local box = data.box

            if needBox and onscreen then
                local x, y = min.X, min.Y
                local w, h = (max - min).X, (max - min).Y
                local len = min_fn(w, h) * 0.25

                if boxType == "2D" then
                    box.outline.Position = min
                    box.outline.Size = max - min
                    box.outline.Color = boxCfg.outline
                    box.outline.Visible = true

                    box.fill.Position = min
                    box.fill.Size = max - min
                    box.fill.Color = teamColor
                    box.fill.Visible = true

                    local cf, co, l3 = box.corner_fill, box.corner_outline, box.box_3d_lines
                    for i = 1, 8 do
                if cf[i] then cf[i].Visible = false end
                if co[i] then co[i].Visible = false end
            end
                    for i = 1, #l3 do l3[i].Visible = false end

                elseif boxType == "Corner" then
                    local corners = {
                        {Vector2.new(x, y),             Vector2.new(x + len, y)},
                        {Vector2.new(x, y),             Vector2.new(x, y + len)},
                        {Vector2.new(x + w - len, y),   Vector2.new(x + w, y)},
                        {Vector2.new(x + w, y),         Vector2.new(x + w, y + len)},
                        {Vector2.new(x, y + h),         Vector2.new(x + len, y + h)},
                        {Vector2.new(x, y + h - len),   Vector2.new(x, y + h)},
                        {Vector2.new(x + w - len, y + h), Vector2.new(x + w, y + h)},
                        {Vector2.new(x + w, y + h - len), Vector2.new(x + w, y + h)},
                    }

                    if box.ensureCorners then box.ensureCorners() end

                    for i = 1, 8 do
                        local from, to = corners[i][1], corners[i][2]
                        local dir = (to - from).Unit
                        box.corner_outline[i].From = from - dir
                        box.corner_outline[i].To = to + dir
                        box.corner_outline[i].Color = boxCfg.outline
                        box.corner_outline[i].Visible = true

                        box.corner_fill[i].From = from
                        box.corner_fill[i].To = to
                        box.corner_fill[i].Color = teamColor
                        box.corner_fill[i].Visible = true
                    end

                    box.outline.Visible = false
                    box.fill.Visible = false
                    for i = 1, #box.box_3d_lines do box.box_3d_lines[i].Visible = false end

                elseif boxType == "3D" then

                    if box.ensure3D then box.ensure3D() end
                    if corners_3d and #corners_3d == 8 and corner_vis_3d then
                        for i = 1, 12 do
                            local edge = BOX_3D_EDGES[i]
                            local a, b = edge[1], edge[2]

                            if corner_vis_3d[a] and corner_vis_3d[b] then
                                box.box_3d_lines[i].From = corners_3d[a]
                                box.box_3d_lines[i].To = corners_3d[b]
                                box.box_3d_lines[i].Color = teamColor
                                box.box_3d_lines[i].Visible = true
                            else
                                box.box_3d_lines[i].Visible = false
                            end
                        end
                    else
                        for i = 1, #box.box_3d_lines do box.box_3d_lines[i].Visible = false end
                    end

                    box.outline.Visible = false
                    box.fill.Visible = false
                    for i = 1, 8 do
                        if box.corner_fill[i] then box.corner_fill[i].Visible = false end
                        if box.corner_outline[i] then box.corner_outline[i].Visible = false end
                    end
                end
            else
                box.outline.Visible = false
                box.fill.Visible = false
                for i = 1, 8 do
                    if box.corner_fill[i] then box.corner_fill[i].Visible = false end
                    if box.corner_outline[i] then box.corner_outline[i].Visible = false end
                end
                for i = 1, #box.box_3d_lines do box.box_3d_lines[i].Visible = false end
            end
        end

        if data.healthbar then
            local outline, fill = data.healthbar.outline, data.healthbar.fill

            if not needHealthbar or not onscreen then
                outline.Visible = false
                fill.Visible = false
            else
                if humanoid then
                    local height = max.Y - min.Y
                    local padding = 1
                    local x = min.X - 3 - 1 - padding
                    local y = min.Y - padding
                    local health = clamp(humanoid.Health / humanoid.MaxHealth, 0, 1)
                    local fillheight = height * health

                    outline.Color = healthCfg.outline
                    outline.Position = Vector2.new(x, y)
                    outline.Size = Vector2.new(1 + 2 * padding, height + 2 * padding)
                    outline.Visible = true

                    fill.Color = healthCfg.fill
                    fill.Position = Vector2.new(x + padding, y + (height + padding) - fillheight)
                    fill.Size = Vector2.new(1, fillheight)
                    fill.Visible = true
                else
                    outline.Visible = false
                    fill.Visible = false
                end
            end
        end

        if data.name then
            if needName and onscreen then
                local text = data.name
                local center_x = (min.X + max.X) / 2
                local y = min.Y - 15

                local name_str = instance.Name
                if humanoid then
                    if not data.player then
                        data.player = players:GetPlayerFromCharacter(instance)
                    end
                    if data.player then name_str = data.player.Name end
                end

                text.Text = name_str
                text.Size = Options.ESPTextSize and Options.ESPTextSize.Value or nameCfg.size
                text.Color = nameCfg.fill
                text.Position = Vector2.new(center_x, y)
                text.Visible = true
            else
                data.name.Visible = false
            end
        end

        if data.distance then
            if needDistance and onscreen then
                local text = data.distance
                local center_x = (min.X + max.X) / 2
                local y = max.Y + 5
                local dist = 999

                if instance:IsA("Model") then
                    local root = instance.PrimaryPart or instance:FindFirstChild("HumanoidRootPart") or instance:FindFirstChild("Head")
                    if root then
                        dist = (camPos - root.Position).Magnitude
                    end
                elseif instance:IsA("BasePart") then
                    dist = (camPos - instance.Position).Magnitude
                end

                text.Text = tostring(floor(dist)) .. "m"
                text.Size = distCfg.size
                text.Color = distCfg.fill
                text.Position = Vector2.new(center_x, y)
                text.Visible = true
            else
                data.distance.Visible = false
            end
        end

        if data.tracer then
            if needTracer and onscreen then
                local outline, fill = data.tracer.outline, data.tracer.fill
                local from_pos

                if tracerFrom == "mouse" then
                    local ml = user_input_service:GetMouseLocation()
                    from_pos = Vector2.new(ml.X, ml.Y)
                elseif tracerFrom == "top" then
                    from_pos = Vector2.new(vp.X / 2, 0)
                elseif tracerFrom == "center" then
                    from_pos = Vector2.new(vp.X / 2, vp.Y / 2)
                else
                    from_pos = Vector2.new(vp.X / 2, vp.Y)
                end

                local to_pos = (min + max) / 2

                outline.From = from_pos
                outline.To = to_pos
                outline.Color = tracerCfg.outline
                outline.Visible = true

                fill.From = from_pos
                fill.To = to_pos
                fill.Color = teamColor
                fill.Visible = true
            else
                data.tracer.outline.Visible = false
                data.tracer.fill.Visible = false
            end
        end

        if data.skeleton then
            if needSkeleton and onscreen then
                local bone_parts = data.skeleton.bone_parts
                local lines = data.skeleton.lines
                local screenCache = data.skeleton.screenCache
                for k in next, screenCache do screenCache[k] = nil end

                for i = 1, #bone_parts do
                    local pair = bone_parts[i]
                    local partA, partB = pair[1], pair[2]
                    local line = lines[i]

                    if partA and partB and partA.Parent and partB.Parent then
                        local posA, visA = get_cached_screen_pos(screenCache, partA)
                        local posB, visB = get_cached_screen_pos(screenCache, partB)

                        if visA and visB then
                            line.From = posA
                            line.To = posB
                            line.Color = teamColor
                            line.Thickness = Options.ESPLineThickness and Options.ESPLineThickness.Value or skeletonCfg.thickness
                            line.Visible = true
                        else
                            line.Visible = false
                        end
                    else
                        line.Visible = false
                    end
                end
            else
                local lines = data.skeleton.lines
                for i = 1, #lines do lines[i].Visible = false end
            end
        end

        if data.headcircle then
            if needHeadcircle and onscreen then
                local circle = data.headcircle
                if not data.head or not data.head.Parent then
                    data.head = instance:FindFirstChild("Head")
                end
                local head = data.head

                if head then
                    local head_pos, visible = WorldToViewportPoint(camera, head.Position)
                    if visible then
                        circle.Position = Vector2.new(head_pos.X, head_pos.Y)
                        circle.Radius = headCfg.radius or 20
                        circle.Color = headCfg.fill
                        circle.Thickness = headCfg.thickness or 2
                        circle.Visible = true
                    else
                        circle.Visible = false
                    end
                else
                    circle.Visible = false
                end
            else
                data.headcircle.Visible = false
            end
        end
    end

    ParsaProfiler.finish(_prof)
end)

pcall(function() Dump.recordError("load", "08-esp: draw loop done") end)

for k, v in next, espfunctions do
    esplib[k] = v
end

pcall(function() Dump.recordError("load", "08-esp: functions exported") end)

local espCharacters: {[any]: any} = {}

local function updateESPSettings()
    local boxType = Options.ESPBoxType.Value
    if boxType == "Disabled" then
        esplib.box.enabled = false
    else
        esplib.box.enabled = Toggles.ESPEnabled.Value
        esplib.box.type = boxType:gsub(" Box", "")
    end

    esplib.name.enabled = Toggles.ESPEnabled.Value and Toggles.ESPName.Value
    esplib.name.fill = Options.ESPNameColor.Value

    esplib.healthbar.enabled = Toggles.ESPEnabled.Value and Toggles.ESPHealth.Value

    esplib.distance.enabled = Toggles.ESPEnabled.Value and Toggles.ESPDistance.Value

    esplib.tracer.enabled = Toggles.ESPEnabled.Value and Toggles.ESPTracer.Value
    esplib.tracer.from = Options.ESPTracerOrigin.Value:lower()

    esplib.skeleton.enabled = Toggles.ESPEnabled.Value and Toggles.ESPSkeleton.Value
end

local function addEspToCharacter(character, player)
    if not character then return end
    if espCharacters[character] then return end

    if not Toggles.ESPEnabled.Value then return end

    if boxCfg.enabled then esplib.add_box(character) end
    if Toggles.ESPName.Value then esplib.add_name(character) end
    if Toggles.ESPHealth.Value then esplib.add_healthbar(character) end
    if Toggles.ESPDistance.Value then esplib.add_distance(character) end
    if Toggles.ESPTracer.Value then esplib.add_tracer(character) end
    if Toggles.ESPSkeleton.Value then
        esplib.add_skeleton(character, { thickness = 2, transparency = 1 })
    end

    espCharacters[character] = { player = player }
end

local function removeEspFromCharacter(character)
    if not character then return end
    local data = espinstances[character]
    if data then
        pcall(function()
            cleanup_instance(character, data)
        end)
        espinstances[character] = nil
    end
    espCharacters[character] = nil
end

local espActive = true

local function setupPlayerEsp(player)
    if player == Players.LocalPlayer then return end

    if player.Character and espActive then
        addEspToCharacter(player.Character, player)
    end

    player.CharacterAdded:Connect(function(character)
        task.wait(0.1)
        if espActive then
            addEspToCharacter(character, player)
        end
    end)

    player.CharacterRemoving:Connect(function(character)
        removeEspFromCharacter(character)
    end)
end

pcall(function() Dump.recordError("load", "08-esp: char helpers") end)

local function refreshAllCharacters()
    for character, _ in next, espCharacters do
        removeEspFromCharacter(character)
    end
    for _, player in next, Players:GetPlayers() do
        if player ~= Players.LocalPlayer and player.Character then
            addEspToCharacter(player.Character, player)
        end
    end
end

pcall(function() Dump.recordError("load", "08-esp: before handlers") end)

local function bindRefresh(registry, name, alsoRefresh)

    local ok, err = pcall(function()
        local control = registry and registry[name]
        if not control then
            error("control not found", 0)
        end
        if typeof(control.OnChanged) ~= "function" then
            error("control has no OnChanged", 0)
        end
        control:OnChanged(function()
            pcall(updateESPSettings)
            if alsoRefresh then
                pcall(refreshAllCharacters)
            end
        end)
    end)

    if not ok then
        pcall(function()
            Dump.recordError("load",
                ("08-esp: bind %s failed -- %s"):format(name, tostring(err)))
        end)
    end
end

bindRefresh(Toggles, "ESPEnabled", true)
bindRefresh(Options, "ESPBoxType")
bindRefresh(Toggles, "ESPName", true)
bindRefresh(Options, "ESPNameColor")
bindRefresh(Toggles, "ESPHealth", true)
bindRefresh(Toggles, "ESPDistance", true)
bindRefresh(Toggles, "ESPTracer", true)
bindRefresh(Options, "ESPTracerOrigin")
bindRefresh(Toggles, "ESPSkeleton", true)

pcall(function()
    for _, player in next, Players:GetPlayers() do
        pcall(setupPlayerEsp, player)
    end
end)

Players.PlayerAdded:Connect(function(player)
    pcall(setupPlayerEsp, player)
end)

pcall(updateESPSettings)

local function clearAllEsp()
    for character, _ in next, espCharacters do
        removeEspFromCharacter(character)
    end
end

local function restoreAllEsp()
    for _, player in next, Players:GetPlayers() do
        if player ~= Players.LocalPlayer and player.Character then
            addEspToCharacter(player.Character, player)
        end
    end
end

pcall(function() Dump.recordError("load", "08-esp: char events") end)

pcall(function()

    local function watchDeath(character)
        if not character then return end

        local function onDead()
            espActive = false
            clearAllEsp()
        end

        local humanoid = character:FindFirstChildOfClass("Humanoid")
        if humanoid then
            humanoid.Died:Connect(onDead)
            return
        end

        character:GetAttributeChangedSignal("Dead"):Connect(function()
            if character:GetAttribute("Dead") == true then
                onDead()
            end
        end)

        task.spawn(function()
            while character.Parent do
                task.wait(0.5)
                local isDead = getgenv().ParsaIsDead
                if isDead and isDead() then
                    onDead()
                    return
                end
            end
        end)

        if character:GetAttribute("Dead") == true then
            onDead()
        end
    end

    LocalPlayer.CharacterRemoving:Connect(function()

        espActive = false
        clearAllEsp()
    end)

    LocalPlayer.CharacterAdded:Connect(function(character)
        task.wait(0.5)
        espActive = true
        restoreAllEsp()
        watchDeath(character)
    end)

    task.spawn(function()
        local wasDead = nil
        while true do
            task.wait(0.5)

            local isDead = getgenv().ParsaIsDead
            local dead
            if isDead then
                dead = isDead()
            else
                local character = LocalPlayer.Character
                dead = character == nil
                    or character:GetAttribute("Dead") == true
            end

            if wasDead == nil then
                wasDead = dead
            elseif dead ~= wasDead then
                wasDead = dead
                if dead then
                    espActive = false
                    clearAllEsp()
                else

                    espActive = true
                    pcall(restoreAllEsp)
                    pcall(refreshAllCharacters)
                    watchDeath(LocalPlayer.Character)
                end
            end
        end
    end)

    watchDeath(LocalPlayer.Character)
end)

pcall(function() Dump.recordError("load", "08-esp: fov circles") end)

local SilentFovCircle = Drawing.new("Circle")
local AimbotFovCircle = Drawing.new("Circle")

pcall(function()
    local startViewport = Workspace.CurrentCamera
        and Workspace.CurrentCamera.ViewportSize
        or Vector2.new(1920, 1080)

    for circle, colour in pairs({
        [SilentFovCircle] = Color3.fromRGB(255, 0, 0),
        [AimbotFovCircle] = Color3.fromRGB(0, 112, 112),
    }) do
        circle.Position = startViewport / 2
        circle.Radius = 70
        circle.Color = colour
        circle.Filled = false
        circle.Thickness = 1
        circle.Visible = false
        pcall(function()
            circle.NumSides = 128
        end)
    end
end)

local originalHitboxSize = setmetatable({}, { __mode = "k" })
local originalHitboxTransparency = setmetatable({}, { __mode = "k" })

local SilentTarget = nil
local AimbotTarget = nil
local RageTarget = nil

local rayParams = RaycastParams.new()

pcall(function()
    rayParams.FilterType = Enum.RaycastFilterType.Exclude
end)
if rayParams.FilterType ~= Enum.RaycastFilterType.Exclude then
    pcall(function()
        rayParams.FilterType = Enum.RaycastFilterType.Blacklist
    end)
end
rayParams.IgnoreWater = true

pcall(function() Dump.recordError("load", "08-esp: before target loop") end)

pcall(function() Dump.recordError("load", "08-esp: target loop") end)

local frameCounter = 0

pcall(function() Dump.recordError("load", "08-esp: isVisible") end)

local function isVisible(target)
    if not target or not target.Parent then return false end

    local currentCamera = Workspace.CurrentCamera
    if not currentCamera then return false end

    local player = LocalPlayer or Players.LocalPlayer
    local character = player and player.Character
    rayParams.FilterDescendantsInstances = character and { character } or {}

    local origin = currentCamera.CFrame.Position
    local result = Workspace:Raycast(origin, target.Position - origin, rayParams)
    if not result then
        return true
    end

    local model = result.Instance and result.Instance:FindFirstAncestorOfClass("Model")
    if not model then
        return false
    end

    return Players:GetPlayerFromCharacter(model) ~= nil
end

local function FindAllTargets()

    local spectating = getgenv().ParsaIsSpectating
    if spectating and spectating() then
        SilentTarget, AimbotTarget, RageTarget = nil, nil, nil
        return
    end

    local camera = Workspace.CurrentCamera

    local localPlayer = Players.LocalPlayer
    local lchar = localPlayer and localPlayer.Character
    if not camera or not lchar or not lchar:FindFirstChild("Head") then
        SilentTarget, AimbotTarget, RageTarget = nil, nil, nil
        return
    end
    local lHeadPos = lchar.Head.Position
    local myTeam = get_player_team(LocalPlayer)
    local screenCenter = camera.ViewportSize / 2

    local sDist, sClose = math.huge, nil
    local aDist, aClose = math.huge, nil
    local rDist, rClose = math.huge, nil

    for _, v in next, Players:GetPlayers() do
        if v == LocalPlayer then continue end
        local char = v.Character
        if not char then continue end
        if char:GetAttribute("Dead") then continue end

        if char.Parent and char.Parent.Name == "Debris" then continue end
        if char:GetAttribute("Invincible") then continue end

        local vTeam = get_player_team(v)

        local isTeam = myTeam ~= nil and vTeam ~= nil and myTeam == vTeam

        if not isTeam and (myTeam == nil or vTeam == nil) then
            isTeam = esplib.is_teammate(char)

        end

        local targetPart = char:FindFirstChild("Head")
            or char:FindFirstChild("UpperTorso")
            or char:FindFirstChild("LowerTorso")
            or char.PrimaryPart
        if not targetPart then continue end

        local _screenPos, onScreen = camera:WorldToViewportPoint(targetPart.Position)

        if Toggles.Ragebot.Value and (not Toggles.RagebotTeamCheck.Value or not isTeam) then
            local rPart = char:FindFirstChild(Options.RageHitPart.Value) or targetPart
            local alive = true
            if Toggles.RagebotVisibleCheck.Value and not onScreen then alive = false end
            if alive and Toggles.RagebotWallCheck.Value and not isVisible(rPart) then alive = false end
            if alive then
                local rd = (lHeadPos - rPart.Position).Magnitude
                if rd < rDist then rDist = rd; rClose = rPart end
            end
        end

        if Toggles.SilentAim.Value and (not Toggles.SilentTeamCheck.Value or not isTeam) then
            local silentPart = char:FindFirstChild(Options.SilentHitPart.Value) or targetPart
            local silentScreenPos, silentOnScreen = camera:WorldToViewportPoint(silentPart.Position)
            if silentOnScreen then
                local sd = (Vector2.new(silentScreenPos.X, silentScreenPos.Y) - screenCenter).Magnitude
                local radius = Toggles.SilentUseFovCircle.Value and SilentFovCircle.Radius or math.huge

                local reachable = Toggles.SilentWallbang.Value or isVisible(silentPart)
                if reachable and sd <= radius and sd < sDist then
                    sDist = sd
                    sClose = silentPart
                end
            end
        end

        if Toggles.Aimbot.Value and onScreen
            and (not Toggles.AimbotTeamCheck.Value or not isTeam) then
            local aimPart = char:FindFirstChild(Options.AimbotHitPart.Value) or targetPart
            local aimScreenPos, aimOnScreen = camera:WorldToViewportPoint(aimPart.Position)
            if aimOnScreen then
                local ad = (Vector2.new(aimScreenPos.X, aimScreenPos.Y) - screenCenter).Magnitude
                local radius = Toggles.AimbotUseFovCircle.Value and AimbotFovCircle.Radius or math.huge
                local reachable = not Toggles.AimbotWallCheck.Value or isVisible(aimPart)
                if reachable and ad <= radius and ad < aDist then
                    aDist = ad
                    aClose = aimPart
                end
            end
        end
    end

    SilentTarget = sClose
    AimbotTarget = aClose
    RageTarget = rClose
end

RunService.RenderStepped:Connect(function()
    frameCounter = frameCounter + 1
    local _prof = ParsaProfiler.begin("esp: targets")
    local camera = Workspace.CurrentCamera
    if not camera then
        SilentTarget, AimbotTarget, RageTarget = nil, nil, nil
        SilentFovCircle.Visible = false
        AimbotFovCircle.Visible = false
        ParsaProfiler.finish(_prof)
        return
    end

    local wantSilentCircle = Toggles.SilentAim.Value and Toggles.SilentUseFovCircle.Value
    local wantAimbotCircle = Toggles.Aimbot.Value and Toggles.AimbotUseFovCircle.Value

    if SilentFovCircle.Visible ~= wantSilentCircle then
        SilentFovCircle.Visible = wantSilentCircle
    end
    if AimbotFovCircle.Visible ~= wantAimbotCircle then
        AimbotFovCircle.Visible = wantAimbotCircle
    end

    if wantSilentCircle then
        SilentFovCircle.Position = camera.ViewportSize / 2
        SilentFovCircle.Radius = Options.SilentFovCircleRadius.Value
    end
    if wantAimbotCircle then
        AimbotFovCircle.Position = camera.ViewportSize / 2
        AimbotFovCircle.Radius = Options.AimbotFovCircleRadius.Value
    end

    local needTargets = Toggles.Aimbot.Value
        or Toggles.SilentAim.Value
        or Toggles.Ragebot.Value

    if needTargets then
        if frameCounter % 3 == 0 then
            FindAllTargets()
        end
    elseif SilentTarget or AimbotTarget or RageTarget then
        SilentTarget, AimbotTarget, RageTarget = nil, nil, nil
    end

    if frameCounter % 15 ~= 0 then
        ParsaProfiler.finish(_prof)
        return
    end

    local localTeam = get_player_team(LocalPlayer)

    for _, player in next, Players:GetPlayers() do

        local character = player.Character
        local hrp = character and (
            character:FindFirstChild("HumanoidRootPart")
            or character:FindFirstChild("UpperTorso")
            or character:FindFirstChild("LowerTorso"))

        if player ~= LocalPlayer and hrp then
            local playerTeam = get_player_team(player)
            local isTeammate = playerTeam ~= nil and localTeam ~= nil and playerTeam == localTeam
            if Toggles.Hitbox.Value and not isTeammate and hitboxsafe then

                if not originalHitboxSize[hrp] then
                    originalHitboxSize[hrp] = hrp.Size
                    originalHitboxTransparency[hrp] = hrp.Transparency
                end

                local base = originalHitboxSize[hrp]
                local scale = Options.HitboxSize.Value / 2
                local wanted = Vector3.new(
                    base.X * scale,
                    base.Y * scale,
                    base.Z * scale)

                if (hrp.Size - wanted).Magnitude > 0.01 then
                    hrp.Size = wanted
                end
                if hrp.Transparency ~= Options.HitboxTransparency.Value then
                    hrp.Transparency = Options.HitboxTransparency.Value
                end
            elseif originalHitboxSize[hrp] then

                local size = originalHitboxSize[hrp]
                if hrp.Size ~= size then
                    hrp.Size = size
                    hrp.Transparency = originalHitboxTransparency[hrp] or 1
                end
                originalHitboxSize[hrp] = nil
                originalHitboxTransparency[hrp] = nil
            end
        end
    end

    ParsaProfiler.finish(_prof)
end)

-- =====================================================
-- OPTIMIZED AIM CORRECTION
-- Uses the already-selected AimbotTarget instead of scanning
-- players again every frame.
-- =====================================================
RunService.RenderStepped:Connect(function()
    if not Toggles.Aimbot or not Toggles.Aimbot.Value then
        return
    end

    local key = Options.AimbotHoldkey
    if key and key.GetState and not key:GetState() then
        return
    end

    local target = AimbotTarget
    if not target or not target.Parent then
        return
    end

    local camera = Workspace.CurrentCamera
    if not camera then return end

    local screenPos, onScreen = camera:WorldToViewportPoint(target.Position)
    if not onScreen or screenPos.Z <= 0 then
        return
    end

    local center = camera.ViewportSize / 2
    local delta = Vector2.new(screenPos.X, screenPos.Y) - center

    -- Dead-zone prevents constant 1-pixel micro corrections.
    if delta.Magnitude < 1 then
        return
    end

    if typeof(mousemoverel) == "function" then
        mousemoverel(delta.X, delta.Y)
    end
end)

local original: {any} = {}
local firerateobjs: {any} = {}

pcall(function() Dump.recordError("load", "08-esp: end") end)

local function beacon(name)
    pcall(function()
        Dump.recordError("load", name)
    end)
end

beacon("09-hooks: start")

local updateCam = nil
local getCurrentEquipped = nil

pcall(function()
    for _, obj in next, getgc(true) do
        if type(obj) == "table" and rawget(obj, "FireRate") then
            pcall(function()
                table.insert(original, table.clone(obj))
                table.insert(firerateobjs, obj)
            end)
        end
        if type(obj) == "table" and rawget(obj, "setWeaponRecoil") then
            pcall(function()
                local oldSetWeaponRecoil
                oldSetWeaponRecoil = hookfunction(obj.setWeaponRecoil, function(...)
                    if Toggles.NoRecoil.Value then
                        return
                    end
                    return oldSetWeaponRecoil(...)
                end)
            end)
        end
        if type(obj) == "function" and getFunctionName(obj) == "calculateRecoilOffset" then
            pcall(function()
                local calculateRecoilOffset
                calculateRecoilOffset = hookfunction(obj, function(...)
                    if Toggles.NoRecoil.Value then
                        return UDim2.new()
                    end
                    return calculateRecoilOffset(...)
                end)
            end)
        end
        if type(obj) == "table" and rawget(obj, "weaponKick") then
            pcall(function()
                local oldweaponkick
                oldweaponkick = hookfunction(obj.weaponKick, function(...)
                    if not Toggles.NoRecoil.Value then
                        return oldweaponkick(...)
                    end

                    return
                end)
            end)
        end

        if type(obj) == "table" and rawget(obj, "getTrueSpread") then
            pcall(function()
                local oldgettruespread
                oldgettruespread = hookfunction(obj.getTrueSpread, function(...)

                    local returns = table.pack(oldgettruespread(...))

                    if not Toggles.NoSpread.Value then
                        return table.unpack(returns, 1, returns.n)
                    end

                    for index = 1, returns.n do
                        local kind = typeof(returns[index])
                        if kind == "Vector3" then
                            returns[index] = Vector3.zero
                        elseif kind == "Vector2" then
                            returns[index] = Vector2.zero
                        elseif kind == "number" then
                            returns[index] = 0
                        end
                    end

                    if not getgenv().ParsaSpreadReported then
                        getgenv().ParsaSpreadReported = true
                        pcall(function()
                            local shape = {}
                            for index = 1, returns.n do
                                table.insert(shape, typeof(returns[index]))
                            end
                            Dump.recordError("hooks",
                                "getTrueSpread returns " .. returns.n .. ": "
                                .. table.concat(shape, ", "))
                        end)
                    end

                    return table.unpack(returns, 1, returns.n)
                end)
            end)
        end

        if type(obj) == "function" and getFunctionName(obj) == "Flash" then
            pcall(function()
                local oldflash
                oldflash = hookfunction(obj, function(...)
                    if Toggles.Antiflashbang.Value then
                        return
                    end
                    return oldflash(...)
                end)
            end)
        end
        if type(obj) == "function" and getFunctionName(obj) == "CreateVoxel" and tostring(getUpvalue(obj, 1)) == "Smoke" then
            pcall(function()
                local oldsmoke
                oldsmoke = hookfunction(obj, function(...)
                    if Toggles.Antismoke.Value then
                        return
                    end
                    return oldsmoke(...)
                end)
            end)
        end
        if type(obj) == 'table' and rawget(obj, "getCurrentEquipped") then
            pcall(function()
                getCurrentEquipped = obj.getCurrentEquipped
            end)
        end
    end
end)

local function resolveUpdateCam()
    if typeof(updateCam) == "function" then return updateCam end

    pcall(function()
        if typeof(getloadedmodules) ~= "function" then return end
        for _, module in ipairs(getloadedmodules()) do
            local name = nil
            pcall(function() name = module.Name end)
            if name == "CameraController" then
                local ok, value = pcall(require, module)
                if ok and type(value) == "table" then
                    local candidate = rawget(value, "updateCamera")
                    if typeof(candidate) == "function" then
                        updateCam = candidate
                        return
                    end
                end
            end
        end
    end)
    if typeof(updateCam) == "function" then return updateCam end

    pcall(function()
        if typeof(getloadedmodules) ~= "function" then return end
        for _, module in ipairs(getloadedmodules()) do
            local ok, value = pcall(require, module)
            if ok and type(value) == "table" then
                local candidate = rawget(value, "updateCamera")
                if typeof(candidate) == "function"
                    and rawget(value, "updateCameraFOV") ~= nil then
                    updateCam = candidate
                    return
                end
            end
        end
    end)
    if typeof(updateCam) == "function" then return updateCam end

    pcall(function()
        for _, obj in next, getgc(true) do
            if type(obj) == "table" then
                local candidate = rawget(obj, "updateCamera")
                if typeof(candidate) == "function" then
                    for _, name in ipairs({
                        "updateCameraFOV", "setPerspective", "clampFOV",
                        "getTargetFOV", "setMouseEnabled", "weaponKick",
                    }) do
                        if rawget(obj, name) ~= nil then
                            updateCam = candidate
                            return
                        end
                    end
                end
            end
        end
    end)
    return updateCam
end

local knownWeapons = setmetatable({}, { __mode = "k" })
local allowHeapScan = true

local function getEquipped()
    local controller = rawget(knownWeapons, "__invController")
    if controller == nil then
        pcall(function()
            if typeof(getloadedmodules) ~= "function" then return end
            for _, module in ipairs(getloadedmodules()) do
                local name = nil
                pcall(function() name = module.Name end)
                if name == "InventoryController" then
                    local ok, value = pcall(require, module)
                    if ok and type(value) == "table"
                        and typeof(rawget(value, "getCurrentEquipped")) == "function" then
                        rawset(knownWeapons, "__invController", value)
                        return
                    end
                end
            end
        end)
        controller = rawget(knownWeapons, "__invController")
    end

    local function usable(candidate)
        if type(candidate) ~= "table" then return false end
        if rawget(candidate, "IsDestroyed") == true then return false end
        return typeof(rawget(candidate, "shoot")) == "function"
            or rawget(candidate, "Rounds") ~= nil
    end

    local function shootable(candidate)
        return usable(candidate)
            and typeof(rawget(candidate, "shoot")) == "function"
    end

    if type(controller) == "table" then

        local ok, result = pcall(function()
            local inv = rawget(controller, "Inventory")
            return type(inv) == "table" and rawget(inv, "CurrentEquipped") or nil
        end)
        if ok and shootable(result) then
            return result
        end

        if type(result) == "table" then
            for _, key in ipairs({ "Weapon", "weapon", "Instance", "Object", "Tool" }) do
                local inner = rawget(result, key)
                if shootable(inner) then
                    return inner
                end
            end

            if usable(result) then
                return result
            end
            for _, key in ipairs({ "Weapon", "weapon", "Instance", "Object", "Tool" }) do
                local inner = rawget(result, key)
                if usable(inner) then
                    return inner
                end
            end
        end
    end

    if getCurrentEquipped then
        local ok, result = pcall(function()
            local total = 12
            for index = 1, total do
                local value = getUpvalue(getCurrentEquipped, index)
                if type(value) == "table" then
                    local equipped = rawget(value, "CurrentEquipped")
                    if type(equipped) == "table" then
                        return equipped
                    end
                end
            end
            return nil
        end)
        if ok and result then
            return result
        end
    end

    local equipped, anyWeapon = nil, nil
    for obj in pairs(knownWeapons) do
        if rawget(obj, "IsDestroyed") ~= true then
            anyWeapon = anyWeapon or obj
            if rawget(obj, "IsEquipped") == true then
                return obj
            end
        else
            knownWeapons[obj] = nil
        end
    end

    if not allowHeapScan then
        return anyWeapon
    end

    pcall(function()
        for _, obj in next, getgc(true) do
            if type(obj) == "table"
                and typeof(rawget(obj, "shoot")) == "function"
                and rawget(obj, "Rounds") ~= nil
                and rawget(obj, "IsDestroyed") ~= true then

                knownWeapons[obj] = true
                anyWeapon = anyWeapon or obj
                if rawget(obj, "IsEquipped") == true then
                    equipped = obj
                end
            end
        end
    end)
    return equipped or anyWeapon
end

local Weapon = nil

local lastHeapScan = 0
local heapScanBackoff = 1

task.spawn(function()
    while true do

        local interval = Toggles.Ragebot and Toggles.Ragebot.Value and 0.2 or 1
        task.wait(interval)

        local _prof = ParsaProfiler.begin("loop: weapon refresh")
        pcall(function()

            if Weapon and rawget(Weapon, "IsEquipped") == true
                and rawget(Weapon, "IsDestroyed") ~= true then
                lastHeapScan = 0
                return
            end

            allowHeapScan = false
            local current = getEquipped()
            if current then
                Weapon = current
                heapScanBackoff = 1
                return
            end

            local now = os.clock()
            if now - lastHeapScan < heapScanBackoff then
                return
            end
            lastHeapScan = now

            allowHeapScan = true
            current = getEquipped()
            allowHeapScan = false

            if current then
                Weapon = current
                heapScanBackoff = 1
            else
                heapScanBackoff = math.min(heapScanBackoff * 2, 15)
            end
        end)
        ParsaProfiler.finish(_prof)
    end
end)

local function reloadWeapon(weapon)
    if type(weapon) ~= "table" then return false end
    local ok, method = pcall(function() return weapon.reload end)
    if not ok or typeof(method) ~= "function" then return false end
    return (pcall(method, weapon))
end

local reloading = false

local function ensureLoaded(weapon)
    if type(weapon) ~= "table" then return false end
    local rounds = rawget(weapon, "Rounds")
    if type(rounds) ~= "number" then
        local ok, value = pcall(function() return weapon.Rounds end)
        rounds = ok and value or nil
    end
    if type(rounds) ~= "number" then return true end

    if rounds > 0 then
        reloading = false
        return true
    end

    if not reloading then
        reloading = true
        task.spawn(function()
            reloadWeapon(weapon)

            task.wait(2)
            reloading = false
        end)
    end
    return false
end

local oldUpdateCam
local aimbotHooked = false

local function installAimbotHook()
    if aimbotHooked then return true end
    if typeof(resolveUpdateCam()) ~= "function" then return false end

    local ok, err = pcall(function()
        oldUpdateCam = hookfunction(updateCam, function(p1, p2, ...)
            local _prof = ParsaProfiler.begin("hook: updateCamera")

            if not ParsaAimbotArmed or not AimbotTarget then
                ParsaProfiler.finish(_prof)
                return oldUpdateCam(p1, p2, ...)
            end

            local aimPos = nil
            local okPos = pcall(function() aimPos = AimbotTarget.Position end)

            if okPos and aimPos then
                if typeof(p1) == "CFrame" then
                    local okLook, look = pcall(CFrame.lookAt, p1.Position, aimPos)
                    if okLook then
                        ParsaProfiler.finish(_prof)
                        return oldUpdateCam(look, p2, ...)
                    end
                elseif typeof(p2) == "CFrame" then
                    local okLook, look = pcall(CFrame.lookAt, p2.Position, aimPos)
                    if okLook then
                        ParsaProfiler.finish(_prof)
                        return oldUpdateCam(p1, look, ...)
                    end
                end
            end

            ParsaProfiler.finish(_prof)

            return oldUpdateCam(p1, p2, ...)
        end)
    end)

    if ok then
        aimbotHooked = true
        pcall(function() print("[aimbot] updateCamera hooked") end)
        return true
    end

    pcall(function()
        Dump.recordError("hooks", "aimbot hook failed: " .. tostring(err))
    end)
    return false
end

-- The old updateCamera hook is intentionally not installed.
-- Aimbot uses the selected target + mousemoverel path above instead.

task.delay(5, function()
    hitboxsafe = true
end)

task.spawn(function()
    repeat
        wait()
    until hitboxsafe

    Library:Notify({
        Title = "Success",
        Description = "Hitbox will now work",
        Time = 4,
    })
end)

task.spawn(function()
    local lastReason = nil
    local function report(reason)

        if reason ~= lastReason then
            lastReason = reason
            if reason then
                pcall(function()
                    Dump.recordError("ragebot", reason)
                end)
            end
        end
    end

    while true do
        task.wait(math.max(Options.RageDelay.Value or 0.02, 1 / 60))
        if not Toggles.Ragebot.Value then
            lastReason = nil
        elseif not RageTarget then
            report("no target (check team/visible/wall filters)")
        elseif not Weapon then
            report("weapon object not found")
        elseif not Weapon.IsEquipped then
            report("weapon not equipped")
        elseif not ensureLoaded(Weapon) then
            report("out of ammo / reloading")
        else
            report(nil)
            local ok, err = pcall(function()
                Weapon:shoot()
            end)
            if not ok then
                report("shoot() failed: " .. tostring(err))
            end
        end
    end
end)

local cachedMouse = nil
pcall(function()
    cachedMouse = LocalPlayer:GetMouse()
end)

task.spawn(function()
    while true do

        task.wait(math.max(Options.TriggerbotDelay.Value or 0, 1 / 60))
        if Toggles.Triggerbot.Value then

            if not cachedMouse then
                pcall(function()
                    cachedMouse = LocalPlayer:GetMouse()
                end)
            end
            local mouse = cachedMouse
            if mouse and mouse.Target then
                local char = mouse.Target:FindFirstAncestorOfClass("Model")
                if not char then continue end

                local player = Players:GetPlayerFromCharacter(char)
                if not player then continue end

                if char:GetAttribute("Dead") then continue end

                if char.Parent and char.Parent.Name == "Debris" then continue end
                if char:GetAttribute("Invincible") then continue end

                local playerTeam = get_player_team(player)
                local localTeam = get_player_team(LocalPlayer)
                if playerTeam ~= nil and localTeam ~= nil and playerTeam == localTeam then
                    continue
                end

                if Weapon and Weapon.IsEquipped and ensureLoaded(Weapon) then
                    Weapon:shoot()
                end
            end
        end
    end
end)

local bulletHooked = false

pcall(function()
    Dump.recordError("hooks", "silent/rage: searching for Bullet class")
end)

task.spawn(function()
    for attempt = 1, 60 do
        if bulletHooked then return end

        local bulletClass
        pcall(function()
            for _, obj in next, getgc(true) do
                if type(obj) == "table"
                    and typeof(rawget(obj, "_performRaycast")) == "function"
                    and rawget(obj, "getTrueSpread") ~= nil then
                    bulletClass = obj
                    break
                end
            end
        end)

        if bulletClass then
            local ok, err = pcall(function()
                local oldRaycast
                oldRaycast = hookfunction(bulletClass._performRaycast, function(...)

                    local _prof = ParsaProfiler.begin("hook: raycast")
                    local returns = table.pack(oldRaycast(...))
                    local result = returns[1]
                    ParsaProfiler.finish(_prof)

                    local target = nil
                    if Toggles.Ragebot.Value and RageTarget then
                        target = RageTarget
                    elseif Toggles.SilentAim.Value and SilentTarget then
                        target = SilentTarget
                    end
                    if not target then
                        return table.unpack(returns, 1, returns.n)
                    end

                    if type(result) ~= "table" then
                        return table.unpack(returns, 1, returns.n)
                    end

                    if not getgenv().ParsaRaycastResultReported then
                        getgenv().ParsaRaycastResultReported = true
                        pcall(function()
                            local fields = {}
                            for key, value in pairs(result) do
                                table.insert(fields,
                                    tostring(key) .. ":" .. typeof(value))
                            end
                            table.sort(fields)
                            Dump.recordError("hooks",
                                "_performRaycast result = { "
                                .. table.concat(fields, ", ") .. " }")

                            local hits = rawget(result, "Hits")
                            if type(hits) == "table" then
                                for _, hit in pairs(hits) do
                                    if type(hit) == "table" then
                                        local inner = {}
                                        for key, value in pairs(hit) do
                                            table.insert(inner,
                                                tostring(key) .. ":" .. typeof(value))
                                        end
                                        table.sort(inner)
                                        Dump.recordError("hooks",
                                            "  Hits[1] = { "
                                            .. table.concat(inner, ", ") .. " }")
                                        break
                                    end
                                end
                            end
                        end)
                    end

                    pcall(function()

                        local hits = rawget(result, "Hits")
                        if type(hits) ~= "table" then return end

                        local aim = target.Position

                        local lastIndex = nil
                        for index, hit in pairs(hits) do
                            if type(hit) == "table" then
                                if lastIndex == nil or index > lastIndex then
                                    lastIndex = index
                                end
                            end
                        end

                        local finalHit = lastIndex and hits[lastIndex]
                        if type(finalHit) ~= "table" then return end

                        if not target.Parent then return end

                        finalHit.Instance = target
                        finalHit.Position = aim
                        if finalHit.Exit ~= nil then
                            finalHit.Exit = false
                        end

                        local origin = rawget(result, "Origin")
                        if typeof(origin) == "Vector3" then
                            local delta = aim - origin
                            local length = delta.Magnitude
                            if length > 0.001 then
                                result.Distance = length
                                result.Direction = delta.Unit

                                local unit = delta.Unit
                                for index, hit in pairs(hits) do
                                    if index ~= lastIndex and type(hit) == "table"
                                        and typeof(hit.Position) == "Vector3" then
                                        local along = (hit.Position - origin):Dot(unit)
                                        if along > length then
                                            hit.Position = origin + unit * (length * 0.5)
                                        end
                                    end
                                end
                            end
                        end
                    end)

                    ParsaProfiler.finish(_prof)
                    return table.unpack(returns, 1, returns.n)
                end)
            end)

            if ok then
                bulletHooked = true
                pcall(function()
                    Dump.recordError("hooks", "silent/rage: Bullet._performRaycast hooked")
                end)
                return
            end

            pcall(function()
                Dump.recordError("hooks", "bullet hook failed: " .. tostring(err))
            end)
        end

        task.wait(attempt < 10 and 0.5 or 2)

        if attempt == 10 then
            pcall(function()
                Dump.recordError("hooks",
                    "silent/rage: Bullet class not found after 5s -- equip a weapon")
            end)
        end
    end

    pcall(function()
        Dump.recordError("hooks",
            "Bullet._performRaycast never found -- silent/rage inactive")
    end)
end)

task.spawn(function()
    while true do
        task.wait(0.1)
        local flags = getgenv().ParsaHookFlags
        if flags then
            local store = getgenv().ParsaDump
            flags.capture = store ~= nil and store.capturing == true

            local armed = false
            if Toggles.Aimbot and Toggles.Aimbot.Value and AimbotTarget then
                local key = Options.AimbotHoldkey
                armed = key == nil or key:GetState() == true
            end
            ParsaAimbotArmed = armed
        end
    end
end)

local hookedShoot = false
local oldNamecall
local _success3, _errormessage3 = pcall(function()
    local mt = getrawmetatable(game)
    setreadonly(mt, false)
    oldNamecall = mt.__namecall

    local flags = { capture = false }
    getgenv().ParsaHookFlags = flags

    mt.__namecall = newcclosure(function(self, ...)
        if not flags.capture then
            return oldNamecall(self, ...)
        end

        local _prof = ParsaProfiler.begin("hook: namecall")

        local method = getnamecallmethod()
        if method ~= "FireServer" and method ~= "InvokeServer" then

            ParsaProfiler.finish(_prof)
            return oldNamecall(self, ...)
        end

        local args = { ... }

        if flags.capture then
            local store = getgenv().ParsaDump
            if store then
                pcall(store.recordRemote, self, method, args)
            end
        end

        ParsaProfiler.finish(_prof)
        return oldNamecall(self, ...)
    end)

    setreadonly(mt, true)
    hookedShoot = true
end)

if not hookedShoot then

    pcall(function()
        Library:Notify({
            Title = "Silent / Rage unavailable",
            Description = tostring(_errormessage3),
            Time = 6,
        })
    end)
    pcall(function()
        if Toggles.SilentAim then Toggles.SilentAim:Set(false, true) end
        if Toggles.Ragebot then Toggles.Ragebot:Set(false, true) end
    end)

    pcall(function()
        Dump.recordError("hooks", "namecall hook failed: " .. tostring(_errormessage3))
    end)
end

task.spawn(function()

    local appliedValue = nil

    while true do
        task.wait(0.25)

        local wanted = nil
        if Toggles.Firerate.Value then
            wanted = math.max(Options.FirerateSlider.Value, 0.01)
        end

        if wanted == appliedValue then
            continue
        end
        appliedValue = wanted

        pcall(function()
            for index, obj in next, firerateobjs do
                pcall(function()
                    setreadonly(obj, false)
                    rawset(obj, "FireRate", wanted or original[index].FireRate)
                    setreadonly(obj, true)
                end)
            end
        end)
    end
end)

beacon("09-hooks: end")

local Gameplay = { modules = {}, reported = {} }

local function note(text)
    if Gameplay.reported[text] then return end
    Gameplay.reported[text] = true
    pcall(function()
        Dump.recordError("gameplay", text)
    end)
end

note("module loaded")

local function grab(path, ...)
    if Gameplay.modules[path] then return Gameplay.modules[path] end
    local node = ReplicatedStorage
    for _, name in ipairs({ ... }) do
        node = node and node:FindFirstChild(name)
    end
    if not node then
        note(path .. ": module not found")
        return nil
    end
    local ok, value = pcall(require, node)
    if not ok then
        note(path .. ": require failed")
        return nil
    end
    Gameplay.modules[path] = value
    note(path .. ": loaded")
    return value
end

local function section(name, build)
    local ok, err = pcall(build)
    if not ok then
        note(name .. " FAILED: " .. tostring(err))
    end
end

section("movement", function()

local MovementBox = Tabs.Weapons:AddLeftGroupbox("Movement")

MovementBox:AddToggle("FreeMouseFocus", {
    Text = "Fix gamepad click focus",
    Default = true,
})

task.spawn(function()
    while task.wait(0.3) do
        if not Toggles.FreeMouseFocus.Value then continue end
        pcall(function()
            if GuiService.AutoSelectGuiEnabled then
                GuiService.AutoSelectGuiEnabled = false
                note("gamepad: AutoSelectGuiEnabled forced off")
            end

            if GuiService.SelectedObject ~= nil then
                GuiService.SelectedObject = nil
                note("gamepad: cleared stuck SelectedObject")
            end
        end)
    end
end)

pcall(function()
    GuiService:GetPropertyChangedSignal("SelectedObject"):Connect(function()
        if not Toggles.FreeMouseFocus.Value then return end
        if GuiService.SelectedObject ~= nil then
            pcall(function() GuiService.SelectedObject = nil end)
        end
    end)
end)

end)

section("weapons", function()

local WeaponModBox = Tabs.Weapons:AddRightGroupbox("Mods")

WeaponModBox:AddToggle("InfiniteAmmo", {
    Text = "Infinite ammo",
    Default = false,
})

WeaponModBox:AddToggle("InstantReload", {
    Text = "Instant reload",
    Default = false,
})

WeaponModBox:AddToggle("InstantScope", {
    Text = "Instant scope",
    Default = false,
})

task.spawn(function()
    while true do
        task.wait(0.2)

        if not (Toggles.InfiniteAmmo.Value
            or Toggles.InstantReload.Value
            or Toggles.InstantScope.Value) then
            continue
        end

        local weapon = Weapon
        if type(weapon) ~= "table" then

            note("weapons: no weapon object (equip something)")
            continue
        end
        note("weapons: weapon object found")

        pcall(function()
            if Toggles.InfiniteAmmo.Value then

                local capacity = rawget(weapon, "Capacity")
                local rounds = rawget(weapon, "Rounds")
                if type(capacity) == "number" and type(rounds) == "number"
                    and rounds <= math.max(1, math.floor(capacity * 0.25))
                    and rawget(weapon, "IsShooting") ~= true then
                    weapon.Rounds = capacity
                    note("weapons: ammo topped up")
                end
            end

            if Toggles.InstantReload.Value and rawget(weapon, "IsReloading") == true then
                weapon.IsReloading = false
                weapon.ReloadStartTick = 0
                local capacity = rawget(weapon, "Capacity")
                if type(capacity) == "number" then
                    weapon.Rounds = capacity
                end
                note("weapons: reload skipped")
            end

            if Toggles.InstantScope.Value and rawget(weapon, "ScopeStartTick") ~= nil then
                if weapon.ScopeStartTick ~= 0 then
                    weapon.ScopeStartTick = 0
                    note("weapons: scope instant")
                end
            end
        end)
    end
end)

end)

section("chams", function()

local ChamsBox = Tabs.Visuals:AddRightGroupbox("Chams")

ChamsBox:AddToggle("Chams", {
    Text = "Chams",
    Default = false,
})

ChamsBox:AddLabel():AddColorPicker("ChamsColor", {
    Default = Color3.fromRGB(0, 186, 186),
    Title = "Chams colour",
})

local chamsCache = setmetatable({}, { __mode = "k" })

task.spawn(function()
    local hadAny = false

    while true do
        task.wait(0.5)

        if not Toggles.Chams.Value and not hadAny then
            continue
        end
        hadAny = Toggles.Chams.Value

        pcall(function()
            local enabled = Toggles.Chams.Value
            local colour = Options.ChamsColor and Options.ChamsColor.Value
                or Color3.fromRGB(0, 186, 186)
            local localTeam = get_player_team(LocalPlayer)

            for _, player in ipairs(Players:GetPlayers()) do
                local character = player ~= LocalPlayer and player.Character
                if character then
                    local highlight = chamsCache[character]
                    local team = get_player_team(player)
                    local isTeam = team ~= nil and localTeam ~= nil and team == localTeam

                    if enabled and not isTeam then
                        if not highlight or not highlight.Parent then
                            highlight = Instance.new("Highlight")
                            highlight.Name = "ParsaChams"
                            highlight.DepthMode = Enum.HighlightDepthMode.AlwaysOnTop
                            highlight.FillTransparency = 0.5
                            highlight.OutlineTransparency = 0
                            highlight.Adornee = character
                            highlight.Parent = character
                            chamsCache[character] = highlight
                            note("chams: highlight created")
                        end
                        highlight.FillColor = colour
                        highlight.OutlineColor = colour
                    elseif highlight then
                        highlight:Destroy()
                        chamsCache[character] = nil
                    end
                end
            end
        end)
    end
end)

end)

note("09b-gameplay: end")

pcall(function()
    local Intel = {}
    getgenv().ParsaIntel = Intel

    local function inote(message)
        pcall(function() Dump.recordError("intel", message) end)
    end

    local Remotes = ReplicatedStorage:FindFirstChild("NetworkRemotes")
    if not Remotes then
        inote("NetworkRemotes missing -- intel disabled")
        return
    end

    local function remote(...)
        local node = Remotes
        for _, name in ipairs({ ... }) do
            node = node and node:FindFirstChild(name)
        end
        return node
    end

    Intel.damage = {}
    Intel.damageTaken = {}
    Intel.damageDealt = {}

    local damageMatrix = remote("UI", "RoundDamageMatrix")
    if damageMatrix then
        damageMatrix.OnClientEvent:Connect(function(matrix)
            if type(matrix) ~= "table" then return end
            Intel.damage = matrix

            table.clear(Intel.damageTaken)
            table.clear(Intel.damageDealt)

            for attacker, victims in pairs(matrix) do
                if type(victims) == "table" then
                    for victim, amount in pairs(victims) do
                        if type(amount) == "number" then
                            local a = tostring(attacker)
                            local v = tostring(victim)
                            Intel.damageDealt[a] = (Intel.damageDealt[a] or 0) + amount
                            Intel.damageTaken[v] = (Intel.damageTaken[v] or 0) + amount
                        end
                    end
                end
            end
            inote("damage matrix updated")
        end)
    else
        inote("UI.RoundDamageMatrix not found")
    end

    Intel.lastHitBy = nil
    Intel.lastHitAt = 0

    local damaged = remote("Character", "CharacterDamaged")
    if damaged then
        damaged.OnClientEvent:Connect(function(...)
            local args = { ... }
            Intel.lastHitAt = os.clock()

            for _, value in ipairs(args) do
                if typeof(value) == "Instance" and value:IsA("Player") then
                    Intel.lastHitBy = value.Name
                    break
                elseif type(value) == "string" then
                    Intel.lastHitBy = value
                    break
                end
            end
        end)
    end

    function Intel.threats()
        local rows = {}
        for _, player in ipairs(Players:GetPlayers()) do
            if player ~= LocalPlayer then
                table.insert(rows, {
                    name = player.Name,
                    dealt = Intel.damageDealt[player.Name] or 0,
                    taken = Intel.damageTaken[player.Name] or 0,
                })
            end
        end
        table.sort(rows, function(a, b) return a.dealt > b.dealt end)
        return rows
    end

    Intel.loadouts = {}

    local inventoryReply = remote("Inventory", "SpectatedPlayerInventory")
    local inventoryRequest = remote("Inventory", "RequestSpectatedPlayerInventory")

    if inventoryReply then
        inventoryReply.OnClientEvent:Connect(function(player, data)
            local name = typeof(player) == "Instance" and player.Name or tostring(player)
            Intel.loadouts[name] = data
        end)
    end

    function Intel.requestLoadout(player)
        if not inventoryRequest or not player then return false end
        return pcall(function()
            inventoryRequest:FireServer(player)
        end)
    end

    task.spawn(function()
        local index = 1
        while true do
            task.wait(2)
            if Toggles.IntelLoadouts and Toggles.IntelLoadouts.Value then
                local players = Players:GetPlayers()
                if #players > 0 then
                    index = index % #players + 1
                    local player = players[index]
                    if player ~= LocalPlayer then
                        Intel.requestLoadout(player)
                    end
                end
            end
        end
    end)

    Intel.corrections = 0
    Intel.correctionsRecent = 0
    Intel.lastCorrection = 0
    Intel.mismatches = 0

    local correction = remote("Movement", "Correction")
    if correction then
        correction.OnClientEvent:Connect(function()
            Intel.corrections += 1
            Intel.correctionsRecent += 1
            Intel.lastCorrection = os.clock()
        end)
    else
        inote("Movement.Correction not found")
    end

    local mismatch = remote("Movement", "CollisionMismatchReport")
    if mismatch then
        mismatch.OnClientEvent:Connect(function()
            Intel.mismatches += 1
        end)
    end

    Intel.bomb = {
        planted = false,
        plantedAt = 0,
        defusing = false,
        site = nil,
    }

    Intel.bombFuse = 40

    local c4Planted = remote("C4", "Planted")
    if c4Planted then
        c4Planted.OnClientEvent:Connect(function(...)
            Intel.bomb.planted = true
            Intel.bomb.plantedAt = os.clock()
            Intel.bomb.defusing = false
            for _, value in ipairs({ ... }) do
                if typeof(value) == "Instance" then
                    Intel.bomb.site = value.Name
                    break
                end
            end
            inote("bomb planted")
        end)
    end

    local c4Defused = remote("C4", "Defused")
    if c4Defused then
        c4Defused.OnClientEvent:Connect(function()
            Intel.bomb.planted = false
            Intel.bomb.defusing = false
            inote("bomb defused")
        end)
    end

    local c4StartDefuse = remote("C4", "StartDefuse")
    if c4StartDefuse then
        c4StartDefuse.OnClientEvent:Connect(function()
            Intel.bomb.defusing = true
        end)
    end

    for _, name in ipairs({ "Cancel", "CancelDefuse", "ForceCancel" }) do
        local event = remote("C4", name)
        if event then
            event.OnClientEvent:Connect(function()
                Intel.bomb.defusing = false
            end)
        end
    end

    function Intel.bombTimeLeft()
        if not Intel.bomb.planted then return nil end
        local elapsed = os.clock() - Intel.bomb.plantedAt
        return math.max(0, Intel.bombFuse - elapsed)
    end

    function Intel.canDefuse(withKit)
        local left = Intel.bombTimeLeft()
        if not left then return false end
        return left >= (withKit and 5 or 10)
    end

    Intel.smokes = {}

    local createSmoke = remote("VFX", "CreateVoxelSmoke")
    local disruptSmoke = remote("VFX", "DisruptVoxelSmoke")

    if createSmoke then
        createSmoke.OnClientEvent:Connect(function(...)
            if not (Toggles.NoSmoke and Toggles.NoSmoke.Value) then return end

            local args = table.pack(...)
            if disruptSmoke then
                pcall(function()
                    disruptSmoke:FireServer(table.unpack(args, 1, args.n))
                end)
            end
        end)
    end

    local IntelBox = Tabs.Visuals:AddRightGroupbox("Intel")

    IntelBox:AddToggle("IntelLoadouts", {
        Text = "Loadouts",
        Default = false,
    })

    IntelBox:AddToggle("NoSmoke", {
        Text = "No smoke",
        Default = false,
    })

    IntelBox:AddButton({
        Text = "Status",
        Func = function()
            local threats = Intel.threats()
            local loadouts = 0
            for _ in pairs(Intel.loadouts) do loadouts += 1 end
            local left = Intel.bombTimeLeft()

            pcall(function()
                Library:Notify({
                    Title = left
                        and ("Bomb %.0fs"):format(left)
                        or ("%d tracked"):format(#threats),
                    Description = ("%d corrections · %d loadouts")
                        :format(Intel.corrections, loadouts),
                    Time = 4,
                })
            end)

            print("---- intel ----")

            local left = Intel.bombTimeLeft()
            if left then
                print(("bomb: %.1fs left, site %s, defusing=%s")
                    :format(left, tostring(Intel.bomb.site), tostring(Intel.bomb.defusing)))
            else
                print("bomb: not planted")
            end

            print(("corrections: %d total, %d mismatches")
                :format(Intel.corrections, Intel.mismatches))

            local threats = Intel.threats()
            if #threats > 0 then
                print("threats (by damage dealt):")
                for index, row in ipairs(threats) do
                    if index > 8 then break end
                    print(("  %-20s dealt %d  taken %d"):format(row.name, row.dealt, row.taken))
                end
            end

            local names = {}
            for name in pairs(Intel.loadouts) do table.insert(names, name) end
            if #names > 0 then
                print(("loadouts known: %d"):format(#names))
            end
        end,
    })

    note("09c-intel: end")
end)

pcall(function()

local Native = {}
getgenv().ParsaNative = Native

local function nnote(message)
    pcall(function() Dump.recordError("native", message) end)
end

local function controller(name)
    if Native[name] ~= nil then return Native[name] end
    Native[name] = false

    pcall(function()
        if typeof(getloadedmodules) ~= "function" then return end
        for _, module in ipairs(getloadedmodules()) do
            local moduleName = nil
            pcall(function() moduleName = module.Name end)
            if moduleName == name then
                local ok, value = pcall(require, module)
                if ok and type(value) == "table" then
                    Native[name] = value
                    return
                end
            end
        end
    end)

    if Native[name] == false then
        nnote(name .. ": not loaded yet")
    end
    return Native[name]
end

local AimBox = Tabs.Combat:AddRightGroupbox("Native")

AimBox:AddToggle("NativeAimAssist", {
    Text = "Aim assist",
    Default = false,
})

AimBox:AddSlider("NativeAimStrength", {
    Text = "Strength",
    Default = 100,
    Min = 0,
    Max = 100,
    Rounding = 0,
    Suffix = "%",
})

task.spawn(function()
    local assist = nil
    for _ = 1, 30 do
        assist = controller("AimAssistController")
        if assist then break end
        task.wait(1)
    end

    if type(assist) ~= "table" then
        nnote("AimAssistController unavailable")
        return
    end

    if typeof(rawget(assist, "SetEnabled")) ~= "function" then
        nnote("AimAssistController has no SetEnabled")
        return
    end

    nnote("AimAssistController ready")

    local applied = nil
    while true do
        task.wait(0.25)
        local want = Toggles.NativeAimAssist.Value == true

        if want ~= applied then
            applied = want
            pcall(function() assist:SetEnabled(want) end)
            nnote("aim assist " .. (want and "on" or "off"))
        end
    end
end)

function Native.bestTarget()
    local assist = controller("AimAssistController")
    if type(assist) ~= "table" then return nil end
    local ok, target = pcall(function() return assist:GetBestTarget() end)
    return ok and target or nil
end

AimBox:AddToggle("NoFlinch", {
    Text = "No flinch",
    Default = false,
})

task.spawn(function()
    local flinch = nil
    for _ = 1, 30 do
        flinch = controller("HitFlinch")
        if flinch then break end
        task.wait(1)
    end

    if type(flinch) ~= "table" or typeof(rawget(flinch, "clear")) ~= "function" then
        nnote("HitFlinch.clear unavailable")
        return
    end
    nnote("HitFlinch ready")

    while true do
        task.wait()
        if Toggles.NoFlinch.Value then
            local intel = getgenv().ParsaIntel
            local hitAt = intel and intel.lastHitAt or 0
            if hitAt > 0 and os.clock() - hitAt < 0.5 then
                pcall(function() flinch:clear() end)
            end
        end
    end
end)

function Native.isDead()
    local spectate = controller("SpectateController")
    if type(spectate) == "table"
        and typeof(rawget(spectate, "IsLocalPlayerDead")) == "function" then
        local ok, dead = pcall(function() return spectate:IsLocalPlayerDead() end)
        if ok and type(dead) == "boolean" then
            return dead
        end
    end

    local character = LocalPlayer and LocalPlayer.Character
    if character then
        return character:GetAttribute("Dead") == true
    end
    return false
end

getgenv().ParsaIsDead = Native.isDead

function Native.isSpectating()
    local spectate = controller("SpectateController")
    if type(spectate) ~= "table" then

        return Native.isDead()
    end

    local ok, taking = pcall(function()
        return spectate:IsTakingOverCamera()
    end)
    if ok and type(taking) == "boolean" and taking then
        return true
    end

    local gotIt, watched = pcall(function() return spectate:GetPlayer() end)
    if gotIt and typeof(watched) == "Instance"
        and watched:IsA("Player") and watched ~= LocalPlayer then
        return true
    end

    return Native.isDead()
end

getgenv().ParsaIsSpectating = Native.isSpectating

function Native.roundTime()
    local timer = controller("TimerController")
    if type(timer) ~= "table"
        or typeof(rawget(timer, "GetTimer")) ~= "function" then
        return nil
    end
    local ok, value = pcall(function() return timer:GetTimer() end)
    return ok and value or nil
end

function Native.isActionPressed(action)
    local input = controller("InputController")
    if type(input) ~= "table"
        or typeof(rawget(input, "isActionPressed")) ~= "function" then
        return nil
    end
    local ok, pressed = pcall(function() return input:isActionPressed(action) end)
    return ok and pressed or nil
end

function Native.rewardMultiplier()
    local config = controller("ConfigController")
    if type(config) ~= "table"
        or typeof(rawget(config, "GetRewardMultiplier")) ~= "function" then
        return nil
    end
    local ok, value = pcall(function() return config:GetRewardMultiplier() end)
    return ok and value or nil
end

Native.votekick = { active = false, amount = nil, seenAt = 0 }

pcall(function()
    local votekick = ReplicatedStorage:FindFirstChild("NetworkRemotes")
    votekick = votekick and votekick:FindFirstChild("VoteKick")
    if not votekick then return end

    for _, name in ipairs({ "StartVote", "VoteYesUpdate", "VoteNoUpdate" }) do
        local event = votekick:FindFirstChild(name)
        if event and event:IsA("RemoteEvent") then
            event.OnClientEvent:Connect(function(...)
                Native.votekick.active = true
                Native.votekick.seenAt = os.clock()
                for _, value in ipairs({ ... }) do
                    if type(value) == "number" then
                        Native.votekick.amount = value
                        break
                    end
                end
                nnote("votekick activity seen")
            end)
        end
    end

    local ended = votekick:FindFirstChild("EndVote")
    if ended and ended:IsA("RemoteEvent") then
        ended.OnClientEvent:Connect(function()
            Native.votekick.active = false
            Native.votekick.amount = nil
        end)
    end
end)

AimBox:AddToggle("AutoSpectate", {
    Text = "Auto spectate",
    Default = false,
})

task.spawn(function()
    local wasDead = false

    while true do
        task.wait(1)

        if not Toggles.AutoSpectate.Value then
            wasDead = false
            continue
        end

        local dead = Native.isDead()

        if dead and not wasDead then
            wasDead = true

            local spectate = controller("SpectateController")
            if type(spectate) == "table"
                and typeof(rawget(spectate, "Switch")) == "function" then

                task.wait(1.5)
                if Native.isDead() and Toggles.AutoSpectate.Value then
                    pcall(function() spectate:Switch() end)
                    nnote("auto-spectate: switched")
                end
            end
        elseif not dead then
            wasDead = false
        end
    end
end)

AimBox:AddButton({
    Text = "Status",
    Func = function()

        local ready = 0
        local total = 0
        for _, name in ipairs({ "AimAssistController", "HitFlinch",
                                "SpectateController", "TimerController",
                                "ConfigController" }) do
            total += 1
            if controller(name) then ready += 1 end
        end

        pcall(function()
            Library:Notify({
                Title = ("Native %d/%d ready"):format(ready, total),
                Description = Native.isDead() and "dead" or "alive",
                Time = 4,
            })
        end)

        print("---- native ----")
        print("dead:        " .. tostring(Native.isDead()))
        print("round timer: " .. tostring(Native.roundTime()))

        local assist = controller("AimAssistController")
        if type(assist) == "table" then
            local ok, enabled = pcall(function() return assist:IsEnabled() end)
            print("aim assist:  " .. (ok and tostring(enabled) or "unknown"))
            local target = Native.bestTarget()
            print("best target: " .. tostring(target))
        else
            print("aim assist:  controller not loaded")
        end

        print("reward mult: " .. tostring(Native.rewardMultiplier()))
        print(("votekick:    active=%s amount=%s")
            :format(tostring(Native.votekick.active), tostring(Native.votekick.amount)))

        for _, name in ipairs({ "HitFlinch", "SpectateController", "TimerController",
                                "ConfigController", "AimAssistController" }) do
            print(("%-20s %s"):format(name, controller(name) and "ready" or "missing"))
        end
    end,
})

note("09d-native: end")

end)

local function restateToggles()
    for _, repaint in ipairs(ToggleRepaints) do
        pcall(repaint)
    end
end

task.defer(function()
    local screenGui = window.screenGui
    if typeof(screenGui) == "Instance" then
        screenGui.Enabled = false
    end

    pcall(function()
        window:Show()
    end)

    task.wait(0.1)
    restateToggles()

    if typeof(screenGui) == "Instance" then
        screenGui.Enabled = true
    end

    for _, delay in ipairs({ 0, 0.1, 0.25, 0.5, 0.8, 1.1, 1.5, 2 }) do
        task.delay(delay, restateToggles)
    end
end)
```