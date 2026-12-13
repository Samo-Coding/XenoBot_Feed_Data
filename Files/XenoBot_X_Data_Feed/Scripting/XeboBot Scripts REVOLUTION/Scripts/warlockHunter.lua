local MAX_REPETITIONS = 10
local REPETITIONS = 0
function trackWarlocks()
	for name, creature in Creature.iMonsters() do
		if creature:isTarget() and creature:isValid() then
			Walker.Stop()
			while creature:HealthPercent() > 0 and REPETITIONS <= MAX_REPETITIONS do
				wait( 5000 )
				REPETITIONS = REPETITIONS + 1
			end
			Walker.Start()
			REPETITIONS = 0
		end
	end
end

while true do
	trackWarlocks()
end