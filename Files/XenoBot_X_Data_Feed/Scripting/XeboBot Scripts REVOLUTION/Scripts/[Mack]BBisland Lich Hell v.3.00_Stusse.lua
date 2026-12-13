--[[
Bonebeast Island Lich Hell EK v.1.01

SDS XENO SCRIPTS

Script Made by Stusse


CHANGELOG:
- v.1.01            - Re-coded much of lua.
- v.3.00            - XenoBot 3.00 Compatible, no external libraries.
-                   -
--]]

------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------

----------------------            >>     S E T T I N G S     <<          -----------------------------------------------------------------------

------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------


------------------>>      Capacity Setup       <<--------------------------

        MinCap = 50                        --How much cap to leave cave?
		
		GoldBP = 5949                      --ID of your gold backpack (cascaded).


------------------>>     Mana Potion Setup     <<------------------------------------

        ManasToLeave = 50                 --How many manas to leave cave?
		ManaPotID = 237                    --Change Mana Pot ID (268 is normal manas, 237 is strong, 238 is great)
		WantedMPS = 600                   --How many mana pots to have before go to hunt at depot?
		ManaCost = 80                      --How much does each mana potion cost?

------------------>>     Health Potion Setup     <<------------------------------------

		HPID = 236                        --What ID of your health potions you use to heal?
		WantedHPS = 100                    --How many HP's do you want to have before going to hunt?
		HPCost = 100    		           --How much does 1 Health Potion cost?
		HPSToLeave = 30                    --How many Health Potions to leave?

------------------>>     Ammunition Setup     <<------------------------------------

		AMMOID = 7378                        --What ID of your Ammunition you use to heal?
		WantedAMMO = 100                    --How much Ammunition do you want to have before going to hunt?
		AMMOCost = 15    		           --How much does 1 Ammunition cost?
		AMMOToLeave = 20                    --How much Ammunition to leave?
		
------------------>>     Food Setup     <<------------------------------------

		Food = 3725
		BuyFood = 100

------------------>>      Script Options          <<------------------------------------

		LichHell = true                    --Do you want to hunt in Lich Hell aswell? true or false
		
		SoftBootRefill = true             --Do you want to refill Soft Boots? true or false


------------------------------------------------------------------------------------------------------------------------------------------------
-->>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-->>>>                   END  OF SETTINGS  --
-->>>>                   DONT CHANGE BELOW --
--<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
------------------------------------------------------------------------------------------------------------------------------------------------

local info = [[
Script by SDS Xeno Scripts
v.3.00
Made by Stusse]]
print(info) 
wait(1000)



registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")


