-- Tsum Tsum Auto Farm Script for Delta
-- Functions: Auto Buy, Auto Sell, ESP Rare Items, Auto Pickup (250m)

local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local RunService = game:GetService("RunService")
local UserInputService = game:GetService("UserInputService")
local LocalPlayer = Players.LocalPlayer
local Camera = Workspace.CurrentCamera
local Mouse = LocalPlayer:GetMouse()

-- Settings
local settings = {
    selectedItem = nil,
    autoBuyEnabled = false,
    autoSellEnabled = false,
    espEnabled = false,
    autoPickupEnabled = false,
    pickupRange = 250
}

-- Rare items list (customize based on game)
local rareItems = {
    "Legendary Tsum",
    "Mythic Tsum",
    "Limited Tsum",
    "Golden Tsum",
    "Diamond Tsum"
}

-- GUI Creation
local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Parent = game.CoreGui
ScreenGui.Name = "TsumFarmGUI"

local MainFrame = Instance.new("Frame")
MainFrame.Size = UDim2.new(0, 300, 0, 350)
MainFrame.Position = UDim2.new(0.7, 0, 0.2, 0)
MainFrame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
MainFrame.BorderSizePixel = 0
MainFrame.Active = true
MainFrame.Draggable = true
MainFrame.Parent = ScreenGui

-- Title
local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1, 0, 0, 30)
Title.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
Title.Text = "TSUM AUTO FARM"
Title.TextColor3 = Color3.fromRGB(255, 255, 255)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 16
Title.Parent = MainFrame

-- Item selection dropdown
local ItemLabel = Instance.new("TextLabel")
ItemLabel.Size = UDim2.new(1, -20, 0, 20)
ItemLabel.Position = UDim2.new(0, 10, 0, 40)
ItemLabel.BackgroundTransparency = 1
ItemLabel.Text = "SELECT ITEM TO BUY:"
ItemLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
ItemLabel.Font = Enum.Font.Gotham
ItemLabel.TextSize = 12
ItemLabel.TextXAlignment = Enum.TextXAlignment.Left
ItemLabel.Parent = MainFrame

local ItemInput = Instance.new("TextBox")
ItemInput.Size = UDim2.new(1, -20, 0, 30)
ItemInput.Position = UDim2.new(0, 10, 0, 65)
ItemInput.BackgroundColor3 = Color3.fromRGB(50, 50, 50)
ItemInput.TextColor3 = Color3.fromRGB(255, 255, 255)
ItemInput.PlaceholderText = "Enter item name..."
ItemInput.Font = Enum.Font.Gotham
ItemInput.TextSize = 14
ItemInput.Parent = MainFrame

ItemInput.FocusLost:Connect(function()
    settings.selectedItem = ItemInput.Text
end)

-- Auto Buy Toggle
local AutoBuyToggle = Instance.new("TextButton")
AutoBuyToggle.Size = UDim2.new(1, -20, 0, 35)
AutoBuyToggle.Position = UDim2.new(0, 10, 0, 105)
AutoBuyToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
AutoBuyToggle.Text = "AUTO BUY: OFF"
AutoBuyToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoBuyToggle.Font = Enum.Font.GothamBold
AutoBuyToggle.TextSize = 14
AutoBuyToggle.Parent = MainFrame

AutoBuyToggle.MouseButton1Click:Connect(function()
    settings.autoBuyEnabled = not settings.autoBuyEnabled
    if settings.autoBuyEnabled then
        AutoBuyToggle.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        AutoBuyToggle.Text = "AUTO BUY: ON"
    else
        AutoBuyToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        AutoBuyToggle.Text = "AUTO BUY: OFF"
    end
end)

-- Auto Sell Toggle
local AutoSellToggle = Instance.new("TextButton")
AutoSellToggle.Size = UDim2.new(1, -20, 0, 35)
AutoSellToggle.Position = UDim2.new(0, 10, 0, 150)
AutoSellToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
AutoSellToggle.Text = "AUTO SELL: OFF"
AutoSellToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoSellToggle.Font = Enum.Font.GothamBold
AutoSellToggle.TextSize = 14
AutoSellToggle.Parent = MainFrame

