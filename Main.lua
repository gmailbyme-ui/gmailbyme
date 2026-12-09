
local Players = game:GetService("Players")
local player = Players.LocalPlayer

local gui = Instance.new("ScreenGui")
gui.Name = "GMAILBYME"
gui.ResetOnSpawn = false

local frame = Instance.new("Frame")
frame.Size = UDim2.fromOffset(320, 260)
frame.Position = UDim2.new(0.5, -160, 0.5, -130)
frame.BackgroundColor3 = Color3.fromRGB(25, 25, 25)
frame.BorderSizePixel = 0
frame.Parent = gui

Instance.new("UICorner", frame).CornerRadius = UDim.new(0, 8)

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 45)
title.BackgroundTransparency = 1
title.Text = "GMAILBYME HUB"
title.TextColor3 = Color3.new(1, 1, 1)
title.TextSize = 18
title.Font = Enum.Font.GothamBold
title.Parent = frame

local tabs = Instance.new("Frame")
tabs.Position = UDim2.fromOffset(10, 50)
tabs.Size = UDim2.new(1, -20, 0, 35)
tabs.BackgroundTransparency = 1
tabs.Parent = frame

local function makeButton(parent, text, position, size)
    local button = Instance.new("TextButton")
    button.Position = position
    button.Size = size
    button.Text = text
    button.BackgroundColor3 = Color3.fromRGB(48, 48, 48)
    button.TextColor3 = Color3.new(1, 1, 1)
    button.Font = Enum.Font.Gotham
    button.TextSize = 13
    button.Parent = parent
    Instance.new("UICorner", button).CornerRadius = UDim.new(0, 5)
    return button
end

local main = Instance.new("Frame")
main.Position = UDim2.fromOffset(10, 95)
main.Size = UDim2.new(1, -20, 1, -105)
main.BackgroundTransparency = 1
main.Parent = frame

local second = main:Clone()
second.Parent = frame
second.Visible = false

local function addSlot(parent, name, y)
    local button = makeButton(
        parent,
        name,
        UDim2.fromOffset(0, y),
        UDim2.new(1, 0, 0, 35)
    )
    return button
end

for i = 1, 5 do
    addSlot(main, "Function " .. i, (i - 1) * 42)
    addSlot(second, "Function " .. (i + 5), (i - 1) * 42)
end

local mainTab = makeButton(
    tabs, "MAIN",
    UDim2.fromOffset(0, 0),
    UDim2.new(0.5, -3, 1, 0)
)

local secondTab = makeButton(
    tabs, "SECOND MENU",
    UDim2.new(0.5, 3, 0, 0),
    UDim2.new(0.5, -3, 1, 0)
)

mainTab.MouseButton1Click:Connect(function()
    main.Visible = true
    second.Visible = false
end)

secondTab.MouseButton1Click:Connect(function()
    main.Visible = false
    second.Visible = true
end)

gui.Parent = player:WaitForChild("PlayerGui")
