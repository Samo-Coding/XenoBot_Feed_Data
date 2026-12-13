	EffectMessageProxy.OnReceive("Casino_Dice", function(proxy, message, x, y, z)
		local ROLLED_NUMBER = string.match(message, Self.Name().." rolled a (.+).")
		if(ROLLED_NUMBER) then
			ROLLED_NUMBER = ROLLED_NUMBER + 0			
		end
		Signal.Send("DrakyCasinoListener", ROLLED_NUMBER)
	end
	)

	
	LocalSpeechProxy.OnReceive("Casino_LocalProxy", 
	function(proxy, mtype, speaker, level, text)
		Signal.Send("DrakyCasinoListener", { creature = speaker, message = text })
	end
	)