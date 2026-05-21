local player = game.Players.LocalPlayer
local humanoid = (player.Character or player.CharacterAdded:Wait()):WaitForChild("Humanoid")

local gui = Instance.new("ScreenGui")
gui.Parent = player.PlayerGui
gui.ResetOnSpawn = false

local frame = Instance.new("Frame",gui)
frame.Size = UDim2.new(0,230,0,180)
frame.Position = UDim2.new(0.05,0,0.3,0)
frame.BackgroundColor3 = Color3.fromRGB(25,25,25)
frame.BorderSizePixel = 0
Instance.new("UICorner",frame).CornerRadius = UDim.new(0,15)

local title = Instance.new("TextLabel",frame)
title.Size = UDim2.new(1,0,0,35)
title.BackgroundTransparency = 1
title.Text = "⚡ MOBILE MENU ⚡"
title.TextScaled = true
title.TextColor3 = Color3.new(1,1,1)

local speed = Instance.new("TextButton",frame)
speed.Size = UDim2.new(0.85,0,0,40)
speed.Position = UDim2.new(0.075,0,0.30,0)
speed.Text = "Speed 50"
speed.TextScaled = true
speed.BackgroundColor3 = Color3.fromRGB(0,170,255)
Instance.new("UICorner",speed)

local jump = Instance.new("TextButton",frame)
jump.Size = UDim2.new(0.85,0,0,40)
jump.Position = UDim2.new(0.075,0,0.60,0)
jump.Text = "Jump 100"
jump.TextScaled = true
jump.BackgroundColor3 = Color3.fromRGB(0,255,120)
Instance.new("UICorner",jump)

local mini = Instance.new("TextButton",frame)
mini.Size = UDim2.new(0,35,0,35)
mini.Position = UDim2.new(1,-40,0,0)
mini.Text = "-"
mini.TextScaled = true
mini.BackgroundColor3 = Color3.fromRGB(255,70,70)
Instance.new("UICorner",mini)

local open = Instance.new("TextButton",gui)
open.Size = UDim2.new(0,60,0,60)
open.Position = UDim2.new(0.03,0,0.3,0)
open.Text = "☰"
open.TextScaled = true
open.Visible = false
open.BackgroundColor3 = Color3.fromRGB(40,40,40)
Instance.new("UICorner",open)

speed.MouseButton1Click:Connect(function()
	humanoid.WalkSpeed = 50
end)

jump.MouseButton1Click:Connect(function()
	humanoid.JumpPower = 100
end)

mini.MouseButton1Click:Connect(function()
	frame.Visible = false
	open.Visible = true
end)

open.MouseButton1Click:Connect(function()
	frame.Visible = true
	open.Visible = false
end)
