local ReplicatedStorage = game:GetService("ReplicatedStorage")
local Falha = ReplicatedStorage:WaitForChild("Falha")
local Sucesso = ReplicatedStorage:WaitForChild("Sucesso")


local player = game.Players.LocalPlayer
local playerGui = player:WaitForChild("PlayerGui")

Falha.OnClientEvent:Connect(function(msg)
	
	local gui = Instance.new("ScreenGui")
	gui.Parent = playerGui

	
	local msgLabel = Instance.new("TextLabel")
	msgLabel.Size = UDim2.new(0.5, 0, 0.1, 0)
	msgLabel.Position = UDim2.new(0.25, 0, 0.45, 0)
	msgLabel.BackgroundColor3 = Color3.fromRGB(0, 0, 0)
	msgLabel.BackgroundTransparency = 0.3
	msgLabel.TextColor3 = Color3.fromRGB(255, 255, 255)
	msgLabel.TextScaled = true
	msgLabel.Text = msg
	msgLabel.Parent = gui

	
	task.delay(3, function()
		gui:Destroy()
	end)
end)

-- Detalhe importante que achei pertinente adicionar... existem diversas formas de fazer esse alerta porém acredito esse seja o método mais eficaz de evidenciar ao player que precisa de moedas

Sucesso.OnClientEvent:Connect(function(msg)
	game.StarterGui:SetCore("SendNotification", {
		Title = "Aviso";
		Text = msg;
		Duration = 3;
	})
end)

-- Acredito que a mensagem de sucesso ainda é válida, porém não há necessidade de ser tão chamativa