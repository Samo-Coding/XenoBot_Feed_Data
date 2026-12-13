--------------------------------------------------------------------------------------------------------------------------|
Energy_R_ID = 3051   -- Energy Ring ID
Normal_R_ID = 3097   -- Dwarven Ring ID

--------------------------------------------------------------------------------------------------------------------------|
Equiper_HP  = 65     -- Equip Ring at % Health Percent.
Dequiper_HP = 95     -- UnEquip Ring and Replace with The Other Normal One.

--------------------------------------------------------------------------------------------------------------------------|
Creature = Creature.GetByID(Self.ID())

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

Module.New ('Energy_Dwarven Ring', function(Module)
	if Creature:HealthPercent() <= Equiper_HP and Self.Ring().id ~= Item.GetRingActiveID (Energy_R_ID)
		then
		Self.Equip(Energy_R_ID, "ring")

		elseif Creature:HealthPercent() >= Dequiper_HP and Self.Ring().id ~= Item.GetRingActiveID (Normal_R_ID)
			then
			Self.Equip(Normal_R_ID, "ring")
		end
end)