function onWalkerSelectLabel(labelName)
	if (labelName == "Checker1") then
		if (Self.Cap() < MinCap) or ((Self.ItemCount(ManaPotID) < ManasToLeave)) or ((Self.ItemCount(HPID) < HPSToLeave)) or ((Self.ItemCount(AMMOID) < AMMOToLeave)) then
			gotoLabel("Leave2")
		end
	elseif (labelName == "StepEast") then
	setWalkerEnabled(false)
		delayWalker(5000)
		Self.Step(EAST)
		wait(1000, 2000)
		setWalkerEnabled(true)
		
	elseif (labelName == "Step12East") then
	setWalkerEnabled(false)
        Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		Self.Step(EAST)
		wait(300, 600)
		setWalkerEnabled(true)		
		
	elseif (labelName == "StepWest") then
	setWalkerEnabled(false)
		delayWalker(5000)
		Self.Step(WEST)
		wait(1000, 2000)
		setWalkerEnabled(true)	
				
	elseif (labelName == "BackpackReset") then
		Walker.Stop()
		Container.Close(GoldBP)
		wait(1000)		
		Container.GetFirst():OpenChildren(GoldBP)
		wait(1000)
		Container.GetByName(GoldBP):Minimize()
		Walker.Start()			
		
	elseif (labelName == "Step8West") then
		setWalkerEnabled(false)
        Self.Step(WEST)
		wait(300, 600)
		Self.Step(WEST)
		wait(300, 600)
		Self.Step(WEST)
		wait(300, 600)
		Self.Step(WEST)
		wait(300, 600)
		Self.Step(WEST)
		wait(300, 600)
		Self.Step(WEST)
		wait(300, 600)
		Self.Step(WEST)
		wait(300, 600)
		Self.Step(WEST)
		wait(300, 600)
		setWalkerEnabled(true)		
		
	elseif (labelName == "PickNorth") then
		setWalkerEnabled(false)
		Self.UseItemWithGround(9598, 31947, 32593, 9)
		wait(2000, 3000)
		Self.UseItemWithGround(9598, 31947, 32593, 9)
		wait(1000, 2000)
		setWalkerEnabled(true)
		
	elseif (labelName == "Checker") then
		if (Self.Cap() < MinCap) or ((Self.ItemCount(ManaPotID) < ManasToLeave)) or ((Self.ItemCount(HPID) < HPSToLeave)) or ((Self.ItemCount(AMMOID) < AMMOToLeave)) then
			gotoLabel("Leave")
		else
			gotoLabel("StartHunting")
		end

	elseif (labelName == "Banker") then
		setWalkerEnabled(false)
		delayWalker(5000)
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		setWalkerEnabled(true)

	elseif (labelName == "Deposit") then
		Self.ReachDepot()
		Self.DepositItems(10290, 12304, 3079, 3434, 7456, 3567, 8073, 10244, 3324, 3371, 3370, 3435, 3067, 3574, 828, {3055, 1}, {820, 1}, {3415, 1}, {3284, 1}, {3271, 1}, {3076, 1}, {3062, 1}, {3098, 1}, {3053, 1}, {5879, 2}, {3010, 2}, {5914, 2}, {11449, 2}, {3034, 2}, {3028, 2}, {3027, 2}, {9685, 2}, {11475, 2}, {10277, 2}, {9645, 2}, {10320, 3}, {3026, 3}, {9639, 3}, {9649, 3}, {9647, 3}, {237, 3}, {10283, 3}, {10303, 3}, {11466, 3}, {9651, 3}, {9634, 3})
		wait(600, 800)
		
	elseif (labelName == "SoftCheck") then
		if (SoftBootRefill) then
			gotoLabel("RefillSofts1")
		else
			gotoLabel("GoToStart")
		end

	elseif (labelName == "RefillSofts") then
			if (Self.ItemCount(6530) > 0) or (Self.Feet().id == 6530) then
				gotoLabel("GoRefillSofts")
			else
				gotoLabel("NoSofts")
			end

	elseif (labelName == "WithdrawCash") then
		setWalkerEnabled(false)
		delayWalker(5000)
		sleep(math.random(700, 1400))  
		Self.WithdrawMoney(11000*(Self.ItemCount(6530)))
		sleep(math.random(600, 1000))
		sleep(math.random(600, 1000))
		setWalkerEnabled(true)
		
	elseif (labelName == "BoatToEdron") then
		setWalkerEnabled(false)
		delayWalker(5000)
		Creature.Follow("Jack Fate")
		wait(3000,4000)
		Self.SayToNpc({"hi", "edron", "yes"}, 65)
		setWalkerEnabled(true)

	elseif (labelName == "BoatToVenore") then
		setWalkerEnabled(false)
		delayWalker(5000)
		Creature.Follow("Jack Fate")
		wait(3000,4000)
		Self.SayToNpc({"hi", "venore", "yes"}, 65)
		setWalkerEnabled(true)

	elseif (labelName == "Softies") then
		setWalkerEnabled(false)
		delayWalker(5000)
		Self.SayToNpc({"hi", " repair", "yes", "repair", "yes"}, 65)
		setWalkerEnabled(true)

	elseif (labelName == "VenoreToLB") then
		setWalkerEnabled(false)
		delayWalker(5000)
		Creature.Follow("Captain Fearless")
		wait(3000,4000)
		Self.SayToNpc({"hi", "liberty bay", "yes"}, 65)
		setWalkerEnabled(true)
			
	elseif (labelName == "BoatToLB1") then
			setWalkerEnabled(false)
			Creature.Follow("Captain Seahorse")
			delayWalker(5000)
			wait(3000,4000)
			Self.SayToNpc({"hi", "liberty bay", "yes"}, 65)
			setWalkerEnabled(true)	
			
	elseif (labelName == "BoatToGoroma") then
			setWalkerEnabled(false)
			Creature.Follow("Jack Fate")
			delayWalker(5000)
			wait(3000,4000)
			Self.SayToNpc({"hi", "goroma", "yes"}, 65)
			setWalkerEnabled(true)		

			
	elseif (labelName == "WithdrawBoatCash") then
			setWalkerEnabled(false)
			delayWalker(5000)
			Self.SayToNpc({"hi", "withdraw 3000", "yes"}, 65)
			setWalkerEnabled(true)	
			
	elseif (labelName == "BuyFood") then
			setWalkerEnabled(false)
			Self.SayToNpc("hi")
			sleep(math.random(800, 1700))
			Self.SayToNpc("trade")
			sleep(math.random(800, 1700))
			Self.ShopBuyItem(Food, (BuyFood-Self.ItemCount(Food)))
			sleep(math.random(800, 1700))
			setWalkerEnabled(true)

	elseif (labelName == "BuyAmmo") then
			setWalkerEnabled(false)
			Self.SayToNpc("hi")
			sleep(math.random(800, 1700))
			Self.SayToNpc("trade")
			sleep(math.random(800, 1700))
			if (Self.ItemCount(AMMOID) < WantedAMMO) then
				BuyItems(AMMOID, (WantedAMMO-Self.ItemCount(AMMOID)))
				wait(500)
			end
			setWalkerEnabled(true)
			
	elseif (labelName == "LichHell") then
		if (LichHell) then
			gotoLabel("GoLichHell")
		else
			gotoLabel("NoLichHell")
		end
			
		
	elseif (labelName == "GoToReady") then
		gotoLabel("Ready")
		
	elseif (labelName == "WithdrawManaCash") then
			setWalkerEnabled(false)
			delayWalker(7000)    
			Self.Say("hi")
			sleep(math.random(700, 1400))  
			if (Self.ItemCount(ManaPotID) < WantedMPS) then
			Self.WithdrawMoney((ManaCost*(WantedMPS-Self.ItemCount(ManaPotID))))
			sleep(math.random(800, 1500))
			Self.SayToNpc("yes")
			end
			sleep(math.random(800, 1500))
			if (Self.ItemCount(HPID) < WantedHPS) then
			Self.WithdrawMoney((HPCost*(WantedHPS-Self.ItemCount(HPID))))
			sleep(math.random(800, 1500))
			Self.SayToNpc("yes")
			end
			sleep(math.random(800, 1500))
			if (Self.ItemCount(AMMOID) < WantedAMMO) then
			Self.WithdrawMoney((AMMOCost*(WantedAMMO-Self.ItemCount(AMMOID))))
			sleep(math.random(800, 1500))
			Self.SayToNpc("yes")
			end
			setWalkerEnabled(true)
			
	elseif (labelName == "BuyManas") then
			setWalkerEnabled(false)
			delayWalker(7000) 
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			sleep(math.random(1200, 1700))
			if (Self.ItemCount(ManaPotID) < WantedMPS) then
				BuyItems(ManaPotID, WantedMPS)
				wait(500)
				BuyItems(ManaPotID, WantedMPS)
				wait(1500)
				BuyItems(ManaPotID, WantedMPS)
				wait(500)
				BuyItems(ManaPotID, WantedMPS)
				wait(1500)
				BuyItems(ManaPotID, WantedMPS)
				wait(500)
				BuyItems(ManaPotID, WantedMPS)
				wait(1500)
				BuyItems(ManaPotID, WantedMPS)
				wait(500)
				BuyItems(ManaPotID, WantedMPS)
				wait(1500)
			end
			if (Self.ItemCount(HPID) < WantedHPS) then
				BuyItems(HPID, WantedHPS)
				wait(500)
			end
			wait(200, 500)		
			setWalkerEnabled(true)		
	end
