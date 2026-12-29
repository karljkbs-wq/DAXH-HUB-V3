--==============================================================
-- HMDvs | Script شامل لـ Roblox
-- واجهة قابلة للسحب + تصغير/تكبير + زر إخفاء عائم
--==============================================================

local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

while not LocalPlayer.Character do task.wait(0.1) end
while not LocalPlayer.Character:FindFirstChild("HumanoidRootPart") do task.wait(0.1) end

--==============================================================
-- 1) الإعدادات
--==============================================================
local Config = {
    SpeedEnabled = true, SpeedValue = 50,
    JumpEnabled = true, JumpPower = 150,
    FlyEnabled = false, FlySpeed = 100,
    AimBotEnabled = false, AimBotRange = 500,
    InvisibleEnabled = false,
    ESPEnabled = false,
    WallHackEnabled = false,
    NoDieEnabled = true,
    BulletTrackEnabled = false,
    ClockVisible = true,
    ClockSize = 30,
}

--==============================================================
-- 2) الواجهة الأساسية
--==============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HMDvs_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 260, 0, 420)
MainFrame.Position = UDim2.new(0, 20, 0, 80)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Parent = ScreenGui
Instance.new("UICorner", MainFrame).CornerRadius = UDim.new(0, 10)

local TitleBar = Instance.new("Frame")
TitleBar.Size = UDim2.new(1, 0, 0, 30)
TitleBar.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
TitleBar.BorderSizePixel = 0
TitleBar.Active = true
TitleBar.Parent = MainFrame
Instance.new("UICorner", TitleBar).CornerRadius = UDim.new(0, 10)

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, -60, 1, 0)
Title.Position = UDim2.new(0, 8, 0, 0)
Title.BackgroundTransparency = 1
Title.Text = "HMDvs - القائمة الرئيسية"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = TitleBar

local MinBtn = Instance.new("TextButton")
MinBtn.Size = UDim2.new(0, 22, 0, 22)
MinBtn.Position = UDim2.new(1, -50, 0, 4)
MinBtn.BackgroundColor3 = Color3.fromRGB(80, 120, 200)
MinBtn.Text = "—"
MinBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
MinBtn.Font = Enum.Font.SourceSansBold
MinBtn.TextSize = 14
MinBtn.BorderSizePixel = 0
MinBtn.Parent = TitleBar
Instance.new("UICorner", MinBtn).CornerRadius = UDim.new(0, 4)

local CloseBtn = Instance.new("TextButton")
CloseBtn.Size = UDim2.new(0, 22, 0, 22)
CloseBtn.Position = UDim2.new(1, -26, 0, 4)
CloseBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
CloseBtn.Text = "X"
CloseBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
CloseBtn.Font = Enum.Font.SourceSansBold
CloseBtn.TextSize = 14
CloseBtn.BorderSizePixel = 0
CloseBtn.Parent = TitleBar
Instance.new("UICorner", CloseBtn).CornerRadius = UDim.new(0, 4)

-- زر الإخفاء العائم
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 60, 0, 40)
OpenBtn.Position = UDim2.new(0, 20, 0, 40)
OpenBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
OpenBtn.Text = "HMDvs"
OpenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenBtn.Font = Enum.Font.SourceSansBold
OpenBtn.TextSize = 14
OpenBtn.Visible = false
OpenBtn.BorderSizePixel = 0
OpenBtn.Parent = ScreenGui
Instance.new("UICorner", OpenBtn).CornerRadius = UDim.new(0, 6)

--==============================================================
-- 3) السحب (Drag)
--==============================================================
local function makeDraggable(frame, dragBar)
    local dragging, dragStart, startPos = false, nil, nil
    dragBar.InputBegan:Connect(function(input)
        if input.UserInputType == Enum.UserInputType.MouseButton1 or input.UserInputType == Enum.UserInputType.Touch then
            dragging = true
            dragStart = input.Position
            startPos = frame.Position
            input.Changed:Connect(function()
                if input.UserInputState == Enum.UserInputState.End then
                    dragging = false
                end
            end)
        end
    end)
    dragBar.InputChanged:Connect(function(input)
        if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement or input.UserInputType == Enum.UserInputType.Touch) then
            local delta = input.Position - dragStart
            frame.Position = UDim2.new(
                startPos.X.Scale, startPos.X.Offset + delta.X,
                startPos.Y.Scale, startPos.Y.Offset + delta.Y
            )
        end
    end)
