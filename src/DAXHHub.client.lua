-- DAXH HUB V3 - URBAN RELOAD
-- Watermark: VS M7MD
-- Safe local HUD for a Roblox experience you own.
-- Place this LocalScript in StarterPlayer > StarterPlayerScripts.

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "DAXH_HUB_V3"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local GREEN = Color3.fromRGB(57, 255, 20)
local DARK = Color3.fromRGB(18, 22, 20)
local PANEL = Color3.fromRGB(27, 33, 29)
local WHITE = Color3.fromRGB(245, 245, 245)

local function round(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
end

local function outline(parent, thickness)
    local s = Instance.new("UIStroke")
    s.Color = GREEN
    s.Thickness = thickness or 1
    s.Parent = parent
end

local watermark = Instance.new("Frame")
watermark.Name = "VSM7MD_Watermark"
watermark.Size = UDim2.fromOffset(166, 38)
watermark.Position = UDim2.new(0, 12, 1, -52)
watermark.BackgroundColor3 = DARK
watermark.BackgroundTransparency = 0.12
watermark.BorderSizePixel = 0
watermark.Parent = gui
round(watermark, 10)
outline(watermark, 1.5)

local wmText = Instance.new("TextLabel")
wmText.BackgroundTransparency = 1
wmText.Size = UDim2.fromScale(1, 1)
wmText.Font = Enum.Font.GothamBold
wmText.Text = "VS M7MD  •  ONLINE"
wmText.TextColor3 = GREEN
wmText.TextSize = 14
wmText.Parent = watermark

local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Size = UDim2.fromOffset(276, 308)
panel.Position = UDim2.new(0.5, -138, 0.5, -132)
panel.BackgroundColor3 = DARK
panel.BorderSizePixel = 0
panel.Parent = gui
local panelScale = Instance.new("UIScale")
panelScale.Scale = 1
panelScale.Parent = panel

local function updateMobileScale()
    local camera = workspace.CurrentCamera
    if not camera then return end
    local viewport = camera.ViewportSize
    local scale = math.min(1, viewport.X / 390, viewport.Y / 520)
    panelScale.Scale = math.clamp(scale, 0.78, 1)
end

updateMobileScale()
if workspace.CurrentCamera then
    workspace.CurrentCamera:GetPropertyChangedSignal("ViewportSize"):Connect(updateMobileScale)
end

round(panel, 14)
outline(panel, 2)

local sizeLimit = Instance.new("UISizeConstraint")
sizeLimit.MinSize = Vector2.new(250, 250)
sizeLimit.MaxSize = Vector2.new(320, 300)
sizeLimit.Parent = panel

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(12, 9)
title.Size = UDim2.new(1, -24, 0, 28)
title.Font = Enum.Font.GothamBold
title.Text = "DAXH HUB V3"
title.TextColor3 = GREEN
title.TextSize = 20
title.Parent = panel
title.Active = true

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.fromOffset(10, 37)
subtitle.Size = UDim2.new(1, -20, 0, 18)
subtitle.Font = Enum.Font.Gotham
subtitle.Text = "URBAN RELOAD  |  VS M7MD"
subtitle.TextColor3 = WHITE
subtitle.TextTransparency = 0.18
subtitle.TextSize = 10
subtitle.Parent = panel

local function makeButton(label, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -24, 0, 38)
    b.Position = UDim2.fromOffset(12, y)
    b.BackgroundColor3 = PANEL
    b.BorderSizePixel = 0
    b.AutoButtonColor = true
    b.Font = Enum.Font.GothamBold
    b.Text = label
    b.TextColor3 = WHITE
    b.TextSize = 13
    b.Parent = panel
    round(b, 9)
    outline(b, 1)
    return b
end

local crosshair = Instance.new("TextLabel")
crosshair.Name = "LocalCrosshair"
crosshair.BackgroundTransparency = 1
crosshair.AnchorPoint = Vector2.new(0.5, 0.5)
crosshair.Position = UDim2.fromScale(0.5, 0.5)
crosshair.Size = UDim2.fromOffset(34, 34)
crosshair.Font = Enum.Font.GothamBold
crosshair.Text = "+"
crosshair.TextColor3 = GREEN
crosshair.TextSize = 30
crosshair.Visible = false
crosshair.Parent = gui

local crosshairButton = makeButton("مؤشر الشاشة: OFF", 66)
crosshairButton.Activated:Connect(function()
    crosshair.Visible = not crosshair.Visible
    crosshairButton.Text = crosshair.Visible and "مؤشر الشاشة: ON" or "مؤشر الشاشة: OFF"
end)

local fpsLabel = Instance.new("TextLabel")
fpsLabel.BackgroundTransparency = 1
fpsLabel.Position = UDim2.fromOffset(12, 111)
fpsLabel.Size = UDim2.new(1, -24, 0, 22)
fpsLabel.Font = Enum.Font.GothamBold
fpsLabel.Text = "FPS: --"
fpsLabel.TextColor3 = GREEN
fpsLabel.TextSize = 14
fpsLabel.Parent = panel

local fpsButton = makeButton("عداد FPS: ON", 143)
local fpsEnabled = true
fpsButton.Activated:Connect(function()
    fpsEnabled = not fpsEnabled
    fpsLabel.Visible = fpsEnabled
    fpsButton.Text = fpsEnabled and "عداد FPS: ON" or "عداد FPS: OFF"
end)

local watermarkButton = makeButton("العلامة المائية: ON", 187)
watermarkButton.Activated:Connect(function()
    watermark.Visible = not watermark.Visible
    watermarkButton.Text = watermark.Visible and "العلامة المائية: ON" or "العلامة المائية: OFF"
end)

-- Safe highlight for NPC/models explicitly tagged "DAXH_Target" in your own experience.
local CollectionService = game:GetService("CollectionService")
local targetHighlightsEnabled = false

local targetButton = makeButton("تمييز أهداف التدريب: OFF", 231)
local function refreshTargetHighlights()
    for _, target in ipairs(CollectionService:GetTagged("DAXH_Target")) do
        if target:IsA("Model") then
            local existing = target:FindFirstChild("DaxhTrainingHighlight")
            if targetHighlightsEnabled then
                if not existing then
                    local h = Instance.new("Highlight")
                    h.Name = "DaxhTrainingHighlight"
                    h.FillColor = GREEN
                    h.OutlineColor = WHITE
                    h.FillTransparency = 0.55
                    h.DepthMode = Enum.HighlightDepthMode.Occluded
                    h.Parent = target
                end
            elseif existing then
                existing:Destroy()
            end
        end
    end
end

targetButton.Activated:Connect(function()
    targetHighlightsEnabled = not targetHighlightsEnabled
    targetButton.Text = targetHighlightsEnabled and "تمييز أهداف التدريب: ON" or "تمييز أهداف التدريب: OFF"
    refreshTargetHighlights()
end)

CollectionService:GetInstanceAddedSignal("DAXH_Target"):Connect(function()
    if targetHighlightsEnabled then refreshTargetHighlights() end
end)
CollectionService:GetInstanceRemovedSignal("DAXH_Target"):Connect(function(target)
    local existing = target:FindFirstChild("DaxhTrainingHighlight")
    if existing then existing:Destroy() end
end)

local hideButton = makeButton("إخفاء القائمة", 275)

local openButton = Instance.new("TextButton")
openButton.Size = UDim2.fromOffset(48, 44)
openButton.Position = UDim2.new(1, -62, 0, 16)
openButton.BackgroundColor3 = DARK
openButton.Text = "D"
openButton.TextColor3 = GREEN
openButton.TextSize = 20
openButton.Font = Enum.Font.GothamBold
openButton.Visible = false
openButton.Parent = gui
round(openButton, 11)
outline(openButton, 1.5)

hideButton.Activated:Connect(function()
    panel.Visible = false
    openButton.Visible = true
end)

openButton.Activated:Connect(function()
    panel.Visible = true
    openButton.Visible = false
end)

-- Drag the panel using touch or mouse from its header area.
local dragging = false
local dragStart
local startPosition

local function updateDrag(input)
    local delta = input.Position - dragStart
    panel.Position = UDim2.new(
        startPosition.X.Scale,
        startPosition.X.Offset + delta.X,
        startPosition.Y.Scale,
        startPosition.Y.Offset + delta.Y
    )
end

title.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
        or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPosition = panel.Position
        input.Changed:Connect(function()
            if input.UserInputState == Enum.UserInputState.End then
                dragging = false
            end
        end)
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
        or input.UserInputType == Enum.UserInputType.Touch) then
        updateDrag(input)
    end
end)

local frames, elapsed = 0, 0
RunService.RenderStepped:Connect(function(dt)
    frames += 1
    elapsed += dt
    if elapsed >= 1 then
        if fpsEnabled then
            fpsLabel.Text = "FPS: " .. tostring(math.floor(frames / elapsed + 0.5))
        end
        frames, elapsed = 0, 0
    end
end)

UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.RightShift then
        panel.Visible = not panel.Visible
        openButton.Visible = not panel.Visible
    end
end)
