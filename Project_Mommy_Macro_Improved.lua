-- PROJECT MOMMY | MACRO SYSTEM ONLY
-- Extracted from Project Spooky Macro System; UI restyled with Project Mommy branding.
-- No unrelated Project Spooky / Project Mommy features are included.

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local HttpService = game:GetService("HttpService")
local LocalPlayer = Players.LocalPlayer

if not LocalPlayer then return end

local Settings = {
    macroTriggerKey = "T",
    macroLoop = false,
    macroActiveSlot = 1,
    macroCustomSteps = {},
    macroSlots = {}
}

local function createDefaultBlock()
    return {
        enabled = false, weapon = "Melee", skill = "Z", mode = "Tap",
        hold = 0.35, delay = 0.22, jumpsAfter = 0,
        fallbackEnabled = false, fallbackWeapon = "Sword", fallbackSkill = "X",
        fallbackMode = "Tap", fallbackHold = 0.35
    }
end

local function createDefaultSlot(name)
    local slot = {
        name = name or "Slot",
        soruEnabled = false, soruAfter = 0,
        m1Enabled = false, m1Weapon = "Melee", m1Count = 2, m1After = 1,
        v3Enabled = false, v3After = 0,
        abilityTriggerEnabled = false, abilityTriggerWeapon = "Gun", abilityTriggerKey = "Z",
        steps = {}
    }
    for i = 1, 10 do slot.steps[i] = createDefaultBlock() end
    return slot
end

for i = 1, 5 do Settings.macroSlots[i] = createDefaultSlot("Slot " .. i) end
Settings.macroCustomSteps = Settings.macroSlots[1].steps

local Spooky = { Runtime = {} }
local connections = {}
local function registerConnection(connection)
    table.insert(connections, connection)
    return connection
end
local function isCurrentSession()
    return LocalPlayer ~= nil and LocalPlayer.Parent == Players
end

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Macro"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.DisplayOrder = 10000
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local function round(instance, radius)
    local corner = Instance.new("UICorner")
    corner.CornerRadius = UDim.new(0, radius or 7)
    corner.Parent = instance
end
local function stroke(instance, color, thickness)
    local s = Instance.new("UIStroke")
    s.Color = color or Color3.fromRGB(255, 105, 180)
    s.Thickness = thickness or 1.3
    s.Parent = instance
    return s
end
local pink = Color3.fromRGB(255, 105, 180)
local white = Color3.fromRGB(255, 245, 250)
local dark = Color3.fromRGB(12, 8, 14)

local panel = Instance.new("Frame")
panel.Name = "MacroPanel"
panel.Size = UDim2.new(0, 320, 0, 520)
panel.Position = UDim2.new(0.5, -160, 0.5, -260)
panel.BackgroundColor3 = dark
panel.BackgroundTransparency = 0.08
panel.Visible = true
panel.Parent = screenGui
local panelScale = Instance.new("UIScale")
panelScale.Scale = 0.78
panelScale.Parent = panel
round(panel, 9)
stroke(panel, pink, 1.6)
local panelGradient = Instance.new("UIGradient")
panelGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(42, 10, 30)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(10, 7, 13))
})
panelGradient.Rotation = 90
panelGradient.Parent = panel

local header = Instance.new("TextLabel")
header.Size = UDim2.new(1, -42, 0, 32)
header.Position = UDim2.fromOffset(38, 2)
header.BackgroundTransparency = 1
header.Font = Enum.Font.Jura
header.Text = "PROJECT MOMMY | MACRO"
header.TextColor3 = white
header.TextSize = 15
header.TextXAlignment = Enum.TextXAlignment.Left
header.Parent = panel

-- Reliable main-window dragging from the title bar (mouse and touch).
local panelDragging, panelDragStart, panelStartPos, panelDragInput = false, nil, nil, nil
header.Active = true
header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        panelDragging = true
        panelDragStart = input.Position
        panelStartPos = panel.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                panelDragging = false
                panelDragInput = nil
            end
        end)
    end
end)
header.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
        panelDragInput = input
    end
end)
registerConnection(UserInputService.InputChanged:Connect(function(input)
    if not panelDragging or not panelDragStart or not panelStartPos then return end
    if input == panelDragInput then
        local delta = input.Position - panelDragStart
        panel.Position = UDim2.new(
            panelStartPos.X.Scale, panelStartPos.X.Offset + delta.X,
            panelStartPos.Y.Scale, panelStartPos.Y.Offset + delta.Y
        )
    end
end))
registerConnection(UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
        panelDragging = false
        panelDragInput = nil
    end
end))

local logo = Instance.new("ImageLabel")
logo.Size = UDim2.fromOffset(26, 26)
logo.Position = UDim2.fromOffset(7, 4)
logo.BackgroundTransparency = 1
logo.Image = "rbxassetid://109841327682746"
logo.ScaleType = Enum.ScaleType.Fit
logo.Parent = panel

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.fromOffset(28, 26)
closeBtn.Position = UDim2.new(1, -34, 0, 4)
closeBtn.BackgroundColor3 = Color3.fromRGB(25, 8, 18)
closeBtn.Text = "×"
closeBtn.TextColor3 = pink
closeBtn.TextSize = 20
closeBtn.Font = Enum.Font.Jura
closeBtn.Parent = panel
round(closeBtn, 5); stroke(closeBtn, pink, 1)