AutoSellToggle.MouseButton1Click:Connect(function()
    settings.autoSellEnabled = not settings.autoSellEnabled
    if settings.autoSellEnabled then
        AutoSellToggle.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        AutoSellToggle.Text = "AUTO SELL: ON"
    else
        AutoSellToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        AutoSellToggle.Text = "AUTO SELL: OFF"
    end
end)

-- ESP Toggle
local ESPToggle = Instance.new("TextButton")
ESPToggle.Size = UDim2.new(1, -20, 0, 35)
ESPToggle.Position = UDim2.new(0, 10, 0, 195)
ESPToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
ESPToggle.Text = "ESP RARE ITEMS: OFF"
ESPToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
ESPToggle.Font = Enum.Font.GothamBold
ESPToggle.TextSize = 14
ESPToggle.Parent = MainFrame

ESPToggle.MouseButton1Click:Connect(function()
    settings.espEnabled = not settings.espEnabled
    if settings.espEnabled then
        ESPToggle.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        ESPToggle.Text = "ESP RARE ITEMS: ON"
    else
        ESPToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        ESPToggle.Text = "ESP RARE ITEMS: OFF"
    end
end)

-- Auto Pickup Toggle
local AutoPickupToggle = Instance.new("TextButton")
AutoPickupToggle.Size = UDim2.new(1, -20, 0, 35)
AutoPickupToggle.Position = UDim2.new(0, 10, 0, 240)
AutoPickupToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
AutoPickupToggle.Text = "AUTO PICKUP (250m): OFF"
AutoPickupToggle.TextColor3 = Color3.fromRGB(255, 255, 255)
AutoPickupToggle.Font = Enum.Font.GothamBold
AutoPickupToggle.TextSize = 14
AutoPickupToggle.Parent = MainFrame

AutoPickupToggle.MouseButton1Click:Connect(function()
    settings.autoPickupEnabled = not settings.autoPickupEnabled
    if settings.autoPickupEnabled then
        AutoPickupToggle.BackgroundColor3 = Color3.fromRGB(50, 200, 50)
        AutoPickupToggle.Text = "AUTO PICKUP (250m): ON"
    else
        AutoPickupToggle.BackgroundColor3 = Color3.fromRGB(200, 50, 50)
        AutoPickupToggle.Text = "AUTO PICKUP (250m): OFF"
    end
end)

-- Status display
local StatusLabel = Instance.new("TextLabel")
StatusLabel.Size = UDim2.new(1, -20, 0, 30)
StatusLabel.Position = UDim2.new(0, 10, 0, 290)
StatusLabel.BackgroundTransparency = 1
StatusLabel.Text = "Status: Idle"
StatusLabel.TextColor3 = Color3.fromRGB(150, 150, 150)
StatusLabel.Font = Enum.Font.Gotham
StatusLabel.TextSize = 11
StatusLabel.TextXAlignment = Enum.TextXAlignment.Left
StatusLabel.Parent = MainFrame

-- FUNCTIONS

-- ESP Drawing
local espObjects = {}

local function createESP(item)
    local highlight = Instance.new("Highlight")
    highlight.Parent = item
    highlight.FillColor = Color3.fromRGB(255, 255, 0)
    highlight.OutlineColor = Color3.fromRGB(255, 165, 0)
    highlight.FillTransparency = 0.5
    highlight.OutlineTransparency = 0
    
    local billboard = Instance.new("BillboardGui")
    billboard.Parent = item
    billboard.Size = UDim2.new(0, 200, 0, 30)
    billboard.StudsOffset = Vector3.new(0, 2, 0)
    billboard.AlwaysOnTop = true
    
    local textLabel = Instance.new("TextLabel")
    textLabel.Parent = billboard
    textLabel.Size = UDim2.new(1, 0, 1, 0)
    textLabel.BackgroundTransparency = 1
    textLabel.Text = item.Name .. " [RARE]"
    textLabel.TextColor3 = Color3.fromRGB(255, 255, 0)
    textLabel.Font = Enum.Font.GothamBold
    textLabel.TextSize = 14
    textLabel.TextStrokeTransparency = 0
    
    table.insert(espObjects, {highlight = highlight, billboard = billboard})
