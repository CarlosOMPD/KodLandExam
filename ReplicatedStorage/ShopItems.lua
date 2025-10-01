local module = {
	["Items"]= {
		[1] = {
			["Tool"] = game:GetService("ReplicatedStorage").Items["Gun"],
			["Name"] = "Gun",
			["JumpPower"] = 5,
			["Cooldown"] = 3,
			["Cost"] = 10
		},
		[2] = {
			["Tool"] = game:GetService("ReplicatedStorage").Items["Sword"],
			["Name"] = "Sword",
			["JumpPower"] = 15,
			["Cooldown"] = 2,
			["Cost"] = 30
		},
		[3] = {
			["Tool"] = game:GetService("ReplicatedStorage").Items["Flashlight"],
			["Name"] = "Flashlight",
			["JumpPower"] = 25,
			["Cooldown"] = 5,
			["Cost"] = 50
		},
		[4] = {
			["Tool"] = game:GetService("ReplicatedStorage").Items["Escudo"],
			["Name"] = "Escudo",
			["JumpPower"] = 35,
			["Cooldown"] = 7,
			["Cost"] = 70
		}
	}
}

return module

