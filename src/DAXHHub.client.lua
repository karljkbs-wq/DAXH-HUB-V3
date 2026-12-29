-- ============================================================
--        HMDvs V2 – DARK GREEN MAX
--        By HMDvs  |  Premium Dark Hacker UI
-- ============================================================
local Players      = game:GetService("Players")
local RunService   = game:GetService("RunService")
local UserInput    = game:GetService("UserInputService")
local TweenService = game:GetService("TweenService")
local HttpService  = game:GetService("HttpService")
local LP = Players.LocalPlayer

-- ================== الثيم ==================
local C = {
    bgDark     = Color3.fromRGB(6, 8, 10),
    bgPanel    = Color3.fromRGB(12, 16, 18),
    bgCard     = Color3.fromRGB(18, 24, 26),
    stroke     = Color3.fromRGB(0, 255, 120),
    glow       = Color3.fromRGB(0, 255, 100),
    text       = Color3.fromRGB(220, 255, 235),
    sub        = Color3.fromRGB(120, 180, 140),
    dim        = Color3.fromRGB(60, 90, 70),
    red        = Color3.fromRGB(230, 60, 60),
    green      = Color3.fromRGB(0, 200, 90),
}

-- ================== الحالة ==================
local S = {
    -- Aimbot Pro
    AimBot=false, AimLock=false, AutoAim=false, HeadLock=false, BodyAim=false,
    AimFOV=120, AimSmooth=0.35, AimPrediction=true,
    TargetPriority="Distance", TargetSelection="Closest",
    BulletTracking=true, BulletPrediction=true, BulletTrackingMax=500,
    IgnoreTeammates=true, AimCustomization=false,
    -- ESP
    ESP_PlayerName=true, ESP_Health=true, ESP_Distance=true, ESP_Skeleton=false,
    ESP_Box=true, ESP_Weapon=false, ESP_VisCheck=false,
    ESP_Color=Color3.fromRGB(0,255,120), ESP_DistanceMax=500,
    -- Visual
    Crosshair=true, CustomCrosshair=false, RGB=false, TargetLines=false,
    CrosshairColor=Color3.fromRGB(0,255,120),
    -- Movement
    Speed=false, SpeedValue=45,
    Jump=false, JumpValue=80,
    Fly=false, FlySpeed=70,
    -- Player / Settings
    Language="English",
    Enabled=true,
}

-- ================== بناء الواجهة ==================
local gui = Instance.new("ScreenGui")
gui.Name = "HMDvsV2"
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling
gui.IgnoreGuiInset = true
pcall(function() gui.Parent = game:GetService("CoreGui") end)
if not gui.Parent then gui.Parent = LP:WaitForChild("PlayerGui") end

-- النافذة الرئيسية
local W = 720; local H = 460
local main = Instance.new("Frame")
main.Size = UDim2.new(0, W, 0, H)
main.Position = UDim2.new(0.5, -W/2, 0.5, -H/2)
main.BackgroundColor3 = C.bgDark
main.BackgroundTransparency = 0.05
main.BorderSizePixel = 0
main.Active = true
main.Draggable = true
main.ClipsDescendants = true
main.Parent = gui
Instance.new("UICorner", main).CornerRadius = UDim.new(0, 14)

local mainStroke = Instance.new("UIStroke")
mainStroke.Color = C.stroke
mainStroke.Thickness = 1.6
mainStroke.Transparency = 0.15
mainStroke.ApplyStrokeMode = Enum.ApplyStrokeMode.Border
mainStroke.Parent = main

-- Glow داخلي
local grad = Instance.new("UIGradient")
grad.Color = ColorSequence.new{
    ColorSequenceKeypoint.new(0, Color3.fromRGB(0,30,20)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(2,6,6)),
}
grad.Rotation = 135
grad.Parent = main

