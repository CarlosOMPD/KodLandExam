-- LocalScript dentro do Tool
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local ItemActivated = ReplicatedStorage:WaitForChild("ItemActivated")
local Tool = script.Parent
local Debounce = false

Tool.Activated:Connect(function()
	if Debounce then return end
	Debounce = true

	ItemActivated:FireServer(Tool.Name)

	-- cooldown do ShopItems
	local ShopItems = require(ReplicatedStorage:WaitForChild("ShopItems"))
	local cd = 3
	for _, v in ipairs(ShopItems.Items) do
		if v.Name == Tool.Name then
			cd = v.Cooldown or 3
			break
		end
	end

	task.delay(cd, function()
		Debounce = false
	end)
end)
