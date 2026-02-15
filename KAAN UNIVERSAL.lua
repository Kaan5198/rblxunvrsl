-- 🛡️ KAAN UNIVERSAL V1 [PRO] - ULTRA FAST GOD MODE EDITION
local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local Workspace = game:GetService("Workspace")
local TweenService = game:GetService("TweenService")
local player = Players.LocalPlayer
local camera = Workspace.CurrentCamera

-- CONFIG
local CORRECT_KEY = "purna" -- Şifre
local DISCORD_LINK = "https://discord.gg/QVTZvRMU"
local INVIS_POS = Vector3.new(-25.95, 84, 3537.55)

-- GUI ROOT
local screenGui = Instance.new("ScreenGui")
screenGui.Name = "Kaan_Universal_V1_Pro"
screenGui.ResetOnSpawn = false
screenGui.IgnoreGuiInset = true
screenGui.Parent = player:WaitForChild("PlayerGui")

-----------------------------------------------------------
-- [MODERN KEY SYSTEM PANEL]
-----------------------------------------------------------
local keyFrame = Instance.new("Frame")
keyFrame.Size = UDim2.new(0, 320, 0, 300)
keyFrame.Position = UDim2.new(0.5, -160, 0.4, 0)
keyFrame.BackgroundColor3 = Color3.fromRGB(10, 10, 15)
keyFrame.BorderSizePixel = 0
keyFrame.Active = true
keyFrame.Draggable = true
keyFrame.Parent = screenGui

local keyCorner = Instance.new("UICorner", keyFrame)
keyCorner.CornerRadius = UDim.new(0, 15)

local keyStroke = Instance.new("UIStroke", keyFrame)
keyStroke.Thickness = 2.5
keyStroke.Color = Color3.fromRGB(0, 255, 255)

local keyTitle = Instance.new("TextLabel")
keyTitle.Size = UDim2.new(1, 0, 0, 60)
keyTitle.BackgroundTransparency = 1
keyTitle.Text = "🔒  ANAHTAR GEREKLİ  🔒"
keyTitle.TextColor3 = Color3.fromRGB(0, 255, 255)
keyTitle.Font = Enum.Font.GothamBold
keyTitle.TextSize = 22
keyTitle.Parent = keyFrame

local keyInput = Instance.new("TextBox")
keyInput.Size = UDim2.new(0.85, 0, 0, 45)
keyInput.Position = UDim2.new(0.075, 0, 0.25, 0)
keyInput.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
keyInput.PlaceholderText = "ŞİFREYİ BURAYA YAZIN"
keyInput.Text = ""
keyInput.TextColor3 = Color3.new(1,1,1)
keyInput.Font = Enum.Font.GothamBold
keyInput.TextSize = 16
keyInput.Parent = keyFrame
Instance.new("UICorner", keyInput)

local enterBtn = Instance.new("TextButton")
enterBtn.Size = UDim2.new(0.85, 0, 0, 45)
enterBtn.Position = UDim2.new(0.075, 0, 0.45, 0)
enterBtn.BackgroundColor3 = Color3.fromRGB(0, 180, 180)
enterBtn.Text = "SİSTEME GİRİŞ YAP"
enterBtn.TextColor3 = Color3.new(1,1,1)
enterBtn.Font = Enum.Font.GothamBold
enterBtn.TextSize = 16
enterBtn.Parent = keyFrame
Instance.new("UICorner", enterBtn)

local discordBtn = Instance.new("TextButton")
discordBtn.Size = UDim2.new(0.85, 0, 0, 40)
discordBtn.Position = UDim2.new(0.075, 0, 0.65, 0)
discordBtn.BackgroundColor3 = Color3.fromRGB(60, 70, 180)
discordBtn.Text = "DİSCORD SUNUCUMUZ"
discordBtn.TextColor3 = Color3.new(1,1,1)
discordBtn.Font = Enum.Font.GothamBold
discordBtn.TextSize = 14
discordBtn.Parent = keyFrame
Instance.new("UICorner", discordBtn)

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0.85, 0, 0, 35)
closeBtn.Position = UDim2.new(0.075, 0, 0.82, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(120, 0, 0)
closeBtn.Text = "ARAYÜZÜ KAPAT"
closeBtn.TextColor3 = Color3.new(1,1,1)
closeBtn.Font = Enum.Font.GothamBold
closeBtn.TextSize = 13
closeBtn.Parent = keyFrame
Instance.new("UICorner", closeBtn)

-----------------------------------------------------------
-- [ANA HİLE MENÜSÜ]
-----------------------------------------------------------
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 350, 0, 480)
mainFrame.Position = UDim2.new(0.5, -175, 0.4, 0)
mainFrame.BackgroundColor3 = Color3.fromRGB(15, 15, 22)
mainFrame.BorderSizePixel = 0
mainFrame.Active = true
mainFrame.Draggable = true
mainFrame.Visible = false 
mainFrame.Parent = screenGui

