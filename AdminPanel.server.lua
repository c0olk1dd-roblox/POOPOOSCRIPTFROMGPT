-- Simple admin panel server script
-- Place in ServerScriptService

local Players = game:GetService("Players")
local ReplicatedStorage = game:GetService("ReplicatedStorage")

local ADMINS = {
	UserIds = {
		-- 123456789, -- Recommended: add your UserId(s) here
	},
	Usernames = {
		"Adam_OnGuilded2",
	},
}

local function isAdmin(player)
	if table.find(ADMINS.UserIds, player.UserId) then
		return true
	end
	if table.find(ADMINS.Usernames, player.Name) then
		return true
	end
	return false
end

local function getOrCreate(name, className)
	local existing = ReplicatedStorage:FindFirstChild(name)
	if existing and existing:IsA(className) then
		return existing
	end
	if existing then
		existing:Destroy()
	end
	local instance = Instance.new(className)
	instance.Name = name
	instance.Parent = ReplicatedStorage
	return instance
end

local function findPlayerByName(name)
	if type(name) ~= "string" then
		return nil
	end
	local lower = string.lower(name)
	for _, player in ipairs(Players:GetPlayers()) do
		if string.lower(player.Name) == lower then
			return player
		end
	end
	return nil
end

local authFunction = getOrCreate("AdminPanelAuth", "RemoteFunction")
authFunction.OnServerInvoke = function(player)
	return isAdmin(player)
end

local actionEvent = getOrCreate("AdminPanelAction", "RemoteEvent")
actionEvent.OnServerEvent:Connect(function(player, action, targetName)
	if not isAdmin(player) then
		return
	end
	if type(action) ~= "string" then
		return
	end

	local target = findPlayerByName(targetName)
	if not target then
		return
	end

	if action == "Kick" then
		target:Kick("Kicked by admin.")
		return
	end

	if action == "Respawn" then
		target:LoadCharacter()
		return
	end

	local adminChar = player.Character
	local targetChar = target.Character
	if not adminChar or not targetChar then
		return
	end

	local adminRoot = adminChar:FindFirstChild("HumanoidRootPart")
	local targetRoot = targetChar:FindFirstChild("HumanoidRootPart")
	if not adminRoot or not targetRoot then
		return
	end

	if action == "Bring" then
		targetRoot.CFrame = adminRoot.CFrame * CFrame.new(0, 0, -3)
		return
	end

	if action == "TeleportTo" then
		adminRoot.CFrame = targetRoot.CFrame * CFrame.new(0, 0, -3)
		return
	end
end)

Players.PlayerAdded:Connect(function(player)
	if isAdmin(player) then
		print("Admin joined:", player.Name)
	end
end)
