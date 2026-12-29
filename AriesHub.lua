-- ARIES HUB PREMIUM
-- Divine Fruit | Delta

local Players = game:GetService("Players")
local Player = Players.LocalPlayer

local ScreenGui = Instance.new("ScreenGui")
ScreenGui.Name = "AriesHub"
ScreenGui.Parent = game:GetService("CoreGui")

local Main = Instance.new("Frame")
Main.Size = UDim2.new(0,300,0,220)
Main.Position = UDim2.new(0.5,-150,0.5,-110)
Main.BackgroundColor3 = Color3.fromRGB(15,15,20)
Main.Parent = ScreenGui

Instance.new("UICorner",Main).CornerRadius = UDim.new(0,12)

local Stroke = Instance.new("UIStroke",Main)
Stroke.Color = Color3.fromRGB(212,175,55)
Stroke.Thickness = 2

local Title = Instance.new("TextLabel",Main)
Title.Size = UDim2.new(1,0,0,45)
Title.BackgroundTransparency = 1
Title.Text = "♛ ARIES HUB"
Title.TextColor3 = Color3.fromRGB(255,215,100)
Title.TextSize = 24
Title.Font = Enum.Font.GothamBold

local Status = Instance.new("TextLabel",Main)
Status.Position = UDim2.new(0,10,0,55)
Status.Size = UDim2.new(1,-20,0,30)
Status.BackgroundTransparency = 1
Status.Text = "Twin Player: OFF"
Status.TextColor3 = Color3.new(1,1,1)
Status.TextSize = 14

local Button = Instance.new("TextButton",Main)
Button.Position = UDim2.new(0,20,0,100)
Button.Size = UDim2.new(1,-40,0,45)
Button.BackgroundColor3 = Color3.fromRGB(180,135,35)
Button.Text = "ENABLE TWIN PLAYER"
Button.TextColor3 = Color3.new(1,1,1)
Button.Font = Enum.Font.GothamBold

Instance.new("UICorner",Button).CornerRadius = UDim.new(0,8)

local enabled = false

Button.MouseButton1Click:Connect(function()
    enabled = not enabled
    Status.Text = enabled and "Twin Player: ON" or "Twin Player: OFF"
    Button.Text = enabled and "DISABLE TWIN PLAYER" or "ENABLE TWIN PLAYER"
end)

print("ARIES HUB LOADED")
