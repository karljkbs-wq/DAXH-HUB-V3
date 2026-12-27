--[[
    DAXH HUB V3 - URBAN RELOAD (ULTIMATE EDITION)
    Watermark: VS M7MD
    Features: Strongest Aimbot + Neon ESP + Custom UI
]]

-- // نظام العلامة المائية (WATERMARK VS M7MD) //
local Watermark = Instance.new("ScreenGui")
Watermark.Name = "VSM7MD_Watermark"
Watermark.Parent = game.CoreGui
Watermark.ZIndex = 10

local WMFrame = Instance.new("Frame")
WMFrame.Name = "MainFrame"
WMFrame.Parent = Watermark
WMFrame.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
WMFrame.BackgroundTransparency = 0.4
WMFrame.Position = UDim2.new(0.02, 0, 0.85, 0) -- أسفل يسار الشاشة
WMFrame.Size = UDim2.new(0, 180, 0, 40)
WMFrame.BorderSizePixel = 0

local UICorner = Instance.new("UICorner")
UICorner.CornerRadius = UDim.new(0, 10)
UICorner.Parent = WMFrame

local UIStroke = Instance.new("UIStroke")
UIStroke.Color = Color3.fromRGB(57, 255, 20) -- توهج أخضر نيون
UIStroke.Thickness = 2
UIStroke.Parent = WMFrame

local WMText = Instance.new("TextLabel")
WMText.Parent = WMFrame
WMText.Text = "VS M7MD"
WMText.TextColor3 = Color3.fromRGB(57, 255, 20) -- لون أخضر نيون
WMText.TextSize = 20
WMText.Font = Enum.Font.GothamBold
WMText.Size = UDim2.new(1, 0, 1, 0)
WMText.BackgroundTransparency = 1
WMText.ZIndex = 2

-- أنيميشن نبض العلامة المائية (Glow Animation)
spawn(function()
    while wait(0.5) do
        WMText.TextTransparency = 0
        wait(0.5)
        WMText.TextTransparency = 0.3
    end
end)

-- // نظام القائمة والسكربت الرئيسي //
local Library = loadstring(game:HttpGet("https://raw.githubusercontent.com/xHeptc/Kavo-UI-Library/main/source.lua"))()
local Window = Library.CreateLib(" 🟢 neon green ", "Daxh hub | VS M7MD")

-- المتغيرات
local AimbotEnabled = false
local EspEnabled = false
local AimPart = "Head" 
local Smoothness = 0.1 

-- التبويب الرئيسي
local Main = Window:NewTab("Combate & Visão")
local MainSection = Main:NewSection("Daxh God-Mode | By VS M7MD")

-- زر تفعيل كل شيء
MainSection:AddButton({
    Text = "⚡ ATIVAR TUDO (GOD MODE) ⚡", 
    Callback = function()
        AimbotEnabled = true
        EspEnabled = true
    end
})

-- زر تعطيل كل شيء
MainSection:AddButton({
    Text = "❄️ DESATIVAR TUDO ❄️", 
    Callback = function()
        AimbotEnabled = false
        EspEnabled = false
    end
})

-- تفعيل الإيمبوت
MainSection:AddToggle("🎯 Aimbot Ultra Forte", function(state)
    AimbotEnabled = state
end)

-- تفعيل الكشف (ESP)
MainSection:AddToggle("👁️ Kشف (ESP Neon)", function(state)
    EspEnabled = state
end)

-- منطق الإيمبوت (Aimbot Logic)
local function GetClosestPlayer()
    local closestPlayer = nil
    local shortestDistance = math.huge
    for _, player in pairs(game.Players:GetPlayers()) do
        if player ~= game.Players.LocalPlayer and player.Character and player.Character:FindFirstChild(AimPart) then
            local distance = (game.Players.LocalPlayer.Character.HumanoidRootPart.Position - player.Character[AimPart].Position).magnitude
            if distance < shortestDistance then
                closestPlayer = player
                shortestDistance = distance
            end
        end
    end
    return closestPlayer
end

game:GetService("RunService").RenderStepped:Connect(function()
    if AimbotEnabled then
        local target = GetClosestPlayer()
        if target then
            local targetPos = target.Character[AimPart].Position
            game.Workspace.CurrentCamera.CFrame = game.Workspace.CurrentCamera.CFrame:Lerp(CFrame.new(game.Workspace.CurrentCamera.CFrame.Position, targetPos), Smoothness)
        end
    end
end)

-- منطق الكشف (ESP Logic)
spawn(function()
    while wait(1) do
        if EspEnabled then
            for _, player in pairs(game.Players:GetPlayers()) do
                if player ~= game.Players.LocalPlayer and player.Character then
                    if not player.Character:FindFirstChild("DaxhHighlight") then
                        local highlight = Instance.new("Highlight")
                        highlight.Name = "DaxhHighlight"
                        highlight.FillColor = Color3.fromRGB(57, 255, 20) 
                        highlight.OutlineColor = Color3.fromRGB(255, 255, 255)
                        highlight.FillTransparency = 0.5
                        highlight.Parent = player.Character
                    end
                end
            end
        else
            for _, player in pairs(game.Players:GetPlayers()) do
                if player.Character and player.Character:FindFirstChild("DaxhHighlight") then
                    player.Character.DaxhHighlight:Destroy()
                end
            end
        end
    end
end)

Library:Notification("Daxh Hub", "Script carregado! Créditos: VS M7MD", 5)