-- ============ شريط العنوان ============
local top = Instance.new("Frame")
top.Size = UDim2.new(1, 0, 0, 46)
top.BackgroundColor3 = C.bgPanel
top.BorderSizePixel = 0
top.Active = true
top.Draggable = true
top.Parent = main

local crown = Instance.new("TextLabel")
crown.Size = UDim2.new(0, 34, 0, 34)
crown.Position = UDim2.new(0, 12, 0, 6)
crown.BackgroundTransparency = 1
crown.Text = "♛"
crown.Font = Enum.Font.GothamBlack
crown.TextSize = 24
crown.TextColor3 = C.glow
crown.Parent = top

local brand = Instance.new("TextLabel")
brand.Size = UDim2.new(0, 260, 1, 0)
brand.Position = UDim2.new(0, 48, 0, 0)
brand.BackgroundTransparency = 1
brand.Text = "HMDvs  V2  •  DARK GREEN MAX"
brand.Font = Enum.Font.GothamBold
brand.TextSize = 14
brand.TextColor3 = C.glow
brand.TextXAlignment = Enum.TextXAlignment.Left
brand.Parent = top

local devTag = Instance.new("TextLabel")
devTag.Size = UDim2.new(0, 120, 1, 0)
devTag.Position = UDim2.new(0.55, 0, 0, 0)
devTag.BackgroundTransparency = 1
devTag.Text = "By HMDvs"
devTag.Font = Enum.Font.Gotham
devTag.TextSize = 11
devTag.TextColor3 = C.sub
devTag.TextXAlignment = Enum.TextXAlignment.Left
devTag.Parent = top

-- أزرار الشريط
local function topBtn(text, color, posX, size)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(0, size or 30, 0, 30)
    b.Position = UDim2.new(1, posX, 0, 8)
    b.BackgroundColor3 = C.bgCard
    b.Text = text
    b.Font = Enum.Font.GothamBold
    b.TextSize = 14
    b.TextColor3 = color or C.text
    b.BorderSizePixel = 0
    b.Parent = top
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    return b
end

local minBtn  = topBtn("—", C.text, -108, 30)
local fullBtn = topBtn("▢", C.text, -74, 30)
local closeBtn = topBtn("✕", Color3.new(1,1,1), -40, 30)
closeBtn.BackgroundColor3 = C.red

-- ============ القائمة الجانبية ============
local side = Instance.new("Frame")
side.Size = UDim2.new(0, 160, 1, -46)
side.Position = UDim2.new(0, 0, 0, 46)
side.BackgroundColor3 = C.bgPanel
side.BorderSizePixel = 0
side.Parent = main

local sidePad = Instance.new("UIPadding", side)
sidePad.PaddingTop = UDim.new(0, 10)
sidePad.PaddingLeft = UDim.new(0, 8)
sidePad.PaddingRight = UDim.new(0, 8)

local sideList = Instance.new("UIListLayout", side)
sideList.Padding = UDim.new(0, 6)
sideList.SortOrder = Enum.SortOrder.LayoutOrder

-- منطقة المحتوى
local content = Instance.new("Frame")
content.Size = UDim2.new(1, -160, 1, -46)
content.Position = UDim2.new(0, 160, 0, 46)
content.BackgroundTransparency = 1
content.Parent = main

local contentPad = Instance.new("UIPadding", content)
contentPad.PaddingTop = UDim.new(0, 12)
contentPad.PaddingBottom = UDim.new(0, 12)
contentPad.PaddingLeft = UDim.new(0, 16)
contentPad.PaddingRight = UDim.new(0, 16)

-- عنوان الصفحة
local pageTitle = Instance.new("TextLabel")
pageTitle.Size = UDim2.new(1, 0, 0, 30)
pageTitle.BackgroundTransparency = 1
pageTitle.Text = "▸ الرئيسية"
pageTitle.Font = Enum.Font.GothamBold
pageTitle.TextSize = 18
pageTitle.TextColor3 = C.glow
pageTitle.TextXAlignment = Enum.TextXAlignment.Left
pageTitle.Parent = content