local statusLabel = Instance.new("TextLabel")
statusLabel.Name = "MacroStatus"
statusLabel.Size = UDim2.new(1, -14, 0, 23)
statusLabel.Position = UDim2.fromOffset(7, 34)
statusLabel.BackgroundColor3 = Color3.fromRGB(18, 10, 17)
statusLabel.Font = Enum.Font.Jura
statusLabel.Text = "STATUS: READY [T]"
statusLabel.TextColor3 = Color3.fromRGB(255, 190, 220)
statusLabel.TextSize = 12
statusLabel.Parent = panel
round(statusLabel, 5); stroke(statusLabel, Color3.fromRGB(125, 45, 85), 1)
_G.MacroStatusLabel = statusLabel

local function makeButton(parent, text, size, position)
    local b = Instance.new("TextButton")
    b.Size = size
    b.Position = position
    b.BackgroundColor3 = Color3.fromRGB(24, 10, 20)
    b.BackgroundTransparency = 0.08
    b.AutoButtonColor = true
    b.Font = Enum.Font.Jura
    b.TextSize = 11
    b.TextColor3 = white
    b.Text = text
    b.Parent = parent
    round(b, 5); stroke(b, Color3.fromRGB(190, 65, 125), 1)
    return b
end

local slotLabel = Instance.new("TextLabel")
slotLabel.Size = UDim2.fromOffset(44, 25)
slotLabel.Position = UDim2.fromOffset(8, 63)
slotLabel.BackgroundTransparency = 1
slotLabel.Text = "SLOT"
slotLabel.TextColor3 = pink
slotLabel.Font = Enum.Font.Jura
slotLabel.TextSize = 12
slotLabel.Parent = panel
local slotButtons = {}
for i = 1, 5 do
    local b = makeButton(panel, tostring(i), UDim2.fromOffset(42, 25), UDim2.fromOffset(54 + (i-1)*47, 63))
    slotButtons[i] = b
end
local function refreshSlotButtons()
    for i, b in ipairs(slotButtons) do
        b.BackgroundColor3 = i == Settings.macroActiveSlot and Color3.fromRGB(105, 28, 67) or Color3.fromRGB(24, 10, 20)
    end
end
local nameBox = Instance.new("TextBox")
nameBox.Size = UDim2.new(1, -14, 0, 25)
nameBox.Position = UDim2.fromOffset(7, 92)
nameBox.BackgroundColor3 = Color3.fromRGB(17, 9, 15)
nameBox.TextColor3 = white
nameBox.PlaceholderText = "Selected slot name"
nameBox.Font = Enum.Font.Jura
nameBox.TextSize = 11
nameBox.ClearTextOnFocus = false
nameBox.Parent = panel
round(nameBox, 5); stroke(nameBox, Color3.fromRGB(125, 45, 85), 1)

local masterBtn = makeButton(panel, "MACRO: OFF", UDim2.fromOffset(94, 27), UDim2.fromOffset(7, 122))
local loopBtn = makeButton(panel, "LOOP: OFF", UDim2.fromOffset(78, 27), UDim2.fromOffset(105, 122))
local keyBtn = makeButton(panel, "KEY: T", UDim2.fromOffset(65, 27), UDim2.fromOffset(187, 122))
local executeBtn = makeButton(panel, "EXECUTE", UDim2.fromOffset(57, 27), UDim2.fromOffset(256, 122))
local stopBtn = makeButton(panel, "STOP", UDim2.fromOffset(58, 25), UDim2.fromOffset(7, 152))
local extrasBtn = makeButton(panel, "Soru OFF", UDim2.fromOffset(76, 25), UDim2.fromOffset(69, 152))
local m1Btn = makeButton(panel, "M1 OFF", UDim2.fromOffset(65, 25), UDim2.fromOffset(149, 152))
local v3Btn = makeButton(panel, "V3 OFF", UDim2.fromOffset(65, 25), UDim2.fromOffset(218, 152))

local saveConfigBtn = makeButton(panel, "SAVE CONFIG", UDim2.fromOffset(96, 24), UDim2.fromOffset(7, 181))
local loadConfigBtn = makeButton(panel, "LOAD CONFIG", UDim2.fromOffset(96, 24), UDim2.fromOffset(109, 181))
local resetConfigBtn = makeButton(panel, "RESET ALL", UDim2.fromOffset(96, 24), UDim2.fromOffset(211, 181))

local list = Instance.new("ScrollingFrame")
list.Name = "MacroSteps"
list.Size = UDim2.new(1, -14, 1, -245)
list.Position = UDim2.fromOffset(7, 210)
list.BackgroundColor3 = Color3.fromRGB(10, 7, 11)
list.BackgroundTransparency = 0.25
list.BorderSizePixel = 0
list.ScrollBarThickness = 3
list.ScrollBarImageColor3 = pink
list.CanvasSize = UDim2.new()
list.Parent = panel
round(list, 5); stroke(list, Color3.fromRGB(110, 40, 75), 1)
local listLayout = Instance.new("UIListLayout")
listLayout.Padding = UDim.new(0, 4)
listLayout.SortOrder = Enum.SortOrder.LayoutOrder
listLayout.Parent = list
listLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    list.CanvasSize = UDim2.fromOffset(0, listLayout.AbsoluteContentSize.Y + 8)
end)

