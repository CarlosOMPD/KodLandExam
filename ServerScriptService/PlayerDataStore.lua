local Players = game:GetService("Players")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")

local playerData = DataStoreService:GetDataStore("PlayerData_v9")

-- SALVA dados do player
local function saveData(player)
	local ok, err = pcall(function()
		local coins = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins") and player.leaderstats.Coins.Value or 0
		local level = player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Level") and player.leaderstats.Level.Value or 1
		local jp = player:FindFirstChild("JumpPower") and player.JumpPower.Value or 50
		local exp = player:FindFirstChild("PlayerValues") and player.PlayerValues:FindFirstChild("Experiance") and player.PlayerValues.Experiance.Value or 0

		-- SALVA ITENS
		local items = {}
		if player:FindFirstChild("Inventory") then
			for _, item in pairs(player.Inventory:GetChildren()) do
				items[item.Name] = item.Value -- assume que cada item é um IntValue com quantidade
			end
		end

		playerData:SetAsync("Player_"..player.UserId, {
			Coins = coins,
			JumpPower = jp,
			Level = level,
			Experiance = exp,
			Items = items
		})
	end)

	if not ok then
		warn("[PlayerDataStore] Erro ao salvar "..player.Name..": "..tostring(err))
	end
end

-- CARREGA dados do player
local function loadData(player)
	local ok, data = pcall(function()
		return playerData:GetAsync("Player_"..player.UserId)
	end)

	if not ok then
		warn("[PlayerDataStore] Falha ao carregar dados de "..player.Name..": "..tostring(data))
		return
	end

	if data then
		-- Coins
		if player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins") then
			player.leaderstats.Coins.Value = data.Coins or 0
		end

		-- Level
		if player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Level") then
			player.leaderstats.Level.Value = data.Level or 1
		end

		-- JumpPower
		if not player:FindFirstChild("JumpPower") then
			local jp = Instance.new("IntValue")
			jp.Name = "JumpPower"
			jp.Value = data.JumpPower or 50
			jp.Parent = player
		else
			player.JumpPower.Value = data.JumpPower or 50
		end

		-- Experiência
		if player:FindFirstChild("PlayerValues") and player.PlayerValues:FindFirstChild("Experiance") then
			player.PlayerValues.Experiance.Value = data.Experiance or 0
		end

		-- Itens
		if not player:FindFirstChild("Inventory") then
			local inv = Instance.new("Folder")
			inv.Name = "Inventory"
			inv.Parent = player
		end
		for name, qty in pairs(data.Items or {}) do
			local item = Instance.new("IntValue")
			item.Name = name
			item.Value = qty
			item.Parent = player.Inventory
		end
	end
end

-- Auto-save periódico (evita excesso de UpdateAsync)
local function setupAutoSave(player)
	-- Salva a cada 60 segundos
	spawn(function()
		while player.Parent do
			wait(60)
			saveData(player)
		end
	end)

	-- Salva quando Coins ou JumpPower mudarem
	if player:FindFirstChild("leaderstats") and player.leaderstats:FindFirstChild("Coins") then
		player.leaderstats.Coins.Changed:Connect(function() saveData(player) end)
	end
	if player:FindFirstChild("JumpPower") then
		player.JumpPower.Changed:Connect(function()
			saveData(player)
			if player.Character and player.Character:FindFirstChild("Humanoid") then
				local humanoid = player.Character.Humanoid
				humanoid.UseJumpPower = true
				humanoid.JumpPower = player.JumpPower.Value
			end
		end)
	end
end

-- PLAYER ADICIONADO
Players.PlayerAdded:Connect(function(player)
	player:WaitForChild("leaderstats", 10)
	if not player:FindFirstChild("JumpPower") then
		local jp = Instance.new("IntValue")
		jp.Name = "JumpPower"
		jp.Value = 50
		jp.Parent = player
	end
	if not player:FindFirstChild("PlayerValues") then
		local pv = Instance.new("Folder")
		pv.Name = "PlayerValues"
		pv.Parent = player
		local exp = Instance.new("IntValue")
		exp.Name = "Experiance"
		exp.Value = 0
		exp.Parent = pv
	end
	if not player:FindFirstChild("Inventory") then
		local inv = Instance.new("Folder")
		inv.Name = "Inventory"
		inv.Parent = player
	end

	loadData(player)
	setupAutoSave(player)

	player.CharacterAdded:Connect(function(char)
		local humanoid = char:WaitForChild("Humanoid")
		humanoid.UseJumpPower = true
		humanoid.JumpPower = player.JumpPower.Value
	end)
end)

-- PLAYER SAINDO
Players.PlayerRemoving:Connect(saveData)

-- SALVAMENTO AO FECHAR SERVIDOR
if RunService:IsServer() then
	pcall(function()
		game:BindToClose(function()
			for _, plr in pairs(Players:GetPlayers()) do
				pcall(saveData, plr)
			end
		end)
	end)
end
