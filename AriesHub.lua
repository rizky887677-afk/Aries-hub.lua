
--[[
    ARIES HUB
    Divine Fruits [LIGHTNING]
    UI: Black x Red Premium
    Executor: Delta
]]

local Players = game:GetService("Players")
local TweenService = game:GetService("TweenService")
local UIS = game:GetService("UserInputService")

local Player = Players.LocalPlayer
local PlayerGui = Player:WaitForChild("PlayerGui")

-- Cleanup old UI
if PlayerGui:FindFirstChild("AriesHub") then
    PlayerGui.AriesHub:Destroy()
end

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AriesHub"
ScreenGui.ResetOnSpawn = false
ScreenGui.Parent = PlayerGui

local Main = Instance.new("Frame")
Main.Size = UDim2.fromOffset(570, 370)
Main.Position = UDim2.new(0.5, -285, 0.5, -185)
Main.BackgroundColor3 = Color3.fromRGB(26,26,26)
Main.BorderSizePixel = 0
Main.Parent = ScreenGui

local Corner = Instance.new("UICorner")
Corner.CornerRadius = UDim.new(0,12)
Corner.Parent = Main

local Stroke = Instance.new("UIStroke")
Stroke.Color = Color3.fromRGB(190,25,48)
Stroke.Thickness = 1.5
Stroke.Parent = Main

-- Header
local Header = Instance.new("Frame")
Header.Size = UDim2.new(1,0,0,48)
Header.BackgroundColor3 = Color3.fromRGB(35,20,23)
Header.BorderSizePixel = 0
Header.Parent = Main

local Title = Instance.new("TextLabel")
Title.Size = UDim2.new(1,-110,1,0)
Title.Position = UDim2.fromOffset(15,0)
Title.BackgroundTransparency = 1
Title.Text = "♈ ARIES HUB"
Title.TextColor3 = Color3.fromRGB(255,55,75)
Title.Font = Enum.Font.GothamBold
Title.TextSize = 20
Title.TextXAlignment = Enum.TextXAlignment.Left
Title.Parent = Header

-- Close button
local Close = Instance.new("TextButton")
Close.Size = UDim2.fromOffset(35,35)
Close.Position = UDim2.new(1,-42,0,6)
Close.Text = "X"
Close.TextColor3 = Color3.new(1,1,1)
Close.BackgroundColor3 = Color3.fromRGB(180,25,45)
Close.Font = Enum.Font.GothamBold
Close.TextSize = 16
Close.Parent = Header

Instance.new("UICorner",Close).CornerRadius = UDim.new(0,8)

-- Minimize button
local Minimize = Instance.new("TextButton")
Minimize.Size = UDim2.fromOffset(35,35)
Minimize.Position = UDim2.new(1,-82,0,6)
Minimize.Text = "-"
Minimize.TextColor3 = Color3.new(1,1,1)
Minimize.BackgroundColor3 = Color3.fromRGB(65,35,40)
Minimize.Font = Enum.Font.GothamBold
Minimize.TextSize = 22
Minimize.Parent = Header

Instance.new("UICorner",Minimize).CornerRadius = UDim.new(0,8)

-- Sidebar
local Sidebar = Instance.new("Frame")
Sidebar.Position = UDim2.fromOffset(10,58)
Sidebar.Size = UDim2.fromOffset(155,300)
Sidebar.BackgroundColor3 = Color3.fromRGB(32,32,32)
Sidebar.BorderSizePixel = 0
Sidebar.Parent = Main

Instance.new("UICorner",Sidebar).CornerRadius = UDim.new(0,8)

local SideLayout = Instance.new("UIListLayout")
SideLayout.Padding = UDim.new(0,5)
SideLayout.HorizontalAlignment = Enum.HorizontalAlignment.Center
SideLayout.Parent = Sidebar

local SidePadding = Instance.new("UIPadding")
SidePadding.PaddingTop = UDim.new(0,8)
SidePadding.Parent = Sidebar

-- Content
local Content = Instance.new("ScrollingFrame")
Content.Position = UDim2.fromOffset(175,58)
Content.Size = UDim2.fromOffset(385,300)
Content.BackgroundColor3 = Color3.fromRGB(32,32,32)
Content.BorderSizePixel = 0
Content.ScrollBarThickness = 4
Content.ScrollBarImageColor3 = Color3.fromRGB(200,35,55)
Content.CanvasSize = UDim2.new(0,0,0,0)
Content.Parent = Main

Instance.new("UICorner",Content).CornerRadius = UDim.new(0,8)

local ContentLayout = Instance.new("UIListLayout")
ContentLayout.Padding = UDim.new(0,8)
ContentLayout.Parent = Content

local ContentPadding = Instance.new("UIPadding")
ContentPadding.PaddingTop = UDim.new(0,10)
ContentPadding.PaddingLeft = UDim.new(0,10)
ContentPadding.PaddingRight = UDim.new(0,10)
ContentPadding.Parent = Content

ContentLayout:GetPropertyChangedSignal("AbsoluteContentSize"):Connect(function()
    Content.CanvasSize = UDim2.new(0,0,0,ContentLayout.AbsoluteContentSize.Y+20)
end)

-- Categories
local Categories = {
    "FRUIT",
    "GUN",
    "FIGHTING STYLE",
    "SWORD",
    "AUTO BOUNTY",
    "TWIN PLAYER",
    "SETTINGS"
}

local Toggles = {}

local function ClearContent()
    for _,v in ipairs(Content:GetChildren()) do
        if v:IsA("Frame") or v:IsA("TextLabel") then
            v:Destroy()
        end
    end
end

