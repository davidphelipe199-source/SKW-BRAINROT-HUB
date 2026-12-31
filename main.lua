-- SKW BRAINROT HUB
-- LocalScript / main.lua
-- Interface para experiência própria

local Players = game:GetService("Players")
local UIS = game:GetService("UserInputService")
local Lighting = game:GetService("Lighting")

local player = Players.LocalPlayer
local gui = Instance.new("ScreenGui")
gui.Name = "SKW_HUB"
gui.ResetOnSpawn = false
gui.Parent = player:WaitForChild("PlayerGui")

local options = {
    ["Auto Steal"] = false,
    ["Instant Steal"] = false,
    ["Auto Grab"] = false,
    ["Auto Grana"] = false,
    ["ESP Brainrot"] = false,
    ["ESP Player"] = false,
    ["FPS Booster"] = false,
    ["Speed Control"] = false
}

local main = Instance.new("Frame")
main.Size = UDim2.fromOffset(250, 350)
main.Position = UDim2.new(0.5, -125, 0.3, 0)
main.BackgroundColor3 = Color3.fromRGB(20, 20, 28)
main.BorderSizePixel = 0
main.Parent = gui

Instance.new("UICorner", main).CornerRadius =
    UDim.new(0, 12)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "SKW BRAINROT HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.Font = Enum.Font.GothamBold
title.TextSize = 17
title.Parent = main

local list = Instance.new("ScrollingFrame")
list.Position = UDim2.fromOffset(10, 50)
list.Size = UDim2.new(1, -20, 1, -60)
list.BackgroundTransparency = 1
list.BorderSizePixel = 0
list.ScrollBarThickness = 3
list.CanvasSize = UDim2.new(0, 0, 0, 0)
list.Parent = main

local layout = Instance.new("UIListLayout")
layout.Padding = UDim.new(0, 7)
layout.Parent = list

layout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    list.CanvasSize = UDim2.new(
        0, 0, 0, layout.AbsoluteContentSize.Y + 10
    )
end)

local function createToggle(name)
    local button = Instance.new("TextButton")
    button.Size = UDim2.new(1, -5, 0, 40)
    button.BackgroundColor3 = Color3.fromRGB(45, 45, 58)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.TextSize = 14
    button.Font = Enum.Font.Gotham
    button.Parent = list

    local function update()
        local active = options[name]
        button.Text = name .. " : " ..
            (active and "ON" or "OFF")

        button.BackgroundColor3 = active
            and Color3.fromRGB(20, 130, 75)
            or Color3.fromRGB(45, 45, 58)
    end

    button.Activated:Connect(function()
        options[name] = not options[name]
        update()

        if name == "FPS Booster" then
            Lighting.GlobalShadows = not options[name]
        end
    end)

    update()
end

for name in pairs(options) do
    createToggle(name)
end

-- Botão flutuante
local floating = Instance.new("TextButton")
floating.Size = UDim2.fromOffset(55, 55)
floating.Position = UDim2.new(0, 10, 0.5, 0)
floating.Text = "SKW"
floating.TextColor3 = Color3.new(1, 1, 1)
floating.BackgroundColor3 = Color3.fromRGB(20, 130, 75)
floating.Font = Enum.Font.GothamBold
floating.TextSize = 14
floating.Parent = gui

Instance.new("UICorner", floating).CornerRadius =
    UDim.new(1, 0)

floating.Activated:Connect(function()
    main.Visible = not main.Visible
end)

-- Arrastar botão flutuante
local dragging = false
local dragStart
local startPos

floating.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = floating.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and input.UserInputType == Enum.UserInputType.Touch then
        local delta = input.Position - dragStart
        floating.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

print("[SKW] Interface carregada")