local weaponChoices = {"Melee", "Sword", "Gun", "Fruit"}
local skillChoices = {"Z", "X", "C", "V", "F", "TAP"}
local modeChoices = {"Tap", "Hold", "Transform"}
local stepWidgets = {}
local function cycle(value, choices)
    local index = table.find(choices, value) or 0
    return choices[index % #choices + 1]
end
for i = 1, 10 do
    local row = Instance.new("Frame")
    row.Name = "Step" .. i
    row.Size = UDim2.new(1, -8, 0, 54)
    row.BackgroundColor3 = Color3.fromRGB(22, 11, 19)
    row.BackgroundTransparency = 0.1
    row.LayoutOrder = i
    row.Parent = list
    round(row, 5); stroke(row, Color3.fromRGB(90, 35, 65), 0.8)
    local label = Instance.new("TextLabel")
    label.Size = UDim2.fromOffset(28, 20)
    label.Position = UDim2.fromOffset(4, 2)
    label.BackgroundTransparency = 1
    label.Text = string.format("%02d", i)
    label.TextColor3 = pink
    label.Font = Enum.Font.Jura
    label.TextSize = 11
    label.Parent = row
    local enabled = makeButton(row, "OFF", UDim2.fromOffset(43, 21), UDim2.fromOffset(34, 2))
    local weapon = makeButton(row, "Melee", UDim2.fromOffset(67, 21), UDim2.fromOffset(81, 2))
    local skill = makeButton(row, "Z", UDim2.fromOffset(35, 21), UDim2.fromOffset(152, 2))
    local mode = makeButton(row, "Tap", UDim2.fromOffset(57, 21), UDim2.fromOffset(191, 2))
    local delayBox = Instance.new("TextBox")
    delayBox.Size = UDim2.fromOffset(67, 21)
    delayBox.Position = UDim2.fromOffset(4, 28)
    delayBox.BackgroundColor3 = Color3.fromRGB(12, 7, 11)
    delayBox.TextColor3 = white
    delayBox.Font = Enum.Font.Jura
    delayBox.TextSize = 10
    delayBox.PlaceholderText = "Delay .22"
    delayBox.ClearTextOnFocus = false
    delayBox.Parent = row
    round(delayBox, 4); stroke(delayBox, Color3.fromRGB(100, 40, 70), 0.8)
    local holdBox = Instance.new("TextBox")
    holdBox.Size = UDim2.fromOffset(67, 21)
    holdBox.Position = UDim2.fromOffset(75, 28)
    holdBox.BackgroundColor3 = Color3.fromRGB(12, 7, 11)
    holdBox.TextColor3 = white
    holdBox.Font = Enum.Font.Jura
    holdBox.TextSize = 10
    holdBox.PlaceholderText = "Hold .35"
    holdBox.ClearTextOnFocus = false
    holdBox.Parent = row
    round(holdBox, 4); stroke(holdBox, Color3.fromRGB(100, 40, 70), 0.8)
    local jumpBox = Instance.new("TextBox")
    jumpBox.Size = UDim2.fromOffset(55, 21)
    jumpBox.Position = UDim2.fromOffset(146, 28)
    jumpBox.BackgroundColor3 = Color3.fromRGB(12, 7, 11)
    jumpBox.TextColor3 = white
    jumpBox.Font = Enum.Font.Jura
    jumpBox.TextSize = 10
    jumpBox.PlaceholderText = "Jumps 0"
    jumpBox.ClearTextOnFocus = false
    jumpBox.Parent = row
    round(jumpBox, 4); stroke(jumpBox, Color3.fromRGB(100, 40, 70), 0.8)
    local fallback = makeButton(row, "FB OFF", UDim2.fromOffset(62, 21), UDim2.fromOffset(204, 28))
    stepWidgets[i] = {enabled=enabled, weapon=weapon, skill=skill, mode=mode, delay=delayBox, hold=holdBox, jumps=jumpBox, fallback=fallback}
end

local function currentSlot()
    return Settings.macroSlots[Settings.macroActiveSlot]
end

local refreshUI
local CONFIG_FILE = "ProjectMommyMacro.json"

local function configStatus(message)
    statusLabel.Text = "CONFIG: " .. tostring(message)
end

local function saveConfig()
    if type(writefile) ~= "function" then
        configStatus("SAVE NOT SUPPORTED")
        return
    end
    local payload = {
        macroTriggerKey = Settings.macroTriggerKey,
        macroLoop = Settings.macroLoop,
        macroActiveSlot = Settings.macroActiveSlot,
        macroSlots = Settings.macroSlots
    }
    local ok, encoded = pcall(function()
        return HttpService:JSONEncode(payload)
    end)
    if not ok then
        configStatus("ENCODE FAILED")
        return
    end
    local wrote = pcall(writefile, CONFIG_FILE, encoded)
    configStatus(wrote and "SAVED" or "SAVE FAILED")
end

local function loadConfig()
    if _G.SpookyStopMacro then _G.SpookyStopMacro() end
    if type(readfile) ~= "function" then
        configStatus("LOAD NOT SUPPORTED")
        return
    end
    local exists = true
    if type(isfile) == "function" then
        local ok, result = pcall(isfile, CONFIG_FILE)
        exists = ok and result == true
    end
    if not exists then
        configStatus("FILE NOT FOUND")
        return
    end

    local readOK, raw = pcall(readfile, CONFIG_FILE)
    if not readOK or type(raw) ~= "string" then
        configStatus("READ FAILED")
        return
    end
    local decodeOK, data = pcall(function()
        return HttpService:JSONDecode(raw)
    end)
    if not decodeOK or type(data) ~= "table" then
        configStatus("INVALID FILE")
        return
    end

    if type(data.macroSlots) == "table" then
        for i = 1, 5 do
            local loaded = data.macroSlots[i]
            if type(loaded) == "table" then
                local base = createDefaultSlot("Slot " .. i)
                for key, value in pairs(loaded) do
                    if key ~= "steps" then base[key] = value end
                end
                if type(loaded.steps) == "table" then
                    for stepIndex = 1, 10 do
                        if type(loaded.steps[stepIndex]) == "table" then
                            local block = createDefaultBlock()
                            for key, value in pairs(loaded.steps[stepIndex]) do
                                block[key] = value
                            end
                            base.steps[stepIndex] = block
                        end
                    end
                end
                Settings.macroSlots[i] = base
            end
        end
    end

    if type(data.macroTriggerKey) == "string" and Enum.KeyCode[data.macroTriggerKey] then
        Settings.macroTriggerKey = data.macroTriggerKey
    end
    Settings.macroLoop = data.macroLoop == true
    Settings.macroActiveSlot = math.clamp(math.floor(tonumber(data.macroActiveSlot) or 1), 1, 5)
    Settings.macroCustomSteps = currentSlot().steps
    refreshUI()
    configStatus("LOADED")
end

local function resetConfig()
    if _G.SpookyStopMacro then _G.SpookyStopMacro() end
    for i = 1, 5 do
        Settings.macroSlots[i] = createDefaultSlot("Slot " .. i)
    end
    Settings.macroTriggerKey = "T"
    Settings.macroLoop = false
    Settings.macroActiveSlot = 1
    Settings.macroCustomSteps = currentSlot().steps
    _G.MacroMasterEnabled = false
    refreshUI()
    configStatus("RESET")
end

refreshUI = function()
    local slot = currentSlot()
    nameBox.Text = slot.name or ("Slot " .. Settings.macroActiveSlot)
    loopBtn.Text = "LOOP: " .. (Settings.macroLoop and "ON" or "OFF")
    keyBtn.Text = "KEY: " .. (Settings.macroTriggerKey or "T")
    masterBtn.Text = _G.MacroMasterEnabled and "MACRO: ON" or "MACRO: OFF"
    extrasBtn.Text = "Soru " .. (slot.soruEnabled and "ON" or "OFF")
    m1Btn.Text = "M1 " .. (slot.m1Enabled and "ON" or "OFF")
    v3Btn.Text = "V3 " .. (slot.v3Enabled and "ON" or "OFF")
    refreshSlotButtons()
    for i, w in ipairs(stepWidgets) do
        local block = slot.steps[i]
        w.enabled.Text = block.enabled and "ON" or "OFF"
        w.weapon.Text = block.weapon or "Melee"
        w.skill.Text = block.skill or "Z"
        w.mode.Text = block.mode or "Tap"
        w.delay.Text = tostring(block.delay or 0.22)
        w.hold.Text = tostring(block.hold or 0.35)
        w.jumps.Text = tostring(block.jumpsAfter or 0)
        w.fallback.Text = block.fallbackEnabled and "FB ON" or "FB OFF"
    end
end
for i, b in ipairs(slotButtons) do
    b.Activated:Connect(function()
        Settings.macroActiveSlot = i
        Settings.macroCustomSteps = currentSlot().steps
        refreshUI()
    end)
end
nameBox.FocusLost:Connect(function()
    currentSlot().name = nameBox.Text ~= "" and nameBox.Text or ("Slot " .. Settings.macroActiveSlot)
end)

saveConfigBtn.Activated:Connect(saveConfig)
loadConfigBtn.Activated:Connect(loadConfig)
resetConfigBtn.Activated:Connect(resetConfig)

for i, w in ipairs(stepWidgets) do
    w.enabled.Activated:Connect(function()
        local block = currentSlot().steps[i]
        block.enabled = not block.enabled
        w.enabled.Text = block.enabled and "ON" or "OFF"
    end)
    w.weapon.Activated:Connect(function()
        local block = currentSlot().steps[i]
        block.weapon = cycle(block.weapon, weaponChoices); w.weapon.Text = block.weapon
    end)
    w.skill.Activated:Connect(function()
        local block = currentSlot().steps[i]
        block.skill = cycle(block.skill, skillChoices); w.skill.Text = block.skill
    end)
    w.mode.Activated:Connect(function()
        local block = currentSlot().steps[i]
        block.mode = cycle(block.mode, modeChoices); w.mode.Text = block.mode
    end)
    w.fallback.Activated:Connect(function()
        local block = currentSlot().steps[i]
        block.fallbackEnabled = not block.fallbackEnabled
        w.fallback.Text = block.fallbackEnabled and "FB ON" or "FB OFF"
    end)
    local function commitNumbers()
        local block = currentSlot().steps[i]
        block.delay = tonumber(w.delay.Text) or block.delay or 0.22
        block.hold = tonumber(w.hold.Text) or block.hold or 0.35
        block.jumpsAfter = math.clamp(math.floor(tonumber(w.jumps.Text) or 0), 0, 5)
    end
    w.delay.FocusLost:Connect(commitNumbers)
    w.hold.FocusLost:Connect(commitNumbers)
    w.jumps.FocusLost:Connect(commitNumbers)
end

masterBtn.Activated:Connect(function()
    _G.MacroMasterEnabled = not _G.MacroMasterEnabled
    masterBtn.Text = _G.MacroMasterEnabled and "MACRO: ON" or "MACRO: OFF"
end)
loopBtn.Activated:Connect(function()
    Settings.macroLoop = not Settings.macroLoop
    refreshUI()
end)
keyBtn.Activated:Connect(function()
    local keys = {"T", "G", "B", "V", "C", "X", "Q", "E", "R", "Z"}
    local index = table.find(keys, Settings.macroTriggerKey) or 1
    Settings.macroTriggerKey = keys[index % #keys + 1]
    keyBtn.Text = "KEY: " .. Settings.macroTriggerKey
    statusLabel.Text = "STATUS: READY [" .. Settings.macroTriggerKey .. "]"
end)
executeBtn.Activated:Connect(function()
    if _G.ExecuteMacroCombo then _G.ExecuteMacroCombo() end
end)
stopBtn.Activated:Connect(function()
    if _G.SpookyStopMacro then _G.SpookyStopMacro() end
end)
extrasBtn.Activated:Connect(function()
    local slot = currentSlot(); slot.soruEnabled = not slot.soruEnabled; refreshUI()
end)
m1Btn.Activated:Connect(function()
    local slot = currentSlot(); slot.m1Enabled = not slot.m1Enabled; refreshUI()
end)
v3Btn.Activated:Connect(function()
    local slot = currentSlot(); slot.v3Enabled = not slot.v3Enabled; refreshUI()
end)

-- Persistent draggable mobile button: toggles only the Macro GUI visibility.
local floating = Instance.new("TextButton")
floating.Name = "ProjectMommyMacroMenuButton"
floating.Size = UDim2.fromOffset(64, 30)
floating.Position = UDim2.new(1, -92, 0.62, 0)
floating.BackgroundColor3 = Color3.fromRGB(15, 7, 13)
floating.Text = "MACRO"
floating.TextColor3 = pink
floating.Font = Enum.Font.Jura
floating.TextSize = 12
floating.Active = true
floating.Parent = screenGui
round(floating, 7); stroke(floating, pink, 1.5)
local dragging, dragInput, dragStart, startPos, moved = false, nil, nil, nil, false
floating.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true; moved = false; dragStart = input.Position; startPos = floating.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then dragging = false end
        end)
    end
end)
floating.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then dragInput = input end
end)
UserInputService.InputChanged:Connect(function(input)
    if dragging and input == dragInput and dragStart and startPos then
        local delta = input.Position - dragStart
        if delta.Magnitude > 5 then moved = true end
        floating.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)
