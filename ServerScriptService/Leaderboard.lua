game.Players.PlayerAdded:Connect(function(plr)
	local folder = Instance.new("Folder")
	folder.Name = "leaderstats"
	folder.Parent = plr

	local coins = Instance.new("IntValue")
	coins.Name = "Coins"
	coins.Value = 0
	coins.Parent = folder

	-- ?? Novo: Level
	local level = Instance.new("IntValue")
	level.Name = "Level"
	level.Value = 1
	level.Parent = folder

	-- ?? Criar pasta separada para valores extras (Experiência)
	local playerValues = Instance.new("Folder")
	playerValues.Name = "PlayerValues"
	playerValues.Parent = plr

	local exp = Instance.new("IntValue")
	exp.Name = "Experiance"
	exp.Value = 0
	exp.Parent = playerValues
end)
