
-- Depot --

-- 1 = Non-stackable
-- 2 = Stackable
-- 3 = Gems
-- 4 = Mount Item

-- Backpack Setup --

--- 1 = Main backpack
--- 2 = Potion backpack
--- 3 = Stackable 
--- 4 = Non-stackable
--- 5 = Gold Backpack



-- Supplies --

local MaxMana = 350  	-- Manas to start hunt with.
local MinMana = 20  	-- Manas leave hunt.

local MaxHealth = 20 	-- Healths to start hunt with.
local MinHealth = 15 	--  Healths to leave hunt.

local HealthName = 'Ultimate health potion'    -- Name of health potions.
local HealthCost = 330					    -- Price of health potions.

--MISC--

local GoldBP = 'Beach Backpack' 		-- Name of Gold Backpack.
local SupplyBP = "Buggy Backpack"  	-- Name of Supllies Backpack.


local MinCap = 20						-- Capacity to leave spawn.
local StamValue = 960					-- Will logg out if stamina under 16 hours.

																				  --

Targeting.Start()
Looter.Start()



NormHealthID = 266
UltimateHealthID = 7643
StrongHealthID = 236
GreatHealthID = 239
StrongManaID = 237 
ManaPotID = 268
ManaCost = 50
HealthID = Item.GetID(HealthName)
MinManaQuara = 200   				    


--------------------------------------------------------------------------------------
--------------------------------------------------------------------------------------

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel") 
function onWalkerSelectLabel(labelName)    
	if (labelName == 'Depot') then
		Walker.Stop()
		Self.ReachDepot() 
		Self.DepositItems(8042, 3079, 7427, 7407, 3055, 7408, 3071, 10244, 3370, 3371, 828)
		Self.DepositItems({10277,1}, {5925,1}, {5879,1}, {10305,1})
		Self.DepositItems({9057,2}, {3029,2})
		wait(1600,2200) 
		Walker.Start() 		

	elseif (labelName == 'MovePots') then
		if (Self.ItemCount(ManaPotID) >= 1) or (Self.ItemCount(GreatHealthID) >= 1) or (Self.ItemCount(NormHealthID) >=1) or (Self.ItemCount(UltimateHealthID) >= 1) or (Self.ItemCount(StrongHealthID) >= 1) or (Self.ItemCount(StrongManaID) >= 1) then
        local MainBp = Container.GetFirst()
        local DestinationBp = Container.GetByName(SupplyBP)
        for spot = 0, MainBp:ItemCount() do
            local item = MainBp:GetItemData(spot)               
                if (item.id == ManaPotID) or (item.id == GreatHealthID) or (item.id == NormHealthID) or (item.id == UltimateHealthID) or (item.id == StrongHealthID) or (item.id == StrongManaID) then
                MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
                wait(600,1200)
            end
        end
    end





	


	elseif (labelName == 'Check1') then 
		if ((Self.ItemCount(ManaPotID) < MinMana)) or ((Self.ItemCount(HealthID) < MinHealth)) or (Self.Cap() < MinCap) then
			gotoLabel("Start")
		else 
			gotoLabel('GoHunt')
		end
		
		
	elseif (labelName == 'Check2') then 
		if ((Self.ItemCount(ManaPotID) < MinMana)) or ((Self.ItemCount(HealthID) < MinHealth)) or (Self.Cap() < MinCap) then
			gotoLabel("Leave")
		else 
			gotoLabel('KeepHunting')
		end


	elseif (labelName == 'BPReset') then
		Walker.Stop()
		Container.Close(GoldBP)
		wait(1000,1700)		
		Container.GetFirst():OpenChildren({GoldBP, true})
		wait(800,1900)
		local indexes = Container.GetAll()
	for i = 1, #indexes do
		Container.New(indexes[i]):Minimize()
		wait(500, 1000)
		end
		wait(500,900)
		Client.HideEquipment()
		wait(500,900)
		Walker.Start()	
		Targeting.Start()

	elseif (labelName == "Bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(268), 0)*50
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(239), 0)*190
		local totalmoneyneeded = (withdrawManas + withdrawHealths)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
		end  
		wait(2000)
		Walker.Start()

	elseif (labelName == 'MoveComp') then 
		local FirstBp = Container.GetFirst()
		if (FirstBp:CountItemsOfID(ManaPotID) >= 1)
			then 
				gotoLabel('MovePots')
			end

	
	

	elseif (labelName == 'Potion') then
			Walker.Stop()
			wait(800,1300)
			Self.SayToNpc("hi")
			wait(1400,1600)
			Self.SayToNpc("Vial")
			wait(1400,1600)
			Self.SayToNpc("yes")
			wait(1400,2200)
			Self.SayToNpc("trade")
			wait(2000,2800)
			Self.ShopBuyItemsUpTo(ManaPotID, MaxMana)
			wait(2000,2800)
			Self.ShopBuyItemsUpTo(HealthID, MaxHealth)
			wait(1600,2200)
			Walker.Start()

	elseif (labelName == 'HealthPot') then
			Walker.Stop()
			if (Self.ItemCount(HealthID) < MaxHealth) then
			wait(2000,2800)
			Self.ShopBuyItemsUpTo(HealthID, MaxHealth)
			wait(800,1500)
			Walker.Start()
		else
			Walker.Start()
		end


	end	
end

-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------
Self.ReachDepot = function (tries)
	local tries = tries or 3
	Walker.Stop()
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
					Walker.Start()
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