floating.Activated:Connect(function()
    if moved then moved = false; return end
    panel.Visible = not panel.Visible
end)

-- Small external MAC button: directly starts/stops macro playback.
local macButton = Instance.new("TextButton")
macButton.Name = "ProjectMommyMacroExecuteButton"
macButton.Size = UDim2.fromOffset(42, 28)
macButton.Position = UDim2.new(1, -92, 0.62, 42)
macButton.BackgroundColor3 = Color3.fromRGB(15, 7, 13)
macButton.Text = "mac"
macButton.TextColor3 = pink
macButton.Font = Enum.Font.Jura
macButton.TextSize = 13
macButton.Active = true
macButton.Parent = screenGui
round(macButton, 7)
stroke(macButton, pink, 1.5)

-- Keep the execute button independently draggable on touch and mouse.
local macDragging, macDragInput, macDragStart, macStartPos, macMoved = false, nil, nil, nil, false
macButton.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseButton1 then
        macDragging = true
        macMoved = false
        macDragStart = input.Position
        macStartPos = macButton.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then macDragging = false end
        end)
    end
end)
macButton.InputChanged:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch or input.UserInputType == Enum.UserInputType.MouseMovement then
        macDragInput = input
    end
end)
registerConnection(UserInputService.InputChanged:Connect(function(input)
    if macDragging and input == macDragInput and macDragStart and macStartPos then
        local delta = input.Position - macDragStart
        if delta.Magnitude > 5 then macMoved = true end
        macButton.Position = UDim2.new(
            macStartPos.X.Scale, macStartPos.X.Offset + delta.X,
            macStartPos.Y.Scale, macStartPos.Y.Offset + delta.Y
        )
    end
end))
macButton.Activated:Connect(function()
    if macMoved then macMoved = false; return end
    if _G.ExecuteMacroCombo then _G.ExecuteMacroCombo() end
end)

