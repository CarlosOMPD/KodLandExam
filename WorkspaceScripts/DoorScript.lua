local TweenService = game:GetService("TweenService")

local Portas = script.Parent
local Porta1 = Portas.Porta1
local Porta2 = Portas.Porta2

local Debounce = false
local TweenInfoOpen = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)
local TweenInfoClose = TweenInfo.new(1, Enum.EasingStyle.Linear, Enum.EasingDirection.Out)


local Offset = 3  


local Porta1Closed = Porta1.CFrame
local Porta2Closed = Porta2.CFrame


local Porta1Open = Porta1Closed * CFrame.new(Offset, 0, 0)
local Porta2Open = Porta2Closed * CFrame.new(-Offset, 0, 0)

function AbrirPortas()
	if Debounce then return end
	Debounce = true

	local tween1 = TweenService:Create(Porta1, TweenInfoOpen, {CFrame = Porta1Open})
	local tween2 = TweenService:Create(Porta2, TweenInfoOpen, {CFrame = Porta2Open})
	tween1:Play()
	tween2:Play()

	tween2.Completed:Wait()

	-- Espera um pouco e fecha
	task.wait(3)
	local close1 = TweenService:Create(Porta1, TweenInfoClose, {CFrame = Porta1Closed})
	local close2 = TweenService:Create(Porta2, TweenInfoClose, {CFrame = Porta2Closed})
	close1:Play()
	close2:Play()
	close2.Completed:Wait()

	Debounce = false
end

Porta1.Touched:Connect(function(Hit)
	if Hit.Parent:FindFirstChild("Humanoid") then
		AbrirPortas()
	end
end)

Porta2.Touched:Connect(function(Hit)
	if Hit.Parent:FindFirstChild("Humanoid") then
		AbrirPortas()
	end
end)

-- Infelizmente não conseguir fazer que a porta abrisse por rotação (me cansei demais tentando)... então o jeito foi fazer por translação, devido a cansaço e por otimização de tempo confesso que utilizei um pouco de consulta para agilizar a implementação desse mecanismo
--[[ A parte mais difícil de fazer a porta abrir por rotação não é o código mas sim a composição dos elementos internos do roblox que cuidam da física entre objetos : weldconstraint,hingeconstraint,attachments... 
código autoral de menção que fiz para a rotação da porta:
local Portas = script.Parent 
local Porta1 = Portas.Porta1
local Porta2 = Portas.Porta2
local Frente1 = Porta1.Frente1 (alça da frente da porta que tinha antes)
local Frente2 = Porta2.Frente2 (alça da frente da porta que tinha antes)
local Costas1 = Porta1.Costas1 (alça de trás da porta que tinha antes)
local Costas2 = Porta2.Costas2 (alça de trás da porta que tinha antes)

function AtivarPortaPelaFrente(Porta) 
	Porta.CFrame=Porta.CFrame*CFrame.Angles(0,math.rad(90),0)
	wait(3)
	Porta.CFrame=Porta.CFrame*CFrame.Angles(0,math.rad(-90),0)
end

function AtivarPortaPorTras(Porta) 
	Porta.CFrame=Porta.CFrame*CFrame.Angles(0,math.rad(-90),0)
	wait(3)
	Porta.CFrame=Porta.CFrame*CFrame.Angles(0,math.rad(90),0)
end

Frente1.Touched:Connect(function(Hit)
	if Hit.Parent:FindFirstChild("Humanoid") then
		AtivarPortaPelaFrente(Porta1)
	end
end)

Frente2.Touched:Connect(function(Hit)
	if Hit.Parent:FindFirstChild("Humanoid") then
		AtivarPortaPelaFrente(Porta2)
	end
end)

Costas1.Touched:Connect(function(Hit)
	if Hit.Parent:FindFirstChild("Humanoid") then
		AtivarPortaPorTras(Porta1)
	end
end)

Costas2.Touched:Connect(function(Hit)
	if Hit.Parent:FindFirstChild("Humanoid") then
		AtivarPortaPorTras(Porta2)
	end
end)  

]]