local function AddToggle(name,default)
    local Row = Instance.new("Frame")
    Row.Size = UDim2.new(1,-5,0,43)
    Row.BackgroundColor3 = Color3.fromRGB(43,43,43)
    Row.Parent = Content
    Instance.new("UICorner",Row).CornerRadius = UDim.new(0,7)

    local Label = Instance.new("TextLabel")
    Label.Size = UDim2.new(1,-90,1,0)
    Label.Position = UDim2.fromOffset(12,0)
    Label.BackgroundTransparency = 1
    Label.Text = name
    Label.TextColor3 = Color3.new(1,1,1)
    Label.Font = Enum.Font.Gotham
    Label.TextSize = 13
    Label.TextXAlignment = Enum.TextXAlignment.Left
    Label.Parent = Row

    local Button = Instance.new("TextButton")
    Button.Size = UDim2.fromOffset(60,27)
    Button.Position = UDim2.new(1,-70,0.5,-13)
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 12
    Button.Parent = Row
    Instance.new("UICorner",Button).CornerRadius = UDim.new(0,6)

    local enabled = default == true

    local function Update()
        Button.Text = enabled and "ON" or "OFF"
        Button.BackgroundColor3 = enabled
            and Color3.fromRGB(190,25,48)
            or Color3.fromRGB(65,65,65)
        Button.TextColor3 = Color3.new(1,1,1)
    end

    Button.MouseButton1Click:Connect(function()
        enabled = not enabled
        Update()
        Toggles[name] = enabled
    end)

    Toggles[name] = enabled
    Update()
end

local function OpenCategory(category)
    ClearContent()

    local Heading = Instance.new("TextLabel")
    Heading.Size = UDim2.new(1,-5,0,35)
    Heading.BackgroundTransparency = 1
    Heading.Text = "  "..category
    Heading.TextColor3 = Color3.fromRGB(255,55,75)
    Heading.Font = Enum.Font.GothamBold
    Heading.TextSize = 17
    Heading.TextXAlignment = Enum.TextXAlignment.Left
    Heading.Parent = Content

    if category == "FRUIT" then
        for _,skill in ipairs({"Z","X","C","V","F"}) do
            AddToggle("Fruit Skill "..skill,false)
        end

    elseif category == "GUN" then
        AddToggle("Gun Auto M1 Silent",false)
        for _,skill in ipairs({"Z","X","C","V","F"}) do
            AddToggle("Gun Skill "..skill,false)
        end

    elseif category == "FIGHTING STYLE" then
        AddToggle("Fighting Style Auto M1",false)
        for _,skill in ipairs({"Z","X","C","V","F"}) do
            AddToggle("Fighting Style "..skill,false)
        end

    elseif category == "SWORD" then
        AddToggle("Sword Auto M1",false)
        for _,skill in ipairs({"Z","X","C","V","F"}) do
            AddToggle("Sword Skill "..skill,false)
        end

    elseif category == "AUTO BOUNTY" then
        AddToggle("Auto Bounty All Players",false)
        AddToggle("Auto Skill",false)
        AddToggle("Auto M1",false)

    elseif category == "TWIN PLAYER" then
        AddToggle("Twin Player",false)
        AddToggle("Prioritize Low HP",true)

    elseif category == "SETTINGS" then
        AddToggle("Show Notifications",true)
    end
end

for _,category in ipairs(Categories) do
    local Button = Instance.new("TextButton")
    Button.Size = UDim2.new(1,-12,0,34)
    Button.BackgroundColor3 = Color3.fromRGB(45,45,45)
    Button.Text = category
    Button.TextColor3 = Color3.new(1,1,1)
    Button.Font = Enum.Font.GothamBold
    Button.TextSize = 11
    Button.Parent = Sidebar
    Instance.new("UICorner",Button).CornerRadius = UDim.new(0,6)

    Button.MouseButton1Click:Connect(function()
        OpenCategory(category)
    end)
end

-- Minimize / Restore
local Restore = Instance.new("TextButton")
Restore.Size = UDim2.fromOffset(55,55)
Restore.Position = UDim2.new(0,15,0.5,-27)
Restore.BackgroundColor3 = Color3.fromRGB(150,20,40)
Restore.Text = "♈"
Restore.TextColor3 = Color3.new(1,1,1)
Restore.Font = Enum.Font.GothamBold
Restore.TextSize = 24
Restore.Visible = false
Restore.Parent = ScreenGui
Instance.new("UICorner",Restore).CornerRadius = UDim.new(1,0)

Minimize.MouseButton1Click:Connect(function()
    Main.Visible = false
    Restore.Visible = true
end)

Restore.MouseButton1Click:Connect(function()
    Main.Visible = true
    Restore.Visible = false
end)

Close.MouseButton1Click:Connect(function()
    ScreenGui:Destroy()
end)

-- Draggable window
local dragging = false
local dragStart, startPos

Header.InputBegan:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = true
        dragStart = input.Position
        startPos = Main.Position
    end
end)

UIS.InputChanged:Connect(function(input)
    if dragging and (input.UserInputType == Enum.UserInputType.MouseMovement
    or input.UserInputType == Enum.UserInputType.Touch) then
        local delta = input.Position - dragStart
        Main.Position = UDim2.new(
            startPos.X.Scale,
            startPos.X.Offset + delta.X,
            startPos.Y.Scale,
            startPos.Y.Offset + delta.Y
        )
    end
end)

UIS.InputEnded:Connect(function(input)
    if input.UserInputType == Enum.UserInputType.MouseButton1
    or input.UserInputType == Enum.UserInputType.Touch then
        dragging = false
    end
end)

OpenCategory("FRUIT")

print("Aries Hub Loaded!")