local fovCircle = Instance.new("Frame")
fovCircle.Size = UDim2.new(0, 300, 0, 300) 
fovCircle.AnchorPoint = Vector2.new(0.5, 0.5)
fovCircle.Position = UDim2.new(0.5, 0, 0.5, 0)
fovCircle.BackgroundTransparency = 0.8
fovCircle.BorderSizePixel = 0
fovCircle.Visible = false
fovCircle.Parent = screenGui
Instance.new("UICorner", fovCircle).CornerRadius = UDim.new(1,0)

-- DEĞİŞKENLER
local flyEnabled, noclipEnabled, espEnabled, infJumpEnabled, invisibleEnabled, ffEnabled = false, false, false, false, false, false
local aimbotEnabled = false
local isAiming = false
local flySpeed, walkSpeed = 100, 16 
local SMOOTHNESS = 0.15 
local FOV_RADIUS = 150
local isMinimized = false
local binds = { Fly = nil, Noclip = nil, ESP = nil, InfJump = nil, Invisible = nil, FF = nil, Aimbot = nil }
local featureButtons = {}

local corner = Instance.new("UICorner", mainFrame)
corner.CornerRadius = UDim.new(0, 12)

local stroke = Instance.new("UIStroke", mainFrame)
stroke.Thickness = 1.8
stroke.Transparency = 0.1

local topBar = Instance.new("Frame")
topBar.Size = UDim2.new(1, 0, 0, 40)
topBar.BackgroundColor3 = Color3.fromRGB(20, 20, 30)
topBar.BackgroundTransparency = 0.4
topBar.BorderSizePixel = 0
topBar.Parent = mainFrame
Instance.new("UICorner", topBar).CornerRadius = UDim.new(0, 12)

local topBarLine = Instance.new("Frame")
topBarLine.Size = UDim2.new(1, -20, 0, 1)
topBarLine.Position = UDim2.new(0.5, 0, 1, 0)
topBarLine.AnchorPoint = Vector2.new(0.5, 0)
topBarLine.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
topBarLine.BackgroundTransparency = 0.8
topBarLine.BorderSizePixel = 0
topBarLine.Parent = topBar

local title = Instance.new("TextLabel")
title.Size = UDim2.new(0.7, 0, 1, 0)
title.Position = UDim2.new(0, 15, 0, 0)
title.BackgroundTransparency = 1
title.Text = "KAAN UNIVERSAL V1 [PRO]"
title.TextColor3 = Color3.fromRGB(0, 255, 255)
title.TextSize = 16
title.Font = Enum.Font.GothamBold
title.TextXAlignment = Enum.TextXAlignment.Left
title.Parent = topBar

local toggleBtn = Instance.new("TextButton")
toggleBtn.Size = UDim2.new(0, 24, 0, 24)
toggleBtn.Position = UDim2.new(1, -35, 0.5, -12)
toggleBtn.BackgroundColor3 = Color3.fromRGB(35, 35, 50)
toggleBtn.Text = "−"
toggleBtn.TextColor3 = Color3.new(1,1,1)
toggleBtn.TextSize = 18
toggleBtn.Parent = topBar
Instance.new("UICorner", toggleBtn).CornerRadius = UDim.new(0, 6)

local content = Instance.new("ScrollingFrame")
content.Size = UDim2.new(1, 0, 1, -50)
content.Position = UDim2.new(0, 0, 0, 50)
content.BackgroundTransparency = 1
content.BorderSizePixel = 0
content.ScrollBarThickness = 6 
content.CanvasSize = UDim2.new(0, 0, 0, 0) 
content.Parent = mainFrame

local layout = Instance.new("UIListLayout", content)
layout.Padding = UDim.new(0, 8)
layout.HorizontalAlignment = Enum.HorizontalAlignment.Center

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    content.CanvasSize = UDim2.new(0, 0, 0, layout.AbsoluteContentSize.Y + 20)
end)

-----------------------------------------------------------
-- [FONKSİYONLAR]
-----------------------------------------------------------

