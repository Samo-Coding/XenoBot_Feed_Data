--Liberty Bay Wyrms +1 v1.0
--by Silex
--


registerEventListener(WALKER_SELECTLABEL, "labels")

-- Configure so it fits for you :)
local capAmount = 20 -- The amount of cap when the bot will go back to city.
local manaWithdraw = 200 -- The amount how many manapots will be withdrawed from depot.
local mp_id = 268 -- The mana potion id. 268 = mana potion
local mpAmount = 30 -- The amount of manapots when the bot will go back to city.


function labels(label)
	if(label == "check") then
		delayWalker(3000)
		if(Self.Cap() <= capAmount) then
			gotoLabel("goDepot")
		end
		if(Self.ItemCount(mp_id) < mpAmount) then
			gotoLabel("goDepot")
		end
	end
	
	if(label == "checkFlasks") then
		delayWalker(3000)
		if(Self.ItemCount(285) >= 1) then
			gotoLabel("goFlasks")
		end
	end
	
	if(label == "sellFlasks") then
		delayWalker(3000)
		Self.Say("Hi")
		wait(700, 1400)
		Self.SayToNpc("flasks")
		wait(700, 1400)
		Self.SayToNpc("yes")
		wait(700, 1400)
	end
	
	if(label == "returnToHunt") then
		gotoLabel("return")
	end
	
	if(label == "checkHunt") then
		delayWalker(3000)
		if(Self.Cap() > capAmount) then
			gotoLabel("beginHunt")
		end
		if(Self.ItemCount(mp_id) > mpAmount) then
			gotoLabel("beginHunt")
		end
	end
	
	if(label == "depositMoney") then
		Self.DepositMoney("all")
	end
	
	if(label == "depositItems") then
		delayWalker(3000)
		Self.DepositItems({9665,0},{3028,0},{8093,1},{816,1},{8043,1},{8092,1},{8045,1},{9304,1},{7430,1},{8027,1},{7449,1},{3033,0},{3073,1},{3415,1})
		wait(3000)
	end
	
	if(label == "withdrawmanas") then
		delayWalker(3000)
		if(Self.ItemCount(mp_id) < mpAmount) then
			wait(3000)
			Self.WithdrawItems(2, {mp_id, 0, manaWithdraw})
			wait(3000)
		end
	end
	
	if(label == "goStart") then
		gotoLabel("start")
	end
	
	
end
