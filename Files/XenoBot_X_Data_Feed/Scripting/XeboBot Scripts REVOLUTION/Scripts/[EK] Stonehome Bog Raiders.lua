---------------------------------
-------Edron Bog Raiders---------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

--------- BP SETUP ----------
-- [BP 1] - Main
-- [BP 2] - Rares
-- [BP 3] - Products
-- [BP 4] - Gold

--------- DP SETUP ----------
-- [DP 1] - Rares
-- [DP 2] - Products

------ REFILL SETTINGS ------
local MinMana = 100 --- How many mana potions until you leave the hunt.
local MaxMana = 400 --- How many mana potions you begin the hunt with.

local MinHealth = 20 --- How many health potions until you leave the hunt.
local MaxHealth = 30 --- How many health potions you begin the hunt with.

local GoldBP = 2872 --- Item ID of your gold backpack.
local MinCap = 150 --- Leaves spawn when character reaches this cap.

local MushroomRefiller = false --- Do you want to use the brown mushroom refiller? Set "true" or "false".
local MaxMushrooms = 100 --- How many brown mushrooms you begin the hunt with.
local LogoutStamina = true --- Do you want to logout at 16 hours? (Inside the depot)

Targeting.Start()
Looter.Start()
 
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
 
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
 
    print([[
    Edron Bog Raiders by Xiaospike & Joshwa534]])
    wait(5000)
       
function onWalkerSelectLabel(labelName) 
    if (labelName == "checker") then
		Walker.ConditionalGoto((Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(236) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "leave", "keepHunting")        
               
    elseif (labelName == "checkstuff") then
        local ESTMana = (MaxMana-20)
		Walker.ConditionalGoto((Self.ItemCount(268) < ESTMana) or (Self.ItemCount(236) < MaxHealth), "resupply", "tohunt")

	elseif (labelName == "bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(268), 0)*50
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(236), 0)*100
		local withdrawMushrooms = math.max(MaxMushrooms - Self.ItemCount(3725), 0)*10
		local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawMushrooms)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
		end  
		wait(2000)		
		Walker.Start()		
 
    elseif (labelName == "deposit") then
        Walker.Stop()
        Self.ReachDepot()
        Self.DepositItems({8063, 0}, {8084, 0}, {8044, 0}, {3557, 0}, {5957, 0})
        Self.DepositItems({7643, 1},{9667, 1},{7642, 1},{10275, 1}, {239, 1})
		if (LogoutStamina) and (Self.Stamina() < 960) then
			Walker.Stop()
		else
			Walker.Start()
		end
 
	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(268) < MaxMana) or (Self.ItemCount(236) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(268) < MaxMana) then
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
			end
			if (Self.ItemCount(236) < MaxHealth) then
				BuyItems(236, MaxHealth)
				wait(500)
			end
			wait(200, 500)
		end
		Walker.Start()
			
	elseif (labelName == "sellbelted") then
        Walker.Stop()
		Self.SayToNpc({"Hi", "Trade"}, 65)
		wait(800, 1500)
		SellItems(8044)
		wait (900, 1200)
		Walker.Start()

	elseif (labelName == "sellpleg") then
        Walker.Stop()
		Self.SayToNpc({"Hi", "Trade"}, 65)
		wait(800, 1500)				
		SellItems(3557)
		wait (900, 1200)
		Walker.Start()
				
	elseif (labelName == "checkmush") then
		Walker.ConditionalGoto((MushroomRefiller), "getmush", "nomush")
			
	elseif (labelName == "mushrooms") then
		Walker.Stop()
		if (Self.ItemCount(3725) < MaxMushrooms) then
			Self.SayToNpc({"hi", "trade"}, 65)
			wait(500)
			BuyItems(3725, MaxMushrooms)
			wait(200, 500)
		end
		Walker.Start()
				
	elseif (labelName == "resetbp") then
		Walker.Stop()
		Container.Close(GoldBP)
		wait(1000)		
		Container.GetFirst():OpenChildren(GoldBP)
		wait(1000)
		Container.GetByName(GoldBP):Minimize()
		Walker.Start()	
	end
end

----------------------- Functions ----------------------
function SellItems(item) -- item = item ID
	wait(300, 1700)
	Self.ShopSellItem(item, Self.ShopGetItemSaleCount(item))
	wait(900, 1200)
end

function BuyItems(item, count) -- item = item id, count = how many you want to buy up to
	wait(900, 1200)
	if (Self.ItemCount(item) < count) then
		Self.ShopBuyItem(item, (count-Self.ItemCount(item)))
		wait(200, 500)
	end
end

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