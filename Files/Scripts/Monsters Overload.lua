--Config

local config = {
-- - - - - - - - - -- ~--------------------: Count  :----------------|-~__________________________________________________|
	Creature_Count = 3,                                              --~ Number of Creatures to Escape From.
-- - - - - - - - - -- ~--------------------: Distance :--------------|-~__________________________________________________|
	Distance = 9,                                                    --~ Ambient Distance to Consider Monsters.
-- - - - - - - - - -- ~--------------------: Names :-----------------|-~__________________________________________________|
	Monsters = {"Juggernaut"}                                        --~ Name of monster to escape from
}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~~==~=|    Runner    |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Runner  = true                                                       --~ Do {Runner_Spell} on Leave Hunting
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
Runner_Spell  = "Utani Tempo Hur"                                    --~ Charge
-- - - - - - - - - -- ~--------------------: Spells' Manas :---------|-~__________________________________________________|
Runner_Mana  = 100                                                   --~ 100


--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|


-----------------------------------------------| Runner      |------------------------------------------------------------|
Module.New ('Runner', function(Module)
	if Runner
		and not Self.isInPz()
		and not Self.isHasted() 
		and Self.CanCastSpell (Runner_Spell)
		then
		Self.Cast (Runner_Spell, Runner_Mana)
	end
	end, false)

-----------------------------------------------| Creature Escaper |------------------------------------------------------------|
while (true)
	do

	local amount = 0

	for _, c in Creature.iMonsters(config.Distance)
		do

		if c:isAlive() and c:isOnScreen()
			then

			amount = amount +1
		end
	end

	for name, creature in Creature.iMonsters()
		do

		if (table.contains(config.Monsters, name))
			then

			if creature:isValid()
				and creature:isAlive()
				and creature:isOnScreen()
				and amount >= config.Creature_Count
				and not Self.isInPz()
				then

				Module.Start ("Runner")
				Targeting.Stop()
				Walker.Start()
				Looter.Stop()
			end

			if creature:isValid()
				and not creature:isOnScreen()
				and not Self.isInPz()
				then

				Module.Stop ("Runner")
				Targeting.Start()
				Walker.Start()
				Looter.Start()
			end
		end
	end
end