local pageSub = Instance.new("TextLabel")
pageSub.Size = UDim2.new(1, 0, 0, 18)
pageSub.Position = UDim2.new(0, 0, 0, 32)
pageSub.BackgroundTransparency = 1
pageSub.Text = "HMDvs V2 • Advanced Toolkit"
pageSub.Font = Enum.Font.Gotham
pageSub.TextSize = 11
pageSub.TextColor3 = C.sub
pageSub.TextXAlignment = Enum.TextXAlignment.Left
pageSub.Parent = content

-- حاوية التمرير للميزات
local scroll = Instance.new("ScrollingFrame")
scroll.Size = UDim2.new(1, 0, 1, -58)
scroll.Position = UDim2.new(0, 0, 0, 58)
scroll.BackgroundTransparency = 1
scroll.BorderSizePixel = 0
scroll.CanvasSize = UDim2.new(0, 0, 0, 0)
scroll.AutomaticCanvasSize = Enum.AutomaticSize.Y
scroll.ScrollingEnabled = true
scroll.ScrollBarThickness = 4
scroll.ScrollBarImageColor3 = C.glow
scroll.Parent = content

local scrollList = Instance.new("UIListLayout", scroll)
scrollList.Padding = UDim.new(0, 8)
scrollList.SortOrder = Enum.SortOrder.LayoutOrder

-- ================== أدوات البناء ==================
local function makeCard(parent, height)
    local f = Instance.new("Frame")
    f.Size = UDim2.new(1, -8, 0, height or 38)
    f.BackgroundColor3 = C.bgCard
    f.BorderSizePixel = 0
    f.LayoutOrder = #parent:GetChildren()
    f.Parent = parent
    Instance.new("UICorner", f).CornerRadius = UDim.new(0, 8)
    local st = Instance.new("UIStroke")
    st.Color = C.dim
    st.Thickness = 1
    st.Transparency = 0.4
    st.Parent = f
    return f
end

-- Toggle
local function addToggle(parent, label, key, onChange)
    local card = makeCard(parent, 38)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -60, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextColor3 = C.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = card

    local sw = Instance.new("Frame")
    sw.Size = UDim2.new(0, 42, 0, 20)
    sw.Position = UDim2.new(1, -54, 0.5, -10)
    sw.BackgroundColor3 = Color3.fromRGB(40, 55, 45)
    sw.BorderSizePixel = 0
    sw.Active = true
    sw.Parent = card
    Instance.new("UICorner", sw).CornerRadius = UDim.new(1, 0)

    local knob = Instance.new("Frame")
    knob.Size = UDim2.new(0, 16, 0, 16)
    knob.Position = UDim2.new(0, 2, 0.5, -8)
    knob.BackgroundColor3 = C.text
    knob.BorderSizePixel = 0
    knob.Parent = sw
    Instance.new("UICorner", knob).CornerRadius = UDim.new(1, 0)

    local function refresh()
        local on = S[key]
        TweenService:Create(sw, TweenInfo.new(0.15),
            {BackgroundColor3 = on and C.green or Color3.fromRGB(40,55,45)}):Play()
        TweenService:Create(knob, TweenInfo.new(0.15),
            {Position = on and UDim2.new(1, -18, 0.5, -8) or UDim2.new(0, 2, 0.5, -8)}):Play()
    end
    refresh()

    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = card
    btn.MouseButton1Click:Connect(function()
        S[key] = not S[key]
        refresh()
        if onChange then onChange(S[key]) end
    end)
end

