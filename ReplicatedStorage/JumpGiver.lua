-- JumpGiver (LocalScript dentro do Tool)
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ItemActivated = ReplicatedStorage:WaitForChild("ItemActivated")
local ShopItems = require(ReplicatedStorage:WaitForChild("ShopItems"))

local Tool = script.Parent
local Player = game.Players.LocalPlayer

local Debounce = false
local Item = nil

-- encontra os dados do item correspondente ao Tool
for _, v in pairs(ShopItems.Items) do
	if v.Name == Tool.Name then
		Item = v
		break
	end
end

Tool.Activated:Connect(function()
	if not Item then return end
	if Debounce then return end
	Debounce = true

	-- avisa o servidor que esse item foi ativado
	ItemActivated:FireServer(Item.Name)

	-- espera o cooldown definido no ShopItems
	task.wait(Item.Cooldown or 3)

	Debounce = false
end)

