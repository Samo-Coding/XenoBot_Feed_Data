
Normal_Weapon    = "Arcane Staff"
Special_Weapon   = "Fire Sword"
Special_Monsters = {"Ghost"}

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

Module("Weapon Changer", function(self)
	local c = Creature(Self.TargetID())
	local useSpecial = c and table.find(Special_Monsters, c:Name())

	if useSpecial and Self.Weapon().id ~= Special_Weapon
		then
		Self.Equip(Special_Weapon, "weapon")

		elseif not useSpecial and Self.Weapon().id ~= Normal_Weapon
			then
			Self.Equip(Normal_Weapon, "weapon")
		end
end)