end
makeDraggable(MainFrame, TitleBar)

--==============================================================
-- 4) زر التصغير / التكبير
--==============================================================
local minimized = false
local savedYPositions = {}
local minBtn, openBtn

MinBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    if minimized then
        -- احفظ مواقع العناصر
        for _, child in ipairs(MainFrame:GetChildren()) do
            if child:IsA("GuiObject") and child ~= TitleBar then
                table.insert(savedYPositions, child)
                child.Visible = false
            end
        end
        MainFrame.Size = UDim2.new(0, 260, 0, 30)
        MinBtn.Text = "▢"
    else
        for _, child in ipairs(savedYPositions) do
            if child and child.Parent then child.Visible = true end
        end
        savedYPositions = {}
        MainFrame.Size = UDim2.new(0, 260, 0, 420)
        MinBtn.Text = "—"
    end
end)

CloseBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = false
    OpenBtn.Visible = true
end)

OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenBtn.Visible = false
end)

--==============================================================
-- 5) أزرار التبديل
--==============================================================
local function createToggle(text, yPos, callback)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, -20, 0, 28)
    btn.Position = UDim2.new(0, 10, 0, yPos)
    btn.BackgroundColor3 = Color3.fromRGB(60, 60, 90)
    btn.BorderSizePixel = 0
    btn.Text = "● " .. text
    btn.TextColor3 = Color3.fromRGB(255, 255, 255)
    btn.Font = Enum.Font.SourceSans
    btn.TextSize = 14
    btn.Parent = MainFrame
    Instance.new("UICorner", btn).CornerRadius = UDim.new(0, 5)

    local on = false
    btn.MouseButton1Click:Connect(function()
        on = not on
        btn.BackgroundColor3 = on and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(60, 60, 90)
        callback(on)
    end)
    return btn
end

--==============================================================
-- 6) السرعة
--==============================================================
local function setSpeed(v)
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char.Humanoid.WalkSpeed = v
    end
end

createToggle("السرعة (Speed)", 40, function(on)
    Config.SpeedEnabled = on
    setSpeed(on and Config.SpeedValue or 16)
end)

--==============================================================
-- 7) القفز العالي
--==============================================================
createToggle("القفز العالي", 72, function(on)
    Config.JumpEnabled = on
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char.Humanoid.JumpPower = on and Config.JumpPower or 50
        char.Humanoid.UseJumpPower = true
    end
end)

--==============================================================
-- 8) الطيران
--==============================================================
createToggle("الطيران (Fly)", 104, function(on)
    Config.FlyEnabled = on
end)

local flyBodyVelocity, flyBodyGyro
local function startFly()
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end

    flyBodyVelocity = Instance.new("BodyVelocity")
    flyBodyVelocity.MaxForce = Vector3.new(1e5, 1e5, 1e5)
    flyBodyVelocity.Velocity = Vector3.new(0, 0, 0)
    flyBodyVelocity.Parent = hrp

    flyBodyGyro = Instance.new("BodyGyro")
    flyBodyGyro.MaxTorque = Vector3.new(1e5, 1e5, 1e5)
    flyBodyGyro.P = 1e4
    flyBodyGyro.Parent = hrp
end

local function stopFly()
    if flyBodyVelocity then flyBodyVelocity:Destroy() flyBodyVelocity = nil end
    if flyBodyGyro then flyBodyGyro:Destroy() flyBodyGyro = nil end
end

RunService.Heartbeat:Connect(function()
    if not Config.FlyEnabled then
        if flyBodyVelocity then stopFly() end
        return
    end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    if not flyBodyVelocity then startFly() end

    local dir = Vector3.zero
    local camCF = Camera.CFrame
    if UserInputService:IsKeyDown(Enum.KeyCode.W) then dir += camCF.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.S) then dir -= camCF.LookVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.A) then dir -= camCF.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.D) then dir += camCF.RightVector end
    if UserInputService:IsKeyDown(Enum.KeyCode.Space) then dir += Vector3.new(0,1,0) end
    if UserInputService:IsKeyDown(Enum.KeyCode.LeftControl) then dir -= Vector3.new(0,1,0) end

    flyBodyVelocity.Velocity = dir.Magnitude > 0 and dir.Unit * Config.FlySpeed or Vector3.new(0,0,0)
    flyBodyGyro.CFrame = camCF