end

local function clearESP()
    for _, obj in pairs(espObjects) do
        if obj.highlight then obj.highlight:Destroy() end
        if obj.billboard then obj.billboard:Destroy() end
    end
    espObjects = {}
end

local function updateESP()
    clearESP()
    for _, item in pairs(Workspace:GetDescendants()) do
        if item:IsA("BasePart") or item:IsA("Model") then
            for _, rareName in pairs(rareItems) do
                if item.Name:lower():find(rareName:lower()) then
                    createESP(item)
                    break
                end
            end
        end
    end
end

-- Auto Buy
local function autoBuy()
    if not settings.autoBuyEnabled then return end
    if not settings.selectedItem or settings.selectedItem == "" then
        StatusLabel.Text = "Status: Select item first!"
        return
    end
    
    pcall(function()
        local args = {[1] = settings.selectedItem}
        ReplicatedStorage:WaitForChild("BuyItem"):FireServer(unpack(args))
        StatusLabel.Text = "Status: Bought - " .. settings.selectedItem
    end)
end

-- Auto Sell
local function autoSell()
    if not settings.autoSellEnabled then return end
    
    pcall(function()
        -- Find items in inventory
        local backpack = LocalPlayer:FindFirstChild("Backpack")
        local character = LocalPlayer.Character
        
        if backpack then
            for _, item in pairs(backpack:GetChildren()) do
                if item:IsA("Tool") then
                    ReplicatedStorage:WaitForChild("SellItem"):FireServer(item)
                    StatusLabel.Text = "Status: Sold - " .. item.Name
                    break
                end
            end
        end
        
        if character then
            for _, item in pairs(character:GetChildren()) do
                if item:IsA("Tool") then
                    ReplicatedStorage:WaitForChild("SellItem"):FireServer(item)
                    StatusLabel.Text = "Status: Sold - " .. item.Name
                    break
                end
            end
        end
    end)
end

-- Auto Pickup
local function autoPickup()
    if not settings.autoPickupEnabled then return end
    local character = LocalPlayer.Character
    if not character then return end
    local humanoidRootPart = character:FindFirstChild("HumanoidRootPart")
    if not humanoidRootPart then return end
    
    for _, item in pairs(Workspace:GetDescendants()) do
        if item:IsA("BasePart") and item:FindFirstChild("Owner") then
            local owner = item.Owner.Value
            if owner and owner ~= LocalPlayer then
                local distance = (humanoidRootPart.Position - item.Position).Magnitude
                if distance <= settings.pickupRange then
                    pcall(function()
                        firetouchinterest(item, humanoidRootPart, 0)
                        firetouchinterest(item, humanoidRootPart, 1)
                        StatusLabel.Text = "Status: Picked up - " .. item.Name
                    end)
                end
            end
        end
    end
end

-- Main loops
coroutine.wrap(function()
    while wait(1) do
        autoBuy()
        wait(0.5)
        autoSell()
    end
end)()

coroutine.wrap(function()
    while wait(2) do
        updateESP()
    end
end)()

coroutine.wrap(function()
    while wait(0.3) do
        autoPickup()
    end
end)()

-- Cleanup on leave
LocalPlayer.OnPlayerRemoving:Connect(function()
    ScreenGui:Destroy()
end)

print("Tsum Tsum Auto Farm Script Loaded!")
print("Functions: Auto Buy | Auto Sell | ESP Rare | Auto Pickup 250m")