-- Slider
local function addSlider(parent, label, key, min, max, step)
    local card = makeCard(parent, 52)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -12, 0, 18)
    lbl.Position = UDim2.new(0, 12, 0, 6)
    lbl.BackgroundTransparency = 1
    lbl.Text = label .. "  :  " .. tostring(S[key])
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 12
    lbl.TextColor3 = C.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = card

    local bar = Instance.new("Frame")
    bar.Size = UDim2.new(1, -24, 0, 10)
    bar.Position = UDim2.new(0, 12, 0, 30)
    bar.BackgroundColor3 = Color3.fromRGB(28, 38, 32)
    bar.BorderSizePixel = 0
    bar.Active = true
    bar.Parent = card
    Instance.new("UICorner", bar).CornerRadius = UDim.new(1, 0)

    local fill = Instance.new("Frame")
    fill.Size = UDim2.new(0, 0, 1, 0)
    fill.BackgroundColor3 = C.glow
    fill.BorderSizePixel = 0
    fill.Parent = bar
    Instance.new("UICorner", fill).CornerRadius = UDim.new(1, 0)

    local function set(v)
        v = math.clamp(v, min, max)
        v = math.floor(v/step + 0.5) * step
        S[key] = v
        local r = (v - min)/(max - min)
        fill.Size = UDim2.new(r, 0, 1, 0)
        lbl.Text = label .. "  :  " .. tostring(v)
    end
    set(S[key])

    local dragging = false
    local function upd(inp)
        local rel = (inp.Position.X - bar.AbsolutePosition.X) / bar.AbsoluteSize.X
        set(min + (max - min) * rel)
    end
    bar.InputBegan:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging=true; upd(i) end
    end)
    bar.InputEnded:Connect(function(i)
        if i.UserInputType == Enum.UserInputType.MouseButton1 then dragging=false end
    end)
    UserInput.InputChanged:Connect(function(i)
        if dragging and i.UserInputType == Enum.UserInputType.MouseMovement then upd(i) end
    end)
end

-- Dropdown
local function addDropdown(parent, label, key, options, onChange)
    local card = makeCard(parent, 38)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -140, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextColor3 = C.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = card

    local pick = Instance.new("TextButton")
    pick.Size = UDim2.new(0, 130, 0, 26)
    pick.Position = UDim2.new(1, -142, 0.5, -13)
    pick.BackgroundColor3 = Color3.fromRGB(24, 34, 28)
    pick.Text = S[key]
    pick.Font = Enum.Font.GothamBold
    pick.TextSize = 12
    pick.TextColor3 = C.glow
    pick.BorderSizePixel = 0
    pick.Parent = card
    Instance.new("UICorner", pick).CornerRadius = UDim.new(0, 6)

    pick.MouseButton1Click:Connect(function()
        local idx = table.find(options, S[key]) or 0
        idx = idx % #options + 1
        S[key] = options[idx]
        pick.Text = S[key]
        if onChange then onChange(S[key]) end
    end)
end

-- Color picker بسيط (دورات)
local function addColorPicker(parent, label, key)
    local card = makeCard(parent, 38)
    local lbl = Instance.new("TextLabel")
    lbl.Size = UDim2.new(1, -120, 1, 0)
    lbl.Position = UDim2.new(0, 12, 0, 0)
    lbl.BackgroundTransparency = 1
    lbl.Text = label
    lbl.Font = Enum.Font.Gotham
    lbl.TextSize = 13
    lbl.TextColor3 = C.text
    lbl.TextXAlignment = Enum.TextXAlignment.Left
    lbl.Parent = card

    local swatch = Instance.new("Frame")
    swatch.Size = UDim2.new(0, 80, 0, 20)
    swatch.Position = UDim2.new(1, -92, 0.5, -10)
    swatch.BackgroundColor3 = S[key]
    swatch.BorderSizePixel = 0
    swatch.Active = true
    swatch.Parent = card
    Instance.new("UICorner", swatch).CornerRadius = UDim.new(0, 4)

    local palette = {
        Color3.fromRGB(0,255,120), Color3.fromRGB(0,200,255),
        Color3.fromRGB(255,80,80), Color3.fromRGB(255,220,60),
        Color3.fromRGB(180,120,255), Color3.fromRGB(255,255,255),
    }
    local i = 1
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(1, 0, 1, 0)
    btn.BackgroundTransparency = 1
    btn.Text = ""
    btn.Parent = card
    btn.MouseButton1Click:Connect(function()
        i = i % #palette + 1
        S[key] = palette[i]
        swatch.BackgroundColor3 = S[key]
    end)