end)

--==============================================================
-- 9) الأيم بوت
--==============================================================
createToggle("الأيم بوت (AimBot)", 136, function(on)
    Config.AimBotEnabled = on
end)

RunService.RenderStepped:Connect(function()
    if not Config.AimBotEnabled then return end
    local nearest, nearestDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character then
            local head = plr.Character:FindFirstChild("Head")
            if head then
                local dist = (head.Position - Camera.CFrame.Position).Magnitude
                if dist < nearestDist and dist <= Config.AimBotRange then
                    nearest, nearestDist = head, dist
                end
            end
        end
    end
    if nearest then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, nearest.Position)
    end
end)

--==============================================================
-- 10) الاختفاء
--==============================================================
createToggle("الاختفاء (Invisible)", 168, function(on)
    Config.InvisibleEnabled = on
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.LocalTransparencyModifier = on and 1 or 0
            part.Transparency = on and 1 or 0
        end
    end
end)

--==============================================================
-- 11) ESP
--==============================================================
local espObjects = {}
createToggle("كشف اللاعبين (ESP)", 200, function(on)
    Config.ESPEnabled = on
    if not on then
        for _, obj in pairs(espObjects) do obj:Destroy() end
        espObjects = {}
    end
end)

local function createESP(plr)
    if plr == LocalPlayer then return end
    if espObjects[plr] then return end
    if not plr.Character or not plr.Character:FindFirstChild("Head") then return end

    local bill = Instance.new("BillboardGui")
    bill.Name = "HMDvs_ESP"
    bill.Size = UDim2.new(0, 200, 0, 60)
    bill.StudsOffset = Vector3.new(0, 3, 0)
    bill.AlwaysOnTop = true
    bill.Adornee = plr.Character.Head
    bill.Parent = plr.Character

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 20)
    nameLabel.BackgroundTransparency = 1
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 14
    nameLabel.TextStrokeTransparency = 0
    nameLabel.Text = plr.Name
    nameLabel.Parent = bill

    local healthLabel = Instance.new("TextLabel")
    healthLabel.Name = "HealthLabel"
    healthLabel.Size = UDim2.new(1, 0, 0, 20)
    healthLabel.Position = UDim2.new(0, 0, 0, 20)
    healthLabel.BackgroundTransparency = 1
    healthLabel.TextColor3 = Color3.fromRGB(0, 255, 100)
    healthLabel.TextSize = 12
    healthLabel.TextStrokeTransparency = 0
    healthLabel.Text = "💚 100"
    healthLabel.Parent = bill

    local line = Instance.new("Frame")
    line.Size = UDim2.new(0, 2, 0, 200)
    line.Position = UDim2.new(0.5, 0, 1, 0)
    line.AnchorPoint = Vector2.new(0.5, 0)
    line.BackgroundColor3 = Color3.fromRGB(255, 0, 0)
    line.BorderSizePixel = 0
    line.Parent = bill

    espObjects[plr] = bill
end

RunService.RenderStepped:Connect(function()
    if not Config.ESPEnabled then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
            if not espObjects[plr] then createESP(plr) end
            local bill = espObjects[plr]
            if bill and bill.Parent then
                bill.Adornee = plr.Character.Head
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                if hum then
                    local hl = bill:FindFirstChild("HealthLabel")
                    if hl then
                        hl.Text = "💚 " .. math.floor(hum.Health)
                    end
                end
            end
        end
    end
end)

--==============================================================
-- 12) اختراق الجدران
--==============================================================
createToggle("اختراق الجدران", 232, function(on)
    Config.WallHackEnabled = on
    for _, part in ipairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") and part.Parent ~= LocalPlayer.Character then
            if on then
                if not part:GetAttribute("HMDvs_Orig") then
                    part:SetAttribute("HMDvs_Orig", part.Transparency)
                end
                part.Transparency = 0.7
            else
                local orig = part:GetAttribute("HMDvs_Orig")
                if orig then part.Transparency = orig end
            end
        end
    end
end)

--==============================================================
-- 13) بولت تراك
--==============================================================
createToggle("بولت تراك", 264, function(on)
    Config.BulletTrackEnabled = on
end)

