-- ItemPurchased (único no servidor)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ItemPurchased = ReplicatedStorage:WaitForChild("ItemPurchased")
local ShopItems = require(ReplicatedStorage:WaitForChild("ShopItems"))

local function FindItemByName(name)
	for _, v in ipairs(ShopItems.Items) do
		if v.Name == name then
			return v
		end
	end
	return nil
end

ItemPurchased.OnServerEvent:Connect(function(player, itemName)
	local itemData = FindItemByName(itemName)
	if not itemData then
		warn("Item não encontrado:", itemName)
		return
	end

	-- Clona o Tool para o Backpack
	local tool = itemData.Tool:Clone()
	tool.Parent = player.Backpack
end)
