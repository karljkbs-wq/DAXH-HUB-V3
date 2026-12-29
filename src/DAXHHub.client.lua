--==============================================================
-- HMDvs | Script شامل لـ Roblox
-- يشتغل على جميع المابات (Works everywhere)
-- الخصائص: سرعة - طيران - أيم بوت - اختفاء - كشف - خط - دم
--          اسم اللاعب - اختراق جدران - قفز عالي - بولت تراك
--          ساعة قابلة للتحكم - لاعب ما يموت
--==============================================================

-- تأكد من وجود اللاعب
local Players = game:GetService("Players")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = workspace.CurrentCamera

-- انتظر تحميل الشخصية
while not LocalPlayer.Character do task.wait(0.1) end

--==============================================================
-- 1) الإعدادات الافتراضية
--==============================================================
local Config = {
    SpeedEnabled = true,
    SpeedValue = 50,          -- سرعة المشي
    JumpEnabled = true,
    JumpPower = 150,          -- قوة القفز (للقفز العالي)
    FlyEnabled = false,
    FlySpeed = 100,
    AimBotEnabled = false,
    AimBotRange = 500,
    InvisibleEnabled = false,
    ESPEnabled = false,       -- كشف اللاعبين
    WallHackEnabled = false,  -- اختراق جدران (رؤية عبر الجدران)
    NoDieEnabled = true,      -- اللاعب ما يموت
    BulletTrackEnabled = false, -- بولت تراك (تتبع للهدف)
    ClockVisible = true,
    ClockSize = 30,           -- حجم/طول شريط الساعة (يُزاد أو يُنقص)
}

--==============================================================
-- 2) إنشاء الواجهة (ScreenGui)
--==============================================================
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "HMDvs_UI"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 260, 0, 420)
MainFrame.Position = UDim2.new(0, 20, 0, 80)
MainFrame.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
MainFrame.BackgroundTransparency = 0.15
MainFrame.BorderSizePixel = 0
MainFrame.Parent = ScreenGui

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(40, 40, 60)
Title.BorderSizePixel = 0
Title.Text = "HMDvs - القائمة الرئيسية"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.SourceSansBold
Title.TextSize = 16
Title.Parent = MainFrame

-- زر إخفاء القائمة
local ToggleBtn = Instance.new("TextButton")
ToggleBtn.Size = UDim2.new(0, 30, 0, 30)
ToggleBtn.Position = UDim2.new(1, -30, 0, 0)
ToggleBtn.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ToggleBtn.Text = "X"
ToggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
ToggleBtn.Parent = MainFrame
ToggleBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = not MainFrame.Visible
end)

-- زر فتح القائمة
local OpenBtn = Instance.new("TextButton")
OpenBtn.Size = UDim2.new(0, 60, 0, 30)
OpenBtn.Position = UDim2.new(0, 20, 0, 40)
OpenBtn.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
OpenBtn.Text = "HMDvs"
OpenBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
OpenBtn.Visible = false
OpenBtn.Parent = ScreenGui
OpenBtn.MouseButton1Click:Connect(function()
    MainFrame.Visible = true
    OpenBtn.Visible = false
end)

--==============================================================
-- 3) إنشاء أزرار التبديل (Toggle Buttons)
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

    local on = false
    btn.MouseButton1Click:Connect(function()
        on = not on
        btn.BackgroundColor3 = on and Color3.fromRGB(50, 150, 50) or Color3.fromRGB(60, 60, 90)
        callback(on)
    end)
    return btn
end

--==============================================================
-- 4) تطبيق السرعة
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
-- 5) القفز العالي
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
-- 6) الطيران (Fly)
--==============================================================
createToggle("الطيران (Fly)", 104, function(on)
    Config.FlyEnabled = on
end)

-- ====== منطق الطيران ======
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

    hrp.Anchored = false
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

    if dir.Magnitude > 0 then
        flyBodyVelocity.Velocity = dir.Unit * Config.FlySpeed
    else
        flyBodyVelocity.Velocity = Vector3.new(0,0,0)
    end
    flyBodyGyro.CFrame = camCF