local function updateButtonVisual(name, status)
    if featureButtons[name] then
        featureButtons[name].Text = name .. ": " .. (status and "AÇIK" or "KAPALI")
        featureButtons[name].TextColor3 = status and Color3.fromRGB(0, 255, 150) or Color3.new(1,1,1)
    end
end

local function setCharTransparency(trans)
    if not player.Character then return end
    for _, v in pairs(player.Character:GetDescendants()) do
        if v:IsA("BasePart") or v:IsA("Decal") then
            v.Transparency = trans
        end
    end
end

local function toggleInvisible()
    if not player.Character or not player.Character:FindFirstChild("HumanoidRootPart") then return end
    invisibleEnabled = not invisibleEnabled
    updateButtonVisual("Görünmezlik", invisibleEnabled)
    if invisibleEnabled then
        local hrp = player.Character.HumanoidRootPart
        local savedPos = hrp.CFrame
        player.Character:MoveTo(INVIS_POS)
        task.wait(0.15)
        local seat = Instance.new("Seat")
        seat.Name = "KaanInvisChair"
        seat.Anchored = false
        seat.CanCollide = false
        seat.Transparency = 1
        seat.Position = INVIS_POS
        seat.Parent = Workspace
        local weld = Instance.new("Weld")
        weld.Part0 = seat
        weld.Part1 = player.Character:FindFirstChild("Torso") or player.Character:FindFirstChild("UpperTorso")
        weld.Parent = seat
        task.wait()
        seat.CFrame = savedPos
        setCharTransparency(0.5)
    else
        local seat = Workspace:FindFirstChild("KaanInvisChair")
        if seat then seat:Destroy() end
        setCharTransparency(0)
    end
end

local function toggleFF()
    ffEnabled = not ffEnabled
    updateButtonVisual("Ölümsüzlük Modu", ffEnabled)
    task.spawn(function()
        while ffEnabled do
            local char = player.Character
            if char then
                if not char:FindFirstChildOfClass("ForceField") then
                    Instance.new("ForceField", char).Visible = true
                end
                local hum = char:FindFirstChildOfClass("Humanoid")
                if hum then
                    hum.MaxHealth = math.huge
                    hum.Health = math.huge
                    hum:SetStateEnabled(Enum.HumanoidStateType.Dead, false)
                end
                for _, v in pairs(char:GetDescendants()) do
                    if v:IsA("BasePart") and v.CanTouch == true then
                        v.CanTouch = false
                    end
                end
            end
            RunService.Heartbeat:Wait()
        end
        if player.Character then
            for _, v in pairs(player.Character:GetDescendants()) do
                if v:IsA("BasePart") then v.CanTouch = true end
            end
            local ff = player.Character:FindFirstChildOfClass("ForceField")
            if ff then ff:Destroy() end
            local hum = player.Character:FindFirstChildOfClass("Humanoid")
            if hum then 
                hum.MaxHealth = 100 
                hum.Health = 100 
                hum:SetStateEnabled(Enum.HumanoidStateType.Dead, true)
            end
        end
    end)
end

local function toggleFly()
    flyEnabled = not flyEnabled
    updateButtonVisual("Uçma Modu", flyEnabled)
    local char = player.Character
    if flyEnabled and char then
        local root = char:FindFirstChild("HumanoidRootPart")
        local hum = char:FindFirstChildOfClass("Humanoid")
        if root and hum then
            local bv = Instance.new("BodyVelocity", root)
            local bg = Instance.new("BodyGyro", root)
            bv.Name = "KaanFlyV"; bg.Name = "KaanFlyG"
            bv.MaxForce = Vector3.one * 1e7
            bg.MaxTorque = Vector3.one * 1e7
            hum.PlatformStand = true
            task.spawn(function()
                while flyEnabled do
                    local cam = Workspace.CurrentCamera.CFrame
                    local move = Vector3.zero
                    if UserInputService:IsKeyDown(Enum.KeyCode.W) then move += cam.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.S) then move -= cam.LookVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.A) then move -= cam.RightVector end
                    if UserInputService:IsKeyDown(Enum.KeyCode.D) then move += cam.RightVector end
                    bv.Velocity = move.Magnitude > 0 and move.Unit * flySpeed or Vector3.zero
                    bg.CFrame = cam
                    task.wait()
                end
                bv:Destroy(); bg:Destroy(); hum.PlatformStand = false
            end)
        end
    end
end

