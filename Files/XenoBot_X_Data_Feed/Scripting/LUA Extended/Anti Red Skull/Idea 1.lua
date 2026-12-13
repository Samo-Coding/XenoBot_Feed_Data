Alarm = true
Exit = true
Skulls = {SKULL_WHITE, SKULL_RED, SKULL_BLACK}


Module.New("Skull", function(module)
	if table.find(Skulls, Self.Skull())
		then
		if Alarm
			then

			alert()
            module:Delay(1500)
        end

        if Exit
        	then

        	os.Exit()
        end
    end
end)