local StatsDisplayGui = script.Parent

local JumpFrame = StatsDisplayGui.DisplayFrame.JumpFrame
local JumpLabel = JumpFrame.Frame.TextLabel

local LevelFrame = StatsDisplayGui.DisplayFrame.LevelFrame
local LevelLabel = LevelFrame.Level.TextLabel
local ExperianceBar = LevelFrame.Frame.BarFrame.Bar

local Player = game.Players.LocalPlayer
local Leaderstats = Player:WaitForChild("leaderstats")
local Jump = Player:WaitForChild("JumpPower")
local Level = Leaderstats:WaitForChild("Level")
local PlayerValues = Player:WaitForChild("PlayerValues")
local Experiance = PlayerValues:WaitForChild("Experiance")

-- Atualiza JumpLabel e sincroniza Humanoid
local function UpdateJump()
	local humanoid = Player.Character and Player.Character:FindFirstChild("Humanoid")
	if humanoid then
		if humanoid.JumpPower ~= Jump.Value then
			humanoid.JumpPower = Jump.Value
		end
		JumpLabel.Text = tostring(math.floor(humanoid.JumpPower))
	else
		JumpLabel.Text = tostring(Jump.Value)
	end
end

-- Evita múltiplos cliques na compra
local PurchaseDebounce = false

-- Atualiza JumpLabel quando Jump.Value mudar
Jump.Changed:Connect(UpdateJump)
JumpLabel.Text = tostring(Jump.Value)

-- Atualiza quando Character for carregado
local function SetupCharacter(char)
	local humanoid = char:WaitForChild("Humanoid")

	-- Sincroniza Humanoid com JumpPower do Leaderstats
	humanoid:GetPropertyChangedSignal("JumpPower"):Connect(function()
		if humanoid.JumpPower ~= Jump.Value then
			Jump.Value = humanoid.JumpPower
		end
		UpdateJump()
	end)

	-- Atualiza barra de jump imediatamente
	UpdateJump()
end

Player.CharacterAdded:Connect(SetupCharacter)
if Player.Character then
	SetupCharacter(Player.Character)
end

-- Sistema de Level + XP
local ExperianceRequired = 10

local function UpdateLevelBar()
	while Experiance.Value >= ExperianceRequired do
		Experiance.Value = Experiance.Value - ExperianceRequired
		Level.Value = Level.Value + 1
		ExperianceRequired = math.round(ExperianceRequired * 1.5)
	end
	local BarPercentage = Experiance.Value / ExperianceRequired
	ExperianceBar.Size = UDim2.new(BarPercentage,0,1,0)
end

Level.Changed:Connect(function()
	LevelLabel.Text = tostring(Level.Value)
	ExperianceRequired = math.round(ExperianceRequired * 1.5)
end)
LevelLabel.Text = tostring(Level.Value)

Experiance.Changed:Connect(UpdateLevelBar)
UpdateLevelBar()