local function toggleNoclip()
    noclipEnabled = not noclipEnabled
    updateButtonVisual("Duvarlardan Geçme", noclipEnabled)
    if noclipEnabled then
        task.spawn(function()
            while noclipEnabled do
                if player.Character then
                    for _, v in pairs(player.Character:GetChildren()) do
                        if v:IsA("BasePart") then v.CanCollide = false end
                    end
                end
                task.wait()
            end
        end)
    end
end

local function getClosestInFOV()
    local closest = nil
    local shortestDistance = math.huge
    local screenCenter = Vector2.new(camera.ViewportSize.X/2, camera.ViewportSize.Y/2)
    for _, plr in ipairs(Players:GetPlayers()) do
        if plr ~= player and plr.Character and plr.Character:FindFirstChild("HumanoidRootPart") then
            local hrp = plr.Character.HumanoidRootPart
            local screenPos, onScreen = camera:WorldToViewportPoint(hrp.Position)
            if onScreen then
                local dist = (Vector2.new(screenPos.X, screenPos.Y) - screenCenter).Magnitude
                if dist < FOV_RADIUS and dist < shortestDistance then
                    closest = plr
                    shortestDistance = dist
                end
            end
        end
    end
    return closest
end

local function setupBind(button, bindKey)
    local connection
    button.MouseButton1Click:Connect(function()
        button.Text = "..."
        button.TextColor3 = Color3.fromRGB(255, 255, 0)
        if connection then connection:Disconnect() end
        connection = UserInputService.InputBegan:Connect(function(input)
            if input.UserInputType == Enum.UserInputType.Keyboard or input.UserInputType == Enum.UserInputType.MouseButton2 then
                binds[bindKey] = input.KeyCode ~= Enum.KeyCode.Unknown and input.KeyCode or input.UserInputType
                button.Text = (input.UserInputType == Enum.UserInputType.MouseButton2 and "MB2" or input.KeyCode.Name)
                button.TextColor3 = Color3.fromRGB(0, 255, 255)
                connection:Disconnect()
            end
        end)
    end)
end

local function createFeatureRow(name, callback, bindKey)
    local row = Instance.new("Frame")
    row.Size = UDim2.new(0.9, 0, 0, 40)
    row.BackgroundTransparency = 1
    row.Parent = content
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 210, 1, 0)
    btn.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    btn.Text = name .. ": KAPALI"
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamSemibold
    btn.TextSize = 13
    btn.Parent = row
    Instance.new("UICorner", btn)
    featureButtons[name] = btn
    local bnd = Instance.new("TextButton")
    bnd.Size = UDim2.new(0, 80, 1, 0)
    bnd.Position = UDim2.new(0, 220, 0, 0)
    bnd.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
    bnd.Text = "NONE"
    bnd.TextColor3 = Color3.fromRGB(0, 255, 255)
    bnd.Font = Enum.Font.GothamBold
    bnd.TextSize = 11
    bnd.Parent = row
    Instance.new("UICorner", bnd)
    btn.MouseButton1Click:Connect(callback)
    setupBind(bnd, bindKey)
end

-- RAINBOW EFFECT
local currentRGB = Color3.fromRGB(0, 255, 255)
RunService.RenderStepped:Connect(function()
    local hue = tick() % 5 / 5 
    currentRGB = Color3.fromHSV(hue, 0.8, 1)
    title.TextColor3 = currentRGB
    stroke.Color = currentRGB
    topBarLine.BackgroundColor3 = currentRGB
    fovCircle.BackgroundColor3 = currentRGB
    content.ScrollBarImageColor3 = currentRGB 
    keyStroke.Color = currentRGB
    keyTitle.TextColor3 = currentRGB
end)

createFeatureRow("Uçma Modu", toggleFly, "Fly")
createFeatureRow("Duvarlardan Geçme", toggleNoclip, "Noclip")
createFeatureRow("Ölümsüzlük Modu", toggleFF, "FF")
createFeatureRow("Oyuncu ESP", function() espEnabled = not espEnabled updateButtonVisual("Oyuncu ESP", espEnabled) end, "ESP")
createFeatureRow("Sonsuz Zıplama", function() infJumpEnabled = not infJumpEnabled updateButtonVisual("Sonsuz Zıplama", infJumpEnabled) end, "InfJump")
createFeatureRow("Görünmezlik", toggleInvisible, "Invisible")
createFeatureRow("Aimbot (Basılı Tut)", function() 
    aimbotEnabled = not aimbotEnabled 
    updateButtonVisual("Aimbot (Basılı Tut)", aimbotEnabled)
    fovCircle.Visible = aimbotEnabled
end, "Aimbot")