end)

--==============================================================
-- 7) الأيم بوت (AimBot)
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
-- 8) الاختفاء (Invisible)
--==============================================================
createToggle("الاختفاء (Invisible)", 168, function(on)
    Config.InvisibleEnabled = on
    local char = LocalPlayer.Character
    if not char then return end
    for _, part in ipairs(char:GetDescendants()) do
        if part:IsA("BasePart") then
            part.LocalTransparencyModifier = on and 1 or 0
            if on then
                part.Transparency = 1
            else
                part.Transparency = 0
            end
        end
    end
end)

--==============================================================
-- 9) كشف اللاعبين + الدم + الاسم + الخط (ESP)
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
    local bill = Instance.new("BillboardGui")
    bill.Name = "HMDvs_ESP"
    bill.Size = UDim2.new(0, 200, 0, 60)
    bill.StudsOffset = Vector3.new(0, 3, 0)
    bill.AlwaysOnTop = true
    bill.Adornee = plr.Character:FindFirstChild("Head")

    local nameLabel = Instance.new("TextLabel")
    nameLabel.Size = UDim2.new(1, 0, 0, 20)
    nameLabel.BackgroundTransparency = 1
    nameLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
    nameLabel.TextSize = 14
    nameLabel.TextStrokeTransparency = 0
    nameLabel.Text = plr.Name
    nameLabel.Parent = bill

    local healthLabel = Instance.new("TextLabel")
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

    bill.Parent = plr.Character
    espObjects[plr] = bill
end

RunService.RenderStepped:Connect(function()
    if not Config.ESPEnabled then return end
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("Head") then
            if not espObjects[plr] then createESP(plr) end
            local bill = espObjects[plr]
            if bill then
                bill.Adornee = plr.Character.Head
                local hum = plr.Character:FindFirstChildOfClass("Humanoid")
                if hum then
                    local healthLabel = bill:FindFirstChild("TextLabel") and bill:FindFirstChild("TextLabel"):FindFirstChild("TextLabel")
                end
            end
        end
    end
end)

--==============================================================
-- 10) اختراق الجدران (WallHack)
--==============================================================
createToggle("اختراق الجدران", 232, function(on)
    Config.WallHackEnabled = on
    workspace:WaitForChild("Camera").Parent = Camera
    -- تفعيل الرؤية عبر الجدران بتعديل المواد للشفافية
    for _, part in ipairs(workspace:GetDescendants()) do
        if part:IsA("BasePart") and part.Parent ~= LocalPlayer.Character then
            if on then
                -- حفظ الشفافية الأصلية ثم جعلها خفيفة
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
-- 11) بولت تراك (Bullet Track)
--==============================================================
createToggle("بولت تراك", 264, function(on)
    Config.BulletTrackEnabled = on
end)

-- تتبع الرصاصات: تعديل اتجاه الرصاصات إذا كان اللاعب يطلق
RunService.RenderStepped:Connect(function()
    if not Config.BulletTrackEnabled then return end
    local char = LocalPlayer.Character
    if not char then return end
    local hrp = char:FindFirstChild("HumanoidRootPart")
    if not hrp then return end
    -- إيجاد أقرب لاعب
    local nearest, nearestDist = nil, math.huge
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= LocalPlayer and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local dist = (plr.Character.HumanoidRootPart.Position - hrp.Position).Magnitude
            if dist < nearestDist then nearest, nearestDist = plr, dist end
        end
    end
    if nearest and nearestDist <= 300 then
        -- توجيه الكاميرا نحو الهدف (مساعدة في التصويب)
        Camera.CFrame = CFrame.new(Camera.CFrame.Position, nearest.Character.HumanoidRootPart.Position)
    end
end)

--==============================================================
-- 12) اللاعب ما يموت (No Die)
--==============================================================
createToggle("لاعب ما يموت", 296, function(on)
    Config.NoDieEnabled = on
    local char = LocalPlayer.Character
    if char and char:FindFirstChildOfClass("Humanoid") then
        char.Humanoid.MaxHealth = on and math.huge or 100
        char.Humanoid.Health = on and math.huge or 100
    end
end)

