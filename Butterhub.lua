local Players = game:GetService(“Players”)
local LocalPlayer = Players.LocalPlayer
local TweenService = game:GetService(“TweenService”)

local gui = Instance.new(“ScreenGui”)
gui.Name = “ButterHub”
gui.ResetOnSpawn = false
gui.ZIndexBehavior = Enum.ZIndexBehavior.Sibling

local ok, err = pcall(function()
gui.Parent = game:GetService(“CoreGui”)
end)
if not ok then
gui.Parent = LocalPlayer.PlayerGui
end

local frame = Instance.new(“Frame”)
frame.Size = UDim2.new(0, 230, 0, 165)
frame.Position = UDim2.new(0.5, -115, 0.5, -82)
frame.BackgroundColor3 = Color3.fromRGB(255, 220, 80)
frame.BorderSizePixel = 0
frame.Active = true
frame.Draggable = true
frame.Parent = gui

local fc = Instance.new(“UICorner”)
fc.CornerRadius = UDim.new(0, 14)
fc.Parent = frame

local fs = Instance.new(“UIStroke”)
fs.Color = Color3.fromRGB(200, 155, 10)
fs.Thickness = 2.5
fs.Parent = frame

local shadow = Instance.new(“Frame”)
shadow.Size = UDim2.new(0, 238, 0, 173)
shadow.Position = UDim2.new(0.5, -122, 0.5, -89)
shadow.BackgroundColor3 = Color3.fromRGB(170, 120, 5)
shadow.BorderSizePixel = 0
shadow.ZIndex = 0
shadow.Parent = gui

local sc = Instance.new(“UICorner”)
sc.CornerRadius = UDim.new(0, 16)
sc.Parent = shadow

local topbar = Instance.new(“Frame”)
topbar.Size = UDim2.new(1, 0, 0, 46)
topbar.BackgroundColor3 = Color3.fromRGB(245, 190, 25)
topbar.BorderSizePixel = 0
topbar.ZIndex = 2
topbar.Parent = frame

local tc = Instance.new(“UICorner”)
tc.CornerRadius = UDim.new(0, 14)
tc.Parent = topbar

local tfix = Instance.new(“Frame”)
tfix.Size = UDim2.new(1, 0, 0, 14)
tfix.Position = UDim2.new(0, 0, 1, -14)
tfix.BackgroundColor3 = Color3.fromRGB(245, 190, 25)
tfix.BorderSizePixel = 0
tfix.ZIndex = 2
tfix.Parent = topbar

local title = Instance.new(“TextLabel”)
title.Size = UDim2.new(1, 0, 1, 0)
title.BackgroundTransparency = 1
title.Text = “🧈 Butter Hub”
title.TextColor3 = Color3.fromRGB(80, 45, 0)
title.TextScaled = true
title.Font = Enum.Font.GothamBold
title.ZIndex = 3
title.Parent = topbar

local sub = Instance.new(“TextLabel”)
sub.Size = UDim2.new(1, 0, 0, 20)
sub.Position = UDim2.new(0, 0, 0, 50)
sub.BackgroundTransparency = 1
sub.Text = “Fast Leaver  |  v2”
sub.TextColor3 = Color3.fromRGB(155, 105, 5)
sub.TextScaled = true
sub.Font = Enum.Font.Gotham
sub.ZIndex = 2
sub.Parent = frame

local divider = Instance.new(“Frame”)
divider.Size = UDim2.new(0, 195, 0, 2)
divider.Position = UDim2.new(0.5, -97, 0, 75)
divider.BackgroundColor3 = Color3.fromRGB(220, 168, 20)
divider.BorderSizePixel = 0
divider.ZIndex = 2
divider.Parent = frame

local dc = Instance.new(“UICorner”)
dc.CornerRadius = UDim.new(1, 0)
dc.Parent = divider

local btn = Instance.new(“TextButton”)
btn.Size = UDim2.new(0, 185, 0, 52)
btn.Position = UDim2.new(0.5, -92, 0, 88)
btn.BackgroundColor3 = Color3.fromRGB(215, 150, 5)
btn.BorderSizePixel = 0
btn.Text = “⚡ LEAVE FAST”
btn.TextColor3 = Color3.fromRGB(60, 30, 0)
btn.TextScaled = true
btn.Font = Enum.Font.GothamBold
btn.ZIndex = 2
btn.Parent = frame

local bc = Instance.new(“UICorner”)
bc.CornerRadius = UDim.new(0, 10)
bc.Parent = btn

local bs = Instance.new(“UIStroke”)
bs.Color = Color3.fromRGB(160, 110, 0)
bs.Thickness = 2
bs.Parent = btn

btn.MouseEnter:Connect(function()
TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(255, 200, 35)}):Play()
end)

btn.MouseLeave:Connect(function()
TweenService:Create(btn, TweenInfo.new(0.15), {BackgroundColor3 = Color3.fromRGB(215, 150, 5)}):Play()
end)

btn.MouseButton1Click:Connect(function()
btn.Text = “Leaving… 👋”
TweenService:Create(btn, TweenInfo.new(0.1), {BackgroundColor3 = Color3.fromRGB(255, 220, 60)}):Play()
task.wait(0.1)
Players.LocalPlayer:Kick(“Thanks for using Butter Hub!”)
end)