end

local function addButton(parent, label, color, onClick)
    local card = makeCard(parent, 38)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 1, 0)
    b.BackgroundTransparency = 1
    b.Text = label
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = color or C.glow
    b.Parent = card
    b.MouseButton1Click:Connect(onClick)
end

local function addInfo(parent, text)
    local card = makeCard(parent, 32)
    local l = Instance.new("TextLabel")
    l.Size = UDim2.new(1, -20, 1, 0)
    l.Position = UDim2.new(0, 12, 0, 0)
    l.BackgroundTransparency = 1
    l.Text = text
    l.Font = Enum.Font.Code
    l.TextSize = 12
    l.TextColor3 = C.sub
    l.TextXAlignment = Enum.TextXAlignment.Left
    l.Parent = card
    return l
end

-- ================== الصفحات ==================
local Pages = {}
local function registerPage(name, builder)
    Pages[name] = builder
end
local SideBtn = {}
local ActivePage = nil

local function openPage(name)
    ActivePage = name
    for k, b in pairs(SideBtn) do
        if k == name then
            TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(0, 90, 50)}):Play()
            b.TextColor3 = C.glow
        else
            TweenService:Create(b, TweenInfo.new(0.15), {BackgroundColor3 = C.bgCard}):Play()
            b.TextColor3 = C.sub
        end
    end
    for _, child in ipairs(scroll:GetChildren()) do
        if child:IsA("Frame") or child:IsA("TextLabel") or child:IsA("TextButton") then
            child:Destroy()
        end
    end
    scroll.CanvasPosition = Vector2.new(0, 0)
    pageTitle.Text = "▸ " .. name
    pageSub.Text = "HMDvs V2 • " .. name .. " Module"
    if Pages[name] then Pages[name](scroll) end
    task.defer(function()
        local layout = scroll:FindFirstChildOfClass("UIListLayout")
        if layout then
            scroll.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20)
        end
    end)
end

local function addSideButton(name)
    local b = Instance.new("TextButton")
    b.Size = UDim2.new(1, 0, 0, 34)
    b.BackgroundColor3 = C.bgCard
    b.Text = "   " .. name
    b.Font = Enum.Font.GothamBold
    b.TextSize = 13
    b.TextColor3 = C.sub
    b.TextXAlignment = Enum.TextXAlignment.Left
    b.BorderSizePixel = 0
    b.Parent = side
    Instance.new("UICorner", b).CornerRadius = UDim.new(0, 7)
    b.MouseButton1Click:Connect(function() openPage(name) end)
    SideBtn[name] = b
end

-- ================= 1) الرئيسية =================
registerPage("الرئيسية", function(p)
    addInfo(p, "Welcome to HMDvs V2 – DARK GREEN MAX")
    addInfo(p, "By HMDvs  •  Premium Hacker Toolkit")
    addInfo(p, "استخدم القائمة الجانبية للتنقل بين الأقسام.")
    addToggle(p, "Master Switch (تفعيل كل شيء)", "Enabled")
    addInfo(p, "")
    addInfo(p, "Status:  Aimbot=" .. tostring(S.AimBot) .. "  ESP=" .. tostring(S.ESP_Box) .. "  Fly=" .. tostring(S.Fly))
end)

