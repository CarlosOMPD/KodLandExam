local Clowd = script.Parent
local TweenService = game:GetService("TweenService")


local ClowdTweenInfo = TweenInfo.new(20, Enum.EasingStyle.Linear, Enum.EasingDirection.InOut)

local TweenProperties = {CFrame = CFrame.new(-1187.147, 159.212, -24.508)}

for i, v in pairs(Clowd:GetDescendants()) do
	if v:IsA("Part") then
		task.spawn(function()
			local startPos = v.CFrame
			while true do
				
				local Tween = TweenService:Create(v, ClowdTweenInfo, TweenProperties)
				Tween:Play()
				Tween.Completed:Wait()
				
				task.wait(3)

				local TweenBack = TweenService:Create(v, ClowdTweenInfo, {CFrame = startPos})
				TweenBack:Play()
				TweenBack.Completed:Wait()

				
				task.wait(3)
			end
		end)
	end
end

-- Reutilizei um elemento já existente no jogo para criar a ponte móvel utilizando TweenService, foi uma tarefa desafiadora,inclusive confesso que usei uma consulta para deixar no resultado desejável, mas em compensação aprendi novas funções do roblox studio que aliás são inúmeras!
-- Não consegui uma forma de fazer o player acompanhar a movimentação do clowd de forma natural, entretando consegui em teste fazer o player não cair, a estratégia foi aumentar o tempo da animação para que o movimento fosse mais fácil de ser acompanhado pelo player 