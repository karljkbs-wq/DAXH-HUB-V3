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

local function round(parent, radius)
    local c = Instance.new("UICorner")
    c.CornerRadius = UDim.new(0, radius)
    c.Parent = parent
end

local function outline(parent)
    local s = Instance.new("UIStroke")
    s.Color = GREEN
    s.Thickness = 2
    s.Parent = parent
end

local watermark = Instance.new("Frame")
watermark.Name = "VSM7MD_Watermark"
watermark.Size = UDim2.fromOffset(180, 40)
watermark.Position = UDim2.new(0, 14, 1, -58)
watermark.BackgroundColor3 = DARK
watermark.BackgroundTransparency = 0.2
watermark.BorderSizePixel = 0
watermark.Parent = gui
round(watermark, 10)
outline(watermark)

local wmText = Instance.new("TextLabel")
wmText.BackgroundTransparency = 1
wmText.Size = UDim2.fromScale(1, 1)
wmText.Font = Enum.Font.GothamBold
wmText.Text = "VS M7MD"
wmText.TextColor3 = GREEN
wmText.TextSize = 20
wmText.Parent = watermark

task.spawn(function()
    while gui.Parent do
        wmText.TextTransparency = 0.25
        task.wait(0.5)
        wmText.TextTransparency = 0
        task.wait(0.5)
    end
end)

local panel = Instance.new("Frame")
panel.Name = "MainPanel"
panel.Size = UDim2.fromOffset(270, 220)
panel.Position = UDim2.new(0.5, -135, 0.5, -110)
panel.BackgroundColor3 = DARK
panel.BorderSizePixel = 0
panel.Parent = gui
round(panel, 12)
outline(panel)

local title = Instance.new("TextLabel")
title.BackgroundTransparency = 1
title.Position = UDim2.fromOffset(10, 8)
title.Size = UDim2.new(1, -20, 0, 30)
title.Font = Enum.Font.GothamBold
title.Text = "DAXH HUB V3"
title.TextColor3 = GREEN
title.TextSize = 19
title.Parent = panel

local subtitle = Instance.new("TextLabel")
subtitle.BackgroundTransparency = 1
subtitle.Position = UDim2.fromOffset(10, 36)
subtitle.Size = UDim2.new(1, -20, 0, 20)
subtitle.Font = Enum.Font.Gotham
subtitle.Text = "URBAN RELOAD | VS M7MD"
subtitle.TextColor3 = Color3.new(1, 1, 1)
subtitle.TextSize = 10
subtitle.Parent = panel

local function makeButton(label, y)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, -20, 0, 36)
    b.Position = UDim2.fromOffset(10, y)
    b.BackgroundColor3 = PANEL
    b.BorderSizePixel = 0
    b.Font = Enum.Font.GothamBold
    b.Text = label
    b.TextColor3 = Color3.new(1, 1, 1)
    b.TextSize = 13
    b.Parent = panel
    round(b, 8)
    local s = Instance.new("UIStroke")
    s.Color = GREEN
    s.Thickness = 1
    s.Parent = b
    return b
end

local crosshair = Instance.new("TextLabel")
crosshair.Name = "LocalCrosshair"
crosshair.BackgroundTransparency = 1
crosshair.AnchorPoint = Vector2.new(0.5, 0.5)
crosshair.Position = UDim2.fromScale(0.5, 0.5)
crosshair.Size = UDim2.fromOffset(30, 30)
crosshair.Font = Enum.Font.GothamBold
crosshair.Text = "+"
crosshair.TextColor3 = GREEN
crosshair.TextSize = 28
crosshair.Visible = false
crosshair.Parent = gui

local crosshairButton = makeButton("مؤشر الشاشة: OFF", 68)
crosshairButton.Activated:Connect(function()
    crosshair.Visible = not crosshair.Visible
    crosshairButton.Text = crosshair.Visible and "مؤشر الشاشة: ON" or "مؤشر الشاشة: OFF"
end)

local fpsLabel = Instance.new("TextLabel")
fpsLabel.BackgroundTransparency = 1
fpsLabel.Position = UDim2.fromOffset(10, 112)
fpsLabel.Size = UDim2.new(1, -20, 0, 22)
fpsLabel.Font = Enum.Font.Gotham
fpsLabel.Text = "FPS: --"
fpsLabel.TextColor3 = GREEN
fpsLabel.TextSize = 13
fpsLabel.Parent = panel

local hideButton = makeButton("إخفاء القائمة", 160)
local openButton = Instance.new("TextButton")
openButton.Size = UDim2.fromOffset(48, 42)
openButton.Position = UDim2.new(1, -62, 0, 18)
openButton.BackgroundColor3 = DARK
openButton.Text = "D"
openButton.TextColor3 = GREEN
openButton.TextSize = 20
openButton.Font = Enum.Font.GothamBold
openButton.Visible = false
openButton.Parent = gui
round(openButton, 10)
outline(openButton)

hideButton.Activated:Connect(function()
    panel.Visible = false
    openButton.Visible = true
end)
openButton.Activated:Connect(function()
    panel.Visible = true
    openButton.Visible = false
end)

local frames, elapsed = 0, 0
RunService.RenderStepped:Connect(function(dt)
    frames += 1
    elapsed += dt
    if elapsed >= 1 then
        fpsLabel.Text = "FPS: " .. tostring(math.floor(frames / elapsed + 0.5))
        frames, elapsed = 0, 0
    end
end)

UserInputService.InputBegan:Connect(function(input, processed)
    if not processed and input.KeyCode == Enum.KeyCode.RightShift then
        panel.Visible = not panel.Visible
        openButton.Visible = not panel.Visible
    end
end)