-- SLIDER
local sliderContainer = Instance.new("Frame")
sliderContainer.Size = UDim2.new(0.9, 0, 0, 60)
sliderContainer.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
sliderContainer.Parent = content
Instance.new("UICorner", sliderContainer)

local sliderLabel = Instance.new("TextLabel")
sliderLabel.Size = UDim2.new(1, 0, 0, 30)
sliderLabel.BackgroundTransparency = 1
sliderLabel.Text = "Aimbot Hassasiyeti: " .. string.format("%.2f", SMOOTHNESS)
sliderLabel.TextColor3 = Color3.new(1,1,1)
sliderLabel.Font = Enum.Font.GothamSemibold
sliderLabel.TextSize = 13
sliderLabel.Parent = sliderContainer

local sliderBack = Instance.new("Frame")
sliderBack.Size = UDim2.new(0.85, 0, 0, 6)
sliderBack.Position = UDim2.new(0.075, 0, 0.7, 0)
sliderBack.BackgroundColor3 = Color3.fromRGB(15, 15, 20)
sliderBack.BorderSizePixel = 0
sliderBack.Parent = sliderContainer
Instance.new("UICorner", sliderBack)

local sliderMain = Instance.new("Frame")
sliderMain.Size = UDim2.new(SMOOTHNESS, 0, 1, 0)
sliderMain.BackgroundColor3 = Color3.fromRGB(0, 255, 255)
sliderMain.BorderSizePixel = 0
sliderMain.Parent = sliderBack
Instance.new("UICorner", sliderMain)

local sliderBtn = Instance.new("TextButton")
sliderBtn.Size = UDim2.new(0, 18, 0, 18)
sliderBtn.AnchorPoint = Vector2.new(0.5, 0.5)
sliderBtn.Position = UDim2.new(SMOOTHNESS, 0, 0.5, 0)
sliderBtn.Text = ""
sliderBtn.BackgroundColor3 = Color3.fromRGB(255, 255, 255)
sliderBtn.Parent = sliderBack
Instance.new("UICorner", sliderBtn).CornerRadius = UDim.new(1,0)

local dragging = false
sliderBtn.MouseButton1Down:Connect(function() dragging = true end)
UserInputService.InputEnded:Connect(function(input) if input.UserInputType == Enum.UserInputType.MouseButton1 then dragging = false end end)

RunService.RenderStepped:Connect(function()
    if dragging then
        local mousePos = UserInputService:GetMouseLocation().X
        local framePos = sliderBack.AbsolutePosition.X
        local frameSize = sliderBack.AbsoluteSize.X
        local pos = math.clamp((mousePos - framePos) / frameSize, 0, 1)
        SMOOTHNESS = pos
        sliderMain.Size = UDim2.new(pos, 0, 1, 0)
        sliderBtn.Position = UDim2.new(pos, 0, 0.5, 0)
        sliderLabel.Text = "Aimbot Hassasiyeti: " .. string.format("%.2f", pos)
    end
end)

local function createInput(baseName, defaultVal, btnText, callback)
    local frame = Instance.new("Frame")
    frame.Size = UDim2.new(0.9, 0, 0, 45)
    frame.BackgroundTransparency = 1
    frame.Parent = content
    local box = Instance.new("TextBox")
    box.Size = UDim2.new(0, 210, 0, 40)
    box.BackgroundColor3 = Color3.fromRGB(25, 25, 35)
    box.PlaceholderText = baseName
    box.Text = ""
    box.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
    box.TextColor3 = Color3.new(1,1,1)
    box.Font = Enum.Font.Gotham
    box.TextSize = 14
    box.Parent = frame
    Instance.new("UICorner", box)
    local btn = Instance.new("TextButton")
    btn.Size = UDim2.new(0, 80, 0, 40)
    btn.Position = UDim2.new(0, 220, 0, 0)
    btn.BackgroundColor3 = Color3.fromRGB(0, 100, 100)
    btn.Text = btnText
    btn.TextColor3 = Color3.new(1,1,1)
    btn.Font = Enum.Font.GothamBold
    btn.TextSize = 12
    btn.Parent = frame
    Instance.new("UICorner", btn)
    btn.MouseButton1Click:Connect(function() callback(box.Text) end)
end

