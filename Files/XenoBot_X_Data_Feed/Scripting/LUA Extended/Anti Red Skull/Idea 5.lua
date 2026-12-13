local alarm = true

local exit = true

Module.New("skull", function(module)

    if Self.Skull() > 0 then

    	if alarm then

    		alert()

        	module:Delay(1400)

    	end

    	if exit then

    		os.exit()

    	end

    end

end)