-- ================= 2) ESP =================
registerPage("ESP", function(p)
    addToggle(p, "Player Name", "ESP_PlayerName")
    addToggle(p, "Health", "ESP_Health")
    addToggle(p, "Distance", "ESP_Distance")
    addToggle(p, "Skeleton", "ESP_Skeleton")
    addToggle(p, "Box ESP", "ESP_Box")
    addToggle(p, "Weapon", "ESP_Weapon")
    addToggle(p, "Visibility Check", "ESP_VisCheck")
    addColorPicker(p, "ESP Colors", "ESP_Color")
    addSlider(p, "ESP Distance (Max)", "ESP_DistanceMax", 50, 1500, 10)
end)

-- ================= 3) Aim Assist =================
registerPage("Aim Assist", function(p)
    addToggle(p, "Enable Aim Assist", "AutoAim")
    addToggle(p, "Ignore Teammates", "IgnoreTeammates")
    addSlider(p, "Aim Smooth", "AimSmooth", 0.05, 1, 0.01)
    addSlider(p, "Aim FOV", "AimFOV", 30, 600, 5)
    addDropdown(p, "Target Selection", "TargetSelection", {"Closest","Lowest HP","Highest HP","Nearest Head"}, nil)
end)

-- ================= 4) Aimbot Pro =================
registerPage("Aimbot Pro", function(p)
    addToggle(p, "AimBot", "AimBot")
    addToggle(p, "Aim Lock", "AimLock")
    addToggle(p, "Auto Aim", "AutoAim")
    addToggle(p, "Head Lock", "HeadLock")
    addToggle(p, "Body Aim", "BodyAim")
    addSlider(p, "Aim FOV", "AimFOV", 30, 600, 5)
    addSlider(p, "Aim Smooth", "AimSmooth", 0.05, 1, 0.01)
    addToggle(p, "Aim Prediction", "AimPrediction")
    addDropdown(p, "Target Priority", "TargetPriority", {"Distance","Health","Threat"}, nil)
    addDropdown(p, "Target Selection", "TargetSelection", {"Closest","Lowest HP","Highest HP","Nearest Head"}, nil)
    addToggle(p, "Bullet Tracking", "BulletTracking")
    addToggle(p, "Bullet Prediction", "BulletPrediction")
    addSlider(p, "Bullet Tracking Max", "BulletTrackingMax", 50, 1500, 10)
    addToggle(p, "Ignore Teammates", "IgnoreTeammates")
    addToggle(p, "Aim Customization", "AimCustomization")
end)

-- ================= 5) Movement =================
registerPage("Movement", function(p)
    addToggle(p, "Speed", "Speed")
    addSlider(p, "Speed Value", "SpeedValue", 16, 300, 1)
    addToggle(p, "Jump Boost", "Jump")
    addSlider(p, "Jump Power", "JumpValue", 50, 500, 5)
    addToggle(p, "Fly", "Fly")
    addSlider(p, "Fly Speed", "FlySpeed", 10, 400, 5)
    addInfo(p, "Fly: WASD + Space/Shift")
end)

-- ================= 6) Visual =================
registerPage("Visual", function(p)
    addToggle(p, "Crosshair", "Crosshair")
    addToggle(p, "Custom Crosshair", "CustomCrosshair")
    addToggle(p, "RGB Effects", "RGB")
    addToggle(p, "Target Lines", "TargetLines")
    addColorPicker(p, "Color Customization", "CrosshairColor")
end)

-- ================= 7) Player =================
registerPage("Player", function(p)
    addInfo(p, "Player: " .. LP.Name)
    addInfo(p, "UserID: " .. tostring(LP.UserId))
    addInfo(p, "Account: 13+")
    addInfo(p, "HMDvs V2 – DARK GREEN MAX")
end)

-- ================= 8) Performance =================
local perfLabel
registerPage("Performance", function(p)
    perfLabel = addInfo(p, "FPS: ...  |  Ping: ...  |  Uptime: ...")
    RunService.RenderStepped:Connect(function(dt)
        if perfLabel and perfLabel.Parent then
            local fps = math.floor(1 / math.max(dt, 1e-4))
            local ping = math.floor(LP:GetNetworkPing() * 1000)
            local t = math.floor(t