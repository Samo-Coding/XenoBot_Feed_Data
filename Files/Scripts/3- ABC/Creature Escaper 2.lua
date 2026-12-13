--Config

local config = {

	Creature_Count = 2,                  -- Number of creatures to play alarm

	Distance = 7,                        -- Distance to consider monsters

	Monsters = {"Sight Of Surrender"}    -- Name of monster to escape from

}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Creature Escaper        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|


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
				and amount >= config.Creature_Count
				and not Self.isInPz()
				then

				Targeting.Stop()
				wait (100)
				Walker.Start()
				wait (100)
				Looter.Stop()

				Self.Cast ("Utani Tempo Hur", 100)

				wait (3000)

				Targeting.Start()
				wait (100)
				Walker.Start()
				wait (100)
				Looter.Start()
			end
		end
	end
end