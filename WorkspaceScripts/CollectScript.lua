local player = game:GetService("Players")
local coin = script.Parent -- Path to coin

local used = false

function giveCoin(part)
	if part.Parent:FindFirstChild("Humanoid") == nil or used == true then
		return print("Vazio") -- Checar se a colisão está sendo feita corretamente
	end
	print("Cheio") -- Checar se a colisão está sendo feita corretamente
	used = true
	local player = player:GetPlayerFromCharacter(part.Parent)
	player.leaderstats.Coins.Value = player.leaderstats.Coins.Value + 1 -- Antes era Money o que estava errado pois não existe essa instância no leaderstats e sim Coins, o que gerou um erro e devida a natureza síncrona da linguagem lua todo o resto de código após esse erro foi ignorado

	local exp = player:FindFirstChild("PlayerValues") and player.PlayerValues:FindFirstChild("Experiance")
	if exp then
		exp.Value = exp.Value + 0.5
	end  -- Sistema de experiência

	coin.Transparency = 1
	coin.Decal.Transparency = 1
	coin.Position = coin.Position + math.random(-1,1)*Vector3.new(math.random(-40,40),0,math.random(-40,40))
	-- Código para fazer a moeda sumir e reaparecer em lugares aleatórios ou continuar no mesmo canto, dessa forma o jogador é desafiado a passear pelo mapa para pegar a moeda
	script.Disabled = true
	wait(math.random (20,30))
	coin.Transparency = 0
	coin.Decal.Transparency = 0
	script.Disabled = false
end

coin.Touched:Connect(giveCoin)
