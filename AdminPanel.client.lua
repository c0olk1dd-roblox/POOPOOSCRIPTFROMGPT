-- Simple admin panel client script
-- Place in StarterPlayerScripts

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local UserInputService = game:GetService("UserInputService")

local authFunction = ReplicatedStorage:WaitForChild("AdminPanelAuth")
local actionEvent = ReplicatedStorage:WaitForChild("AdminPanelAction")

local ok, isAdmin = pcall(function()
	return authFunction:InvokeServer()
end)

if not ok or not isAdmin then
	return
end

local player = Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

local screenGui = Instance.new("ScreenGui")
screenGui.Name = "AdminPanelGui"
screenGui.ResetOnSpawn = false
screenGui.Parent = playerGui

local frame = Instance.new("Frame")
frame.Name = "Panel"
frame.Size = UDim2.new(0, 320, 0, 220)
frame.Position = UDim2.new(0, 20, 0.5, -110)
frame.BackgroundColor3 = Color3.fromRGB(30, 30, 30)
frame.BorderSizePixel = 0
frame.Parent = screenGui

local title = Instance.new("TextLabel")
title.Size = UDim2.new(1, 0, 0, 32)
title.BackgroundColor3 = Color3.fromRGB(20, 20, 20)
title.BorderSizePixel = 0
title.Text = "Admin Panel"
title.TextColor3 = Color3.fromRGB(235, 235, 235)
title.Font = Enum.Font.GothamBold
title.TextSize = 16
title.Parent = frame

local targetLabel = Instance.new("TextLabel")
targetLabel.Size = UDim2.new(0, 120, 0, 28)
targetLabel.Position = UDim2.new(0, 12, 0, 44)
targetLabel.BackgroundTransparency = 1
targetLabel.Text = "Target Name"
targetLabel.TextColor3 = Color3.fromRGB(200, 200, 200)
targetLabel.Font = Enum.Font.Gotham
targetLabel.TextSize = 14
targetLabel.TextXAlignment = Enum.TextXAlignment.Left
targetLabel.Parent = frame

local targetBox = Instance.new("TextBox")
targetBox.Size = UDim2.new(0, 180, 0, 28)
targetBox.Position = UDim2.new(0, 120, 0, 44)
targetBox.BackgroundColor3 = Color3.fromRGB(45, 45, 45)
targetBox.BorderSizePixel = 0
targetBox.TextColor3 = Color3.fromRGB(235, 235, 235)
targetBox.Text = ""
targetBox.PlaceholderText = "Player name"
targetBox.Font = Enum.Font.Gotham
targetBox.TextSize = 14
targetBox.ClearTextOnFocus = false
targetBox.Parent = frame

local status = Instance.new("TextLabel")
status.Size = UDim2.new(1, -24, 0, 22)
status.Position = UDim2.new(0, 12, 0, 78)
status.BackgroundTransparency = 1
status.Text = ""
status.TextColor3 = Color3.fromRGB(160, 160, 160)
status.Font = Enum.Font.Gotham
status.TextSize = 12
status.TextXAlignment = Enum.TextXAlignment.Left
status.Parent = frame

local function makeButton(text, x, y)
	local button = Instance.new("TextButton")
	button.Size = UDim2.new(0, 140, 0, 32)
	button.Position = UDim2.new(0, x, 0, y)
	button.BackgroundColor3 = Color3.fromRGB(60, 60, 60)
	button.BorderSizePixel = 0
	button.Text = text
	button.TextColor3 = Color3.fromRGB(235, 235, 235)
	button.Font = Enum.Font.GothamSemibold
	button.TextSize = 14
	button.Parent = frame
	return button
end

local kickButton = makeButton("Kick", 12, 112)
local respawnButton = makeButton("Respawn", 168, 112)
local bringButton = makeButton("Bring", 12, 152)
local teleportButton = makeButton("Teleport To", 168, 152)

local function sendAction(action)
	local target = targetBox.Text
	if target == nil or target == "" then
		status.Text = "Enter a player name first."
		return
	end
	status.Text = "Sent: " .. action .. " -> " .. target
	actionEvent:FireServer(action, target)
end

kickButton.MouseButton1Click:Connect(function()
	sendAction("Kick")
end)

respawnButton.MouseButton1Click:Connect(function()
	sendAction("Respawn")
end)

bringButton.MouseButton1Click:Connect(function()
	sendAction("Bring")
end)

teleportButton.MouseButton1Click:Connect(function()
	sendAction("TeleportTo")
end)

local panelVisible = true
UserInputService.InputBegan:Connect(function(input, gameProcessed)
	if gameProcessed then
		return
	end
	if input.KeyCode == Enum.KeyCode.RightShift then
		panelVisible = not panelVisible
		frame.Visible = panelVisible
	end
end)