RunService.RenderStepped:Connect(function()
    if not Config.BulletTrackEnabled then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    local nearest, nearestDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (plr.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
            if dist < nearestDist then nearest, nearestDist = plr, dist end
        end
    end
    if nearest and nearestDist <= 300 then
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, nearest.Character.HumanoidRootPart.Position)
    end
end)

--==============================================================
-- 14) اللاعب ما يموت
--==============================================================
createToggle("لاعب ما يموت", 296, function(on)
    Config.NoDieEnabled = on
end)

RunService.Heartbeat:Connect(function()
    if not Config.NoDieEnabled then return end
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        local hum = char:FindFirstChildOfClass("Humanoid")
        hum.MaxHealth = math.huge
        hum.Health = math.huge
    end
end)

--==============================================================
-- 15) الساعة
--==============================================================
local clockBar = Instance.new("Frame")
clockBar.Size = UDim2.new(0, 300, 0, Config.ClockSize)
clockBar.Position = UDim2.new(1, -310, 0, 10)
clockBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
clockBar.BackgroundTransparency = 0.4
clockBar.BorderSizePixel = 0
clockBar.Active = true
clockBar.Parent = ScreenGui
Instance.new("UICorner", clockBar).CornerRadius = UDim.new(0, 6)

local clockLabel = Instance.new("TextLabel")
clockLabel.Size = UDim2.new(1, 0, 1, 0)
clockLabel.BackgroundTransparency = 1
clockLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
clockLabel.Font = Enum.Font.SourceSansBold
clockLabel.TextSize = Config.ClockSize - 10
clockLabel.Text = "00:00:00"
clockLabel.Parent = clockBar

task.spawn(function()
    while true do
        local t = os.date("*t")
        clockLabel.Text = string.format("%02d:%02d:%02d", t.hour, t.min, t.sec)
        task.wait(1)
    end
end)

local sizeUp = Instance.new("TextButton")
sizeUp.Size = UDim2.new(0, 25, 0, 20)
sizeUp.Position = UDim2.new(1, -55, 1, 2)
sizeUp.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
sizeUp.Text = "+"
sizeUp.TextColor3 = Color3.fromRGB(255, 255, 255)
sizeUp.Parent = clockBar
Instance.new("UICorner", sizeUp).CornerRadius = UDim.new(0, 4)
sizeUp.MouseButton1Click:Connect(function()
    Config.ClockSize = math.min(Config.ClockSize + 5, 80)
    clockBar.Size = UDim2.new(0, 300, 0, Config.ClockSize)
    clockLabel.TextSize = Config.ClockSize - 10
end)

local sizeDown = Instance.new("TextButton")
sizeDown.Size = UDim2.new(0, 25, 0, 20)
sizeDown.Position = UDim2.new(1, -25, 1, 2)
sizeDown.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
sizeDown.Text = "-"
sizeDown.TextColor3 = Color3.fromRGB(255, 255, 255)
sizeDown.Parent = clockBar
Instance.new("UICorner", sizeDown).CornerRadius = UDim.new(0, 4)
sizeDown.MouseButton1Click:Connect(function()
    Config.ClockSize = math.max(Config.ClockSize - 5, 15)
    clockBar.Size = UDim2.new(0, 300, 0, Config.ClockSize)
    clockLabel.TextSize = Config.ClockSize - 10
end)

--==============================================================
-- 16) زر إعادة تعيين
--==============================================================
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(1, -20, 0, 30)
resetBtn.Position = UDim2.new(0, 10, 1, -35)
resetBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 150)
resetBtn.Text = "إعادة تعيين"
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBtn.Font = Enum.Font.SourceSansBold
resetBtn.BorderSizePixel = 0
resetBtn.Parent = MainFrame
Instance.new("UICorner", resetBtn).CornerRadius = UDim.new(0, 5)
resetBtn.MouseButton1Click:Connect(function()
    Config.SpeedEnabled = false
    setSpeed(16)
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char.Humanoid.JumpPower = 50
    end
    stopFly()
    Config.FlyEnabled = false
end)

--==============================================================
-- 17) إعادة التفعيل عند Respawn
--==============================================================
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(1)
    if Config.SpeedEnabled then setSpeed(Config.SpeedValue) end
    if Config.JumpEnabled then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = Config.JumpPower; hum.UseJumpPower = true end
    end
end)

print("✅ HMDvs Loaded Succe