closeBtn.Activated:Connect(function() panel.Visible = false end)

refreshUI()

local executeMacroCombo = nil

Spooky.Runtime = {}
function Spooky.Runtime.number(value, fallback, minimum, maximum)
    local n = tonumber(value)
    if not n or n ~= n or n == math.huge or n == -math.huge then n = fallback end
    return math.clamp(n, minimum, maximum)
end
function Spooky.Runtime.copy(value)
    if type(value) ~= "table" then return value end
    local result = {}
    for k, v in pairs(value) do result[k] = Spooky.Runtime.copy(v) end
    return result
end

do
    local VirtualInputManager = game:GetService("VirtualInputManager")
    local MacroRunning = false
    local MacroRunToken = 0

    local WeaponHelper = {}
    _G.SpookyWeaponHelper = WeaponHelper
    function WeaponHelper.toolToWeaponType(tool)
        if not tool or not tool:IsA("Tool") then return nil end
        if tool:GetAttribute("WeaponType") == "Gun" or tool:FindFirstChild("RemoteFunctionShoot") then return "Gun" end
        local tip = string.lower(tool.ToolTip or ""):gsub("%s+", " "):match("^%s*(.-)%s*$") or ""
        if tip == "melee" then return "Melee"
        elseif tip == "blox fruit" or tip == "fruit" then return "Fruit"
        elseif tip == "sword" then return "Sword"
        elseif tip == "gun" then return "Gun" end
        local name = string.lower(tool.Name)
        if name:find("katana") or name:find("blade") or name:find("saber") or name:find("sword") or name:find("dagger") or name:find("trident") or name:find("cane") or name:find("pole") or name:find("scythe") or name:find("anchor") then
            return "Sword"
        elseif name:find("rifle") or name:find("gun") or name:find("slingshot") or name:find("cannon") or name:find("bazooka") or name:find("kabucha") or name:find("guitar") then
            return "Gun"
        elseif name:find("step") or name:find("karate") or name:find("kung fu") or name:find("claw") or name:find("talon") or name:find("superhuman") or name:find("godhuman") or name:find("sanguine") or name:find("combat") then
            return "Melee"
        elseif name:find("fruit") or name:find("bomb") or name:find("spike") or name:find("chop") or name:find("spring") or name:find("smoke") or name:find("flame") or name:find("ice") or name:find("sand") or name:find("dark") or name:find("light") or name:find("magma") or name:find("quake") or name:find("buddha") or name:find("string") or name:find("phoenix") or name:find("portal") or name:find("rumble") or name:find("blizzard") or name:find("gravity") or name:find("dough") or name:find("shadow") or name:find("venom") or name:find("control") or name:find("spirit") or name:find("dragon") or name:find("leopard") or name:find("kitsune") or name:find("trex") or name:find("mammoth") or name:find("sound") or name:find("gas") or name:find("yeti") then
            return "Fruit"
        end
        return nil
    end

    function WeaponHelper.getEquippedWeaponType()
        local char = LocalPlayer.Character
        if not char then return nil, nil end
        for _, item in ipairs(char:GetChildren()) do
            if item:IsA("Tool") then
                local wType = WeaponHelper.toolToWeaponType(item)
                if wType then return wType, item end
            end
        end
        return nil, nil
    end

    function WeaponHelper.findToolByType(weaponType)
        local char = LocalPlayer.Character
        local backpack = LocalPlayer:FindFirstChildOfClass("Backpack")
        local pools = {char or false, backpack or false}
        for _, container in ipairs(pools) do
            if container then
                for _, item in ipairs(container:GetChildren()) do
                    if item:IsA("Tool") and WeaponHelper.toolToWeaponType(item) == weaponType then
                        return item
                    end
                end
            end
        end
        return nil
    end

    function WeaponHelper.getHotbarKeyForTool(tool)
        if not tool then return nil end
        local pGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local hotbar = pGui and pGui:FindFirstChild("Backpack") and pGui.Backpack:FindFirstChild("Hotbar")
        local container = hotbar and hotbar:FindFirstChild("Container")
        if not container then return nil end
        local slotNum = nil
        for _, elem in ipairs(container:GetDescendants()) do
            if elem:IsA("GuiObject") and elem:GetAttribute("ItemName") == tool.Name then
                slotNum = math.floor(tonumber(elem.LayoutOrder) or 0)
                if slotNum > 0 then break end
            end
        end
        local keyMap = {
            [1] = Enum.KeyCode.One, [2] = Enum.KeyCode.Two, [3] = Enum.KeyCode.Three,
            [4] = Enum.KeyCode.Four, [5] = Enum.KeyCode.Five, [6] = Enum.KeyCode.Six,
            [7] = Enum.KeyCode.Seven, [8] = Enum.KeyCode.Eight, [9] = Enum.KeyCode.Nine,
            [10] = Enum.KeyCode.Zero
        }
        return keyMap[slotNum]
    end

    function WeaponHelper.equipWeaponType(weaponType)
        if not weaponType or weaponType == "None" then return true end
        local curType = WeaponHelper.getEquippedWeaponType()
        if curType == weaponType then return true end

        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        local tool = WeaponHelper.findToolByType(weaponType)
        if not hum or not tool then return false end

        local hotbarKey = WeaponHelper.getHotbarKeyForTool(tool)
        if hotbarKey and VirtualInputManager then
            pcall(function()
                VirtualInputManager:SendKeyEvent(true, hotbarKey, false, game)
                task.wait(0.02)
                VirtualInputManager:SendKeyEvent(false, hotbarKey, false, game)
            end)
            local deadline = tick() + 0.18
            repeat
                if WeaponHelper.getEquippedWeaponType() == weaponType then return true end
                task.wait(0.015)
            until tick() >= deadline
        end

        pcall(function()
            hum:EquipTool(tool)
        end)
        local deadline2 = tick() + 0.25
        repeat
            if WeaponHelper.getEquippedWeaponType() == weaponType then return true end
            task.wait(0.015)
        until tick() >= deadline2
        return WeaponHelper.getEquippedWeaponType() == weaponType
    end

    function WeaponHelper.isCharacterBusyOrStunned()
        local char = LocalPlayer.Character
        if not char then return true end
        local busy = char:FindFirstChild("Busy")
        local stun = char:FindFirstChild("Stun")
        local isBusy = busy and (busy.Value == true or (tonumber(busy.Value) or 0) > 0)
        local isStun = stun and (stun.Value == true or (tonumber(stun.Value) or 0) > 0)
        return (isBusy or isStun)
    end

    function WeaponHelper.findSkillCooldown(toolName, skillKey)
        local pGui = LocalPlayer:FindFirstChildOfClass("PlayerGui")
        local main = pGui and pGui:FindFirstChild("Main")
        local skills = main and main:FindFirstChild("Skills")
        if not skills then return nil end
        local toolFrame = skills:FindFirstChild(toolName or "")
        if not toolFrame then
            local normalized = string.lower(toolName or ""):gsub("[^%w]", "")
            for _, child in ipairs(skills:GetChildren()) do
                local cn = string.lower(child.Name):gsub("[^%w]", "")
                if cn == normalized or cn == normalized .. normalized then
                    toolFrame = child
                    break
                end
            end
        end
        local skillFrame = toolFrame and toolFrame:FindFirstChild(tostring(skillKey or ""))
        local cdFrame = skillFrame and skillFrame:FindFirstChild("Cooldown")
        if cdFrame and cdFrame:IsA("GuiObject") then return cdFrame end
        return nil
    end

    function WeaponHelper.isSkillOnCooldown(toolName, skillKey)
        local cd = WeaponHelper.findSkillCooldown(toolName, skillKey)
        if not cd or not cd.Parent or not cd.Visible then return false end
        local sx = cd.Size.X
        return (math.abs(sx.Scale) > 0.005 or math.abs(sx.Offset) > 2)
    end

    function WeaponHelper.isTransformed()
        local char = LocalPlayer.Character
        if not char then return false end
        local attrs = {"Transformed", "Transformation", "IsTransformed", "FruitTransformed"}
        for _, attr in ipairs(attrs) do
            if char:GetAttribute(attr) == true then return true end
        end
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum and hum.HipHeight > 3.5 then return true end
        return false
    end

    local activeContext
    Spooky.IsMacroRunning=function() return MacroRunning end
    local syntheticKeys = {}
    _G.IsSyntheticKey = function(key)
        local name = typeof(key) == "EnumItem" and key.Name or tostring(key)
        if (syntheticKeys[name] or 0) > os.clock() then return true end
        return false
    end
    Spooky.IsMacroSyntheticKey = _G.IsSyntheticKey

    local function status(text, running)
        for _, label in pairs({_G.MacroStatusLabel or false, _G.MacroFloatingStatus or false}) do
            if label and label.Parent then
                label.Text = text
                label.TextColor3 = running and Color3.fromRGB(255, 170, 70) or Color3.fromRGB(130, 230, 255)
            end
        end
    end
    local function release(ctx)
        if not ctx then return end
        for key in pairs(ctx.keys) do
            syntheticKeys[key.Name] = os.clock() + 0.15
            pcall(function() VirtualInputManager:SendKeyEvent(false, key, false, game) end)
            ctx.keys[key] = nil
        end
        if ctx.tool then pcall(function() ctx.tool:Deactivate() end); ctx.tool = nil end
    end
    local function stopMacro(reason)
        MacroRunning = false
        MacroRunToken += 1
        local ctx = activeContext
        activeContext = nil
        release(ctx)
        status("READY [" .. (Settings.macroTriggerKey or "T") .. "]", false)
    end
    _G.SpookyStopMacro = function()
        stopMacro("Stopped")
        if _G.SpookyStopLegacyMacro then _G.SpookyStopLegacyMacro() end
    end
    registerConnection(LocalPlayer.CharacterRemoving:Connect(function() _G.SpookyStopMacro() end))

    executeMacroCombo = function()
        if MacroRunning then stopMacro("Stopped"); return end
        if UserInputService:GetFocusedTextBox() or not isCurrentSession() then return end
        if _G.SpookyStopLegacyMacro then _G.SpookyStopLegacyMacro() end
        local char = LocalPlayer.Character
        local hum = char and char:FindFirstChildOfClass("Humanoid")
        if not hum or hum.Health <= 0 then return end
        local index = math.floor(Spooky.Runtime.number(Settings.macroActiveSlot, 1, 1, 5))
        local source = (Settings.macroSlots or {})[index]
        local slot = Spooky.Runtime.copy(source or {steps = Settings.macroCustomSteps or {}})
        local steps = slot.steps or {}
        MacroRunToken += 1
        MacroRunning = true
        local ctx = {token = MacroRunToken, keys = {}, character = char, loop = Settings.macroLoop == true}
        activeContext = ctx
        status("RUNNING SLOT " .. index, true)
        task.spawn(function()
            local function valid()
                return activeContext == ctx and MacroRunning and MacroRunToken == ctx.token
                    and isCurrentSession() and LocalPlayer.Character == char and hum.Parent and hum.Health > 0
            end
            local function waitFor(seconds)
                local deadline = os.clock() + Spooky.Runtime.number(seconds, 0, 0, 10)
                while valid() and os.clock() < deadline do
                    task.wait(math.min(0.02, deadline - os.clock()))
                end
                return valid()
            end
            local function press(name, seconds)
                if not valid() then return false end
                local key = Enum.KeyCode[name]
                if not key then return false end
                ctx.keys[key] = true
                syntheticKeys[name] = os.clock() + seconds + 0.2
                if _G.MarkSyntheticKey then _G.MarkSyntheticKey(name, seconds + 0.2) end
                local ok = pcall(function() VirtualInputManager:SendKeyEvent(true, key, false, game) end)
                if ok then waitFor(seconds) end

                if ctx.keys[key] then
                    pcall(function() VirtualInputManager:SendKeyEvent(false, key, false, game) end)
                    ctx.keys[key] = nil
                end
                return ok and valid()
            end
            local function ready()
                local deadline = os.clock() + 1.5
                while valid() and WeaponHelper.isCharacterBusyOrStunned() and os.clock() < deadline do waitFor(0.02) end
                return valid() and not WeaponHelper.isCharacterBusyOrStunned()
            end
            local function equip(weapon)
                if not valid() then return false end

                local tool = WeaponHelper.findToolByType(weapon)
                if not tool then return false end
                if tool.Parent ~= char then hum:EquipTool(tool) end
                local deadline = os.clock() + 0.4
                while valid() and tool.Parent ~= char and os.clock() < deadline do waitFor(0.02) end
                return valid() and tool.Parent == char, tool
            end
            local function m1(weapon, count)
                if not ready() then return end
                local ok, tool = equip(weapon or "Melee")
                if not ok then return end
                for _ = 1, math.floor(Spooky.Runtime.number(count, 2, 1, 6)) do
                    if not valid() then break end
                    ctx.tool = tool
                    tool:Activate()
                    waitFor(0.035)
                    if ctx.tool == tool then tool:Deactivate(); ctx.tool = nil end
                    if not waitFor(0.08) then break end
                end
            end
            local function extras(position)
                if not valid() then return end
                if slot.soruEnabled and Spooky.Runtime.number(slot.soruAfter, 0, 0, 10) == position and ready() then
                    press("R", 0.04); waitFor(0.12)
                end
                if slot.m1Enabled and Spooky.Runtime.number(slot.m1After, 0, 0, 10) == position then m1(slot.m1Weapon, slot.m1Count) end
                if slot.v3Enabled and Spooky.Runtime.number(slot.v3After, 0, 0, 10) == position and ready() then
                    local remotes = ReplicatedStorage:FindFirstChild("Remotes")
                    local remote = remotes and remotes:FindFirstChild("CommE")
                    if remote then remote:FireServer("ActivateAbility") end
                    waitFor(0.08)
                end
            end
            local function choose(block)
                local weapon, skill = block.weapon, tostring(block.skill or ""):upper()
                local tool = WeaponHelper.findToolByType(weapon)
                if tool and not WeaponHelper.isSkillOnCooldown(tool.Name, skill) then
                    return weapon, skill, block.mode, block.hold
                end
                if block.fallbackEnabled then
                    weapon, skill = block.fallbackWeapon, tostring(block.fallbackSkill or ""):upper()
                    tool = WeaponHelper.findToolByType(weapon)
                    if tool and not WeaponHelper.isSkillOnCooldown(tool.Name, skill) then
                        return weapon, skill, block.fallbackMode, block.fallbackHold
                    end
                elseif tool then
                    local deadline = os.clock() + 1.5
                    while valid() and WeaponHelper.isSkillOnCooldown(tool.Name, skill) and os.clock() < deadline do waitFor(0.02) end
                    if valid() and not WeaponHelper.isSkillOnCooldown(tool.Name, skill) then
                        return weapon, skill, block.mode, block.hold
                    end
                end
            end
            local ok, err = pcall(function()
                local trigger = Enum.KeyCode[Settings.macroTriggerKey or "T"]
                local deadline = os.clock() + 0.5
                while trigger and valid() and UserInputService:IsKeyDown(trigger) and os.clock() < deadline do waitFor(0.02) end
                repeat
                    extras(0)
                    for i = 1, 10 do
                        if not valid() then break end
                        local block = steps[i]
                        if type(block) == "table" and block.enabled and ready() then
                            local weapon, skill, mode, hold = choose(block)
                            if weapon and equip(weapon) and valid() then
                                if skill == "TAP" or skill == "M1" then
                                    m1(weapon, 1)
                                elseif skill:match("^[ZXCVF]$") then
                                    mode = tostring(mode or (hold == true and "Hold" or "Tap")):lower()
                                    local transform = mode == "transform"
                                    local tool = char:FindFirstChildOfClass("Tool")
                                    local name = tool and tool.Name:lower():gsub("[^%w]", "") or ""
                                    local forms = {dragon=true,gas=true,kitsune=true,leopard=true,mammoth=true,phoenix=true,tiger=true,trex=true,venom=true,yeti=true,empyrean=true,fiend=true,werewolf=true,buddha=true}
                                    local transformOK = not transform or (weapon == "Fruit" and skill == "V" and forms[name] and not WeaponHelper.isTransformed())
                                    if transformOK and ready() then
                                        local duration = mode == "hold" and Spooky.Runtime.number(hold, 0.35, 0.03, 5) or 0.05
                                        press(skill, duration)
                                        if valid() then
                                            for _ = 1, math.floor(Spooky.Runtime.number(block.jumpsAfter or block.postJumps, 0, 0, 5)) do
                                                if not press("Space", 0.035) then break end
                                                waitFor(0.08)
                                            end
                                        end
                                    end
                                end
                                waitFor(Spooky.Runtime.number(block.delay, 0.12, 0, 5))
                            end
                        end
                        extras(i)
                    end
                    if ctx.loop then waitFor(0.1) end
                until not ctx.loop or not valid()
            end)
            if activeContext == ctx then
                stopMacro(ok and "Completed" or "Error")
                if not ok then warn("[Spooky Macro] " .. tostring(err)); status("STOPPED: playback error", false) end
            end
        end)
    end
    _G.ExecuteMacroCombo = executeMacroCombo
end

-- Macro hotkey support (the mobile floating button is a GUI show/hide toggle).
registerConnection(UserInputService.InputBegan:Connect(function(input, gameProcessed)
    if gameProcessed or UserInputService:GetFocusedTextBox() then return end
    if _G.IsSyntheticKey and _G.IsSyntheticKey(input.KeyCode) then return end
    if not _G.MacroMasterEnabled then return end
    local keyName = Settings.macroTriggerKey or "T"
    local keyCode = Enum.KeyCode[keyName]
    if keyCode and input.KeyCode == keyCode then
        if _G.ExecuteMacroCombo then _G.ExecuteMacroCombo() end
    end
end))

registerConnection(LocalPlayer.AncestryChanged:Connect(function(_, parent)
    if not parent then
        if _G.SpookyStopMacro then _G.SpookyStopMacro() end
        for _, connection in ipairs(connections) do pcall(function() connection:Disconnect() end) end
    end
end))