-- تفعيل تلقائي لـ NoDie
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
-- 13) الساعة القابلة للتحكم بحجمها (شريط الساعة)
--==============================================================
local clockBar = Instance.new("Frame")
clockBar.Size = UDim2.new(0, 300, 0, Config.ClockSize)
clockBar.Position = UDim2.new(1, -310, 0, 10)
clockBar.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
clockBar.BackgroundTransparency = 0.4
clockBar.BorderSizePixel = 0
clockBar.Parent = ScreenGui

local clockLabel = Instance.new("TextLabel")
clockLabel.Size = UDim2.new(1, 0, 1, 0)
clockLabel.BackgroundTransparency = 1
clockLabel.TextColor3 = Color3.fromRGB(0, 255, 255)
clockLabel.Font = Enum.Font.SourceSansBold
clockLabel.TextSize = Config.ClockSize - 10
clockLabel.Text = "00:00:00"
clockLabel.Parent = clockBar

-- تحديث الوقت كل ثانية
task.spawn(function()
    while true do
        local t = os.date("*t")
        clockLabel.Text = string.format("%02d:%02d:%02d", t.hour, t.min, t.sec)
        task.wait(1)
    end
end)

-- أزرار زيادة / إنقاص حجم الساعة
local sizeUp = Instance.new("TextButton")
sizeUp.Size = UDim2.new(0, 25, 0, 20)
sizeUp.Position = UDim2.new(1, -55, 1, 2)
sizeUp.BackgroundColor3 = Color3.fromRGB(50, 150, 50)
sizeUp.Text = "+"
sizeUp.TextColor3 = Color3.fromRGB(255, 255, 255)
sizeUp.Parent = clockBar
sizeUp.MouseButton1Click:Connect(function()
    Config.ClockSize = math.min(Config.ClockSize + 5, 80)
    clockBar.Size = UDim2.new(0, 300 + (Config.ClockSize - 30) * 5, 0, Config.ClockSize)
    clockLabel.Size = UDim2.new(1, 0, 1, 0)
    clockLabel.TextSize = Config.ClockSize - 10
end)

local sizeDown = Instance.new("TextButton")
sizeDown.Size = UDim2.new(0, 25, 0, 20)
sizeDown.Position = UDim2.new(1, -25, 1, 2)
sizeDown.BackgroundColor3 = Color3.fromRGB(150, 50, 50)
sizeDown.Text = "-"
sizeDown.TextColor3 = Color3.fromRGB(255, 255, 255)
sizeDown.Parent = clockBar
sizeDown.MouseButton1Click:Connect(function()
    Config.ClockSize = math.max(Config.ClockSize - 5, 15)
    clockBar.Size = UDim2.new(0, 300 + (Config.ClockSize - 30) * 5, 0, Config.ClockSize)
    clockBar.Size = UDim2.new(0, 300, 0, Config.ClockSize)
    clockLabel.TextSize = Config.ClockSize - 10
end)

--==============================================================
-- 14) زر إعادة تعيين كل شيء
--==============================================================
local resetBtn = Instance.new("TextButton")
resetBtn.Size = UDim2.new(1, -20, 0, 30)
resetBtn.Position = UDim2.new(0, 10, 1, -35)
resetBtn.BackgroundColor3 = Color3.fromRGB(100, 100, 150)
resetBtn.Text = "إعادة تعيين"
resetBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
resetBtn.Parent = MainFrame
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
-- 15) إعادة التفعيل عند إعادة التوليد (Respawn)
--==============================================================
LocalPlayer.CharacterAdded:Connect(function(char)
    task.wait(1)
    if Config.SpeedEnabled then setSpeed(Config.SpeedValue) end
    if Config.JumpEnabled then
        local hum = char:FindFirstChildOfClass("Humanoid")
        if hum then hum.JumpPower = Config.JumpPower; hum.UseJumpPower = true end
    end
end)

print("✅ HMDvs Loaded Successfully!")