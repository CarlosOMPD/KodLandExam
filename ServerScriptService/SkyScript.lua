local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Lighting = game:GetService("Lighting")
local Players = game:GetService("Players")
local Workspace = game:GetService("Workspace")

local SkysFolder = ReplicatedStorage:WaitForChild("Skys")

-- Função para trocar sky
local function setSky(skyName)
	local oldSky = Lighting:FindFirstChildOfClass("Sky")
	if oldSky then oldSky:Destroy() end

	local newSky = SkysFolder:FindFirstChild(skyName)
	if newSky then newSky:Clone().Parent = Lighting end
end

-- Estado de ilha de cada player
local playerIslands = {}
local debouncePlayers = {}

-- Mapas das ilhas e skys
local islandSkys = {
	["Doce"] = "SkyDoce",
	["Terra"] = "SkyTerra"
}

-- Função para processar portal
local function processPortal(player, portalName)
	debouncePlayers[player.UserId] = debouncePlayers[player.UserId] or false
	if debouncePlayers[player.UserId] then return end
	debouncePlayers[player.UserId] = true

	-- Alterna ilha
	local currentIsland = playerIslands[player.UserId]
	if currentIsland == "Doce" then
		playerIslands[player.UserId] = "Terra"
	elseif currentIsland == "Terra" then
		playerIslands[player.UserId] = "Doce"
	end

	-- Troca sky de acordo com a nova ilha
	setSky(islandSkys[playerIslands[player.UserId]])

	-- Reset debounce
	task.delay(1, function()
		debouncePlayers[player.UserId] = false
	end)
end

-- Conecta portais
for _, part in ipairs(Workspace:GetDescendants()) do
	if part:IsA("BasePart") and part.Name:find("Portal") then
		part.Touched:Connect(function(hit)
			local player = Players:GetPlayerFromCharacter(hit.Parent)
			if player then
				processPortal(player, part.Name)
			end
		end)
	end
end

-- Pontos de sky fixos (não portais)
local fixedSkyMap = {
	["SkyPoint1"] = "SkyDoce",
	["SkyPoint2"] = "SkyHalloween",
	["SkyPoint3"] = "SkyTerra"
}
for partName, skyName in pairs(fixedSkyMap) do
	for _, part in ipairs(Workspace:GetDescendants()) do
		if part.Name == partName and part:IsA("BasePart") then
			part.Touched:Connect(function(hit)
				local player = Players:GetPlayerFromCharacter(hit.Parent)
				if player then
					debouncePlayers[player.UserId] = debouncePlayers[player.UserId] or false
					if debouncePlayers[player.UserId] then return end
					debouncePlayers[player.UserId] = true
					setSky(skyName)
					task.delay(1, function()
						debouncePlayers[player.UserId] = false
					end)
				end
			end)
		end
	end
end

-- Tratar respawn do player (sempre spawn na ilha Doce)
Players.PlayerAdded:Connect(function(player)
	playerIslands[player.UserId] = "Doce" -- ilha inicial

	player.CharacterAdded:Connect(function(character)
		-- Resetar ilha e sky para Doce no respawn
		playerIslands[player.UserId] = "Doce"
		setSky(islandSkys["Doce"])
	end)
end)

Players.PlayerRemoving:Connect(function(player)
	playerIslands[player.UserId] = nil
	debouncePlayers[player.UserId] = nil
end)

-- Reutilizei uma técnica que usei no meu primeiro Obbey Game para descobrir em que estágio o player está para mudar a exibição do estágio na tela,nesse contexto essa técnica é usa para mudar o Skybox.
-- A técnica consiste em colocar Parts com Transparency = 1 e com CanCollide = false no mapa , é importante que CanTouch = true , do contrário haverá problemas em utilizar essa técnica, visto que usamos o evento .Touched para disparar alguma mudança no jogo sem que o player perceba.
-- Utilizei auxílio de IA para poupar tempo codificando esse Script, entretanto esse script evidencia mais que conhecimento de código, evidencia conhecimento em engenharia de jogos.

