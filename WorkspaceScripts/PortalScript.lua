local portal1 = game.Workspace.Portal1
local portal2 = game.Workspace.Portal2

local portal1Debounce = false
local portal2Debounce = false



portal1.Touched:Connect(function(Hit)
	if Hit.Parent:FindFirstChild("Humanoid") and not portal1Debounce then
		portal1Debounce = true
		game.Players:GetPlayerFromCharacter(Hit.Parent).Character.HumanoidRootPart.Position = portal2.Position + Vector3.new(6,0,0)
		wait(1) 
		portal1Debounce = false
	end
end)

portal2.Touched:Connect(function(Hit)
	if Hit.Parent:FindFirstChild("Humanoid") and not portal2Debounce then
		portal2Debounce = true
		game.Players:GetPlayerFromCharacter(Hit.Parent).Character.HumanoidRootPart.Position = portal1.Position + Vector3.new(6,0,0)
		wait(1)
		portal2Debounce = false
	end
end)

-- Reutilizei um código de um portal que eu tinha feito antes,não está 100% perfeito mas funciona