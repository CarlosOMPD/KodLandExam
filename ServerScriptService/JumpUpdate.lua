-- JumpUpdate (ServerScriptService)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ItemActivated = ReplicatedStorage:WaitForChild("ItemActivated")
local ShopItems = require(ReplicatedStorage:WaitForChild("ShopItems"))

-- Tabela para controlar cooldowns por jogador+item
local activeCooldowns = {}

local function FindItemByName(name)
	for _, v in ipairs(ShopItems.Items) do
		if v.Name == name then
			return v
		end
	end
	return nil
end

ItemActivated.OnServerEvent:Connect(function(player, itemName)
	local itemData = FindItemByName(itemName)
	if not itemData then return end

	-- cooldown por player+item
	local key = player.UserId .. "_" .. itemName
	if activeCooldowns[key] and tick() < activeCooldowns[key] then
		return -- ainda em cooldown
	end
	activeCooldowns[key] = tick() + (itemData.Cooldown or 3)

	-- aplica jump
	local jumpAmount = itemData.JumpPower or 0
	if jumpAmount > 0 then
		-- garante que exista a pasta PlayerValues
		local playerValues = player:FindFirstChild("PlayerValues")
		if not playerValues then
			playerValues = Instance.new("Folder")
			playerValues.Name = "PlayerValues"
			playerValues.Parent = player
		end

		local jumpStat = playerValues:FindFirstChild("JumpPower")
		if not jumpStat then
			jumpStat = Instance.new("IntValue")
			jumpStat.Name = "JumpPower"
			jumpStat.Value = 50 -- valor base caso não exista
			jumpStat.Parent = playerValues
		end

		-- adiciona jump temporário
		jumpStat.Value = jumpStat.Value + jumpAmount

		-- atualiza humanoid se existir
		if player.Character then
			local humanoid = player.Character:FindFirstChild("Humanoid")
			if humanoid then
				humanoid.JumpPower = jumpStat.Value
			end
		end
	end
end)
