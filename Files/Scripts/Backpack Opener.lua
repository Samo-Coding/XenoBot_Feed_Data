local MainBp1       = 'Demon Backpack'

local numberOfBackpacks = 1



Module('Alarm Containers', function(mod)

	if #Container.GetAll() < numberOfBackpacks then

	    Self.OpenMainBackpack(true)

	    wait(200, 500)

	end

	mod:Delay(2000)



end)