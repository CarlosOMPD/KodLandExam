local Coin = script.Parent

if Coin.Transparency == 0 then
	repeat 
		Coin.CFrame = Coin.CFrame*CFrame.Angles(0,math.rad(6),0)
		wait(0.1)
	until false
end

--[[O código visa fazer a moeda rotacionar em todo do seu próprio eixo trazendo assim um dinamismo
 ao jogo , além disso é importante que a moeda apenas rotacione quando ela está visível ao player,
 pois do contrário haverá código rodando em vão]]