createInput("Uçuş Hızı...", 100, "UYGULA", function(val) flySpeed = tonumber(val) or 100 end)
createInput("Yürüme Hızı...", 16, "UYGULA", function(val) 
    walkSpeed = tonumber(val) or 16
    if player.Character and player.Character:FindFirstChild("Humanoid") then player.Character.Humanoid.WalkSpeed = walkSpeed end
end)
createInput("Oyuncu İsmi...", "", "TP OL", function(val)
    local targetName = val:lower()
    for _, v in pairs(Players:GetPlayers()) do
        if v.Name:lower():sub(1, #targetName) == targetName or v.DisplayName:lower():sub(1, #targetName) == targetName then
            if v.Character and v.Character:FindFirstChild("HumanoidRootPart") and player.Character:FindFirstChild("HumanoidRootPart") then
                player.Character.HumanoidRootPart.CFrame = v.Character.HumanoidRootPart.CFrame * CFrame.new(0, 0, -3)
                break
            end
        end
    end
end)

-----------------------------------------------------------
-- [LOOP VE INPUTLAR]
-----------------------------------------------------------
RunService.RenderStepped:Connect(function()
    if espEnabled and mainFrame.Visible then
        for _, v in pairs(Players:GetPlayers()) do
            if v ~= player and v.Character then
                local hl = v.Character:FindFirstChild("KaanESP") or Instance.new("Highlight", v.Character)
                hl.Name = "KaanESP"
                hl.FillColor = currentRGB
                hl.Enabled = true
            end
        end
    end
    if aimbotEnabled and isAiming then
        local target = getClosestInFOV()
        if target and target.Character and target.Character:FindFirstChild("HumanoidRootPart") then
            camera.CFrame = camera.CFrame:Lerp(CFrame.new(camera.CFrame.Position, target.Character.HumanoidRootPart.Position), SMOOTHNESS)
        end
    end
end)

UserInputService.InputBegan:Connect(function(input, gpe)
    if gpe then return end
    if aimbotEnabled and binds.Aimbot and (input.KeyCode == binds.Aimbot or input.UserInputType == binds.Aimbot) then isAiming = true end
    for action, key in pairs(binds) do
        if key and input.KeyCode == key then
            if action == "Fly" then toggleFly()
            elseif action == "Noclip" then toggleNoclip()
            elseif action == "FF" then toggleFF()
            elseif action == "Invisible" then toggleInvisible()
            end
        end
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if binds.Aimbot and (input.KeyCode == binds.Aimbot or input.UserInputType == binds.Aimbot) then isAiming = false end
end)

UserInputService.JumpRequest:Connect(function()
    if infJumpEnabled and player.Character and player.Character:FindFirstChildOfClass("Humanoid") then
        player.Character:FindFirstChildOfClass("Humanoid"):ChangeState("Jumping")
    end
end)

toggleBtn.MouseButton1Click:Connect(function()
    isMinimized = not isMinimized
    mainFrame:TweenSize(isMinimized and UDim2.new(0, 350, 0, 40) or UDim2.new(0, 350, 0, 480), "Out", "Quart", 0.3, true)
    toggleBtn.Text = isMinimized and "+" or "−"
    content.Visible = not isMinimized
end)

-----------------------------------------------------------
-- [KEY SYSTEM LOGIC]
-----------------------------------------------------------
local function unlockMenu()
    keyFrame:Destroy()
    mainFrame.Visible = true
end

enterBtn.MouseButton1Click:Connect(function()
    if keyInput.Text == CORRECT_KEY then
        unlockMenu()
    else
        keyInput.Text = ""
        keyInput.PlaceholderText = "HATALI ŞİFRE!"
        keyInput.PlaceholderColor3 = Color3.new(1, 0, 0)
        task.wait(1.5)
        keyInput.PlaceholderText = "ŞİFREYİ BURAYA YAZIN"
        keyInput.PlaceholderColor3 = Color3.fromRGB(180, 180, 180)
    end
end)

discordBtn.MouseButton1Click:Connect(function()
    if setclipboard then setclipboard(DISCORD_LINK) end
    discordBtn.Text = "LİNK KOPYALANDI!"
    task.wait(2)
    discordBtn.Text = "DİSCORD SUNUCUMUZ"
end)

closeBtn.MouseButton1Click:Connect(function()
    screenGui:Destroy()
end)

-- Enter tuşu desteği
UserInputService.InputBegan:Connect(function(input)
    if keyFrame and keyFrame.Parent and input.KeyCode == Enum.KeyCode.Return then
        if keyInput.Text == CORRECT_KEY then
            unlockMenu()
        end
    end
end)