end

-----------------------------------------------------------------------------------------------------------------------------------------------

--------------------------------------------------------F U N C T I O N S----------------------------------------------------------------------

-----------------------------------------------------------------------------------------------------------------------------------------------
Self.ReachDepot = function (tries)
	local tries = tries or 3
	setWalkerEnabled(false)
	local DepotIDs = {3497, 3498, 3499, 3500}
	local DepotPos = {}
	for i = 1, #DepotIDs do
		local dps = Map.GetUseItems(DepotIDs[i])
		for j = 1, #dps do
			table.insert(DepotPos, dps[j])
		end
	end
	local function gotoDepot()
		local pos = Self.Position()
		print("Depots found: " .. tostring(#DepotPos))
		for i = 1, #DepotPos do
			location = DepotPos[i]
			Self.UseItemFromGround(location.x, location.y, location.z)
			wait(1000, 2000)
			if Self.DistanceFromPosition(pos.x, pos.y, pos.z) >= 1 then
				wait(5000, 6000)
				if Self.DistanceFromPosition(location.x, location.y, location.z) == 1 then
					setWalkerEnabled(true)
					return true
				end
			else
				print("Something is blocking the path. Trying next depot.")
			end
		end
		return false
	end
	
	repeat
		reachedDP = gotoDepot()
		if reachedDP then
			return true
		end
		tries = tries - 1
		sleep(100)
		print("Attempt to reach depot was unsuccessfull. " .. tries .. " tries left.")
	until tries <= 0

	return false
end

Map.GetUseItems = function (id)
    if type(id) == "string" then
        id = Item.GetID(id)
    end
    local pos = Self.Position()
	local store = {}
    for x = -7, 7 do
        for y = -5, 5 do
            if Map.GetTopUseItem(pos.x + x, pos.y + y, pos.z).id == id then
                itemPos = {x = pos.x + x, y = pos.y + y, z = pos.z}
				table.insert(store, itemPos)
            end
        end
    end
    return store
end

function BuyItems(item, count) -- item = item id, count = how many you want to buy up to
	wait(900, 1200)
	if (Self.ItemCount(item) < count) then
		Self.ShopBuyItem(item, (count-Self.ItemCount(item)))
		wait(200, 500)
	end
end