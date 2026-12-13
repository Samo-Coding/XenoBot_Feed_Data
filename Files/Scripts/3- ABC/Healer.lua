local healing = {
    {spell = "Exura Vita", percent = 70, mana = 160},
    {spell = "Exura Gran", percent = 90, mana = 70},
    {spell = "Exura",      percent = 98, mana = 20}
}

local hpPercent = 0

while true
	do
	hpPercent = (Self.Health() / Self.MaxHealth()) * 100
	for i = 1, #healing
		do
		if (hpPercent <= healing[i].percent)
			then

			if (getSelfSpellCooldown(healing[i].spell) == 0
				and Self.Mana() >= healing[i].mana)
			then
			Self.Say(healing[i].spell)
		end
	end
end
end