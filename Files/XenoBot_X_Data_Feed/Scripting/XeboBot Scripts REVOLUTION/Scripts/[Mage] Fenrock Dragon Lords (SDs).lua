---------------------------------
------Fenrock Dragon Lords-------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

--------- BP SETUP ----------
-- [BP 1] -- Main
-- [BP 2] -- Mana/Rune
-- [BP 2] -- Non-stackable Loot
-- [BP 3] -- Stackable Loot
-- [BP 4] -- Gold

--------- DP SETUP ----------
-- [DP 1] - Rares
-- [DP 2] - Creatures Products
-- [DP 3] - Golden Mugs

------ REFILL SETTINGS ------
local MinMana = 100 --- How many mana potions until you leave the hunt.
local MaxMana = 250 --- How many mana potions you begin the hunt with.
local MinSD = 100 --- How many sudden death runes until you leave the hunt.
local MaxSD = 1000 --- How many sudden death runes you begin the hunt with.

--------- HUNT SETTINGS ---------
local MinCap = 100 --- Leaves spawn when character reaches this cap.
local PickID = 9598 --- What is the item ID of your pick/tool?

--------- EXTRA SETTINGS --------
local GoldBP = 2871 --- Item ID of your gold backpack.
local HideEquipment = true --- Do you want to minimize your equipment?
local Softboots = true --- Do you use softboots?
local LogoutStamina = true --- Do you want to logout at 16 hours? (Inside the depot)

Targeting.Start()
Looter.Start()

--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
------------------ DO NOT TOUCH THIS CODE --------------------------
-------------------- IF YOU DO NOT KNOW ----------------------------
-------------------- WHAT YOU ARE DOING ----------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

print([[Fenrock Dragon Lords
by Xiaospike & Joshwa534]])
    wait(5000)
	
function onWalkerSelectLabel(labelName)
 	if (labelName == "Checker") then
		Walker.ConditionalGoto((Self.ItemCount(238) <= MinMana) or (Self.ItemCount(3155) <= MinSD) or (Self.Cap() < MinCap) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "KeepHunting")
		
	elseif (labelName == "CheckStuff") then
		local ESTMana = (MaxMana-20)
		Walker.ConditionalGoto((Self.ItemCount(238) < ESTMana) or (Self.ItemCount(3155) < MaxSD), "Resupply", "ToHunt")
		
	elseif (labelName == "CheckSofts")then
		if (Softboots) and (Self.ItemCount(6530) > 0) then
			gotoLabel("RefillSofts")
		else
			gotoLabel("NoSofts")
		end	
 		
	elseif (labelName == "Bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(238), 0)*120
		local withdrawSDs = math.max(MaxSD - Self.ItemCount(3155), 0)*108
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local withdrawTravel = 1000
		local totalmoneyneeded = (withdrawManas + withdrawSDs + withdrawSoftboots + withdrawTravel)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
		end  
		wait(2000)
		Walker.Start()
 
	elseif (labelName == "Deposit") then
		Walker.Stop()
		Self.ReachDepot()
		Self.DepositItems({3386, 0}, {3392, 0}, {7402, 0}, {7399, 0}, {3428, 0}, {3280, 0}, {818, 0}, {3416, 0}, {8072, 0}, {3071, 0}, {7430, 0}, {3322, 0}, {7290, 0}, {3284, 0}, {3297, 0})
		Self.DepositItems({3028, 1}, {9661, 1}, {5877, 1}, {3373, 1},{5882, 1}, {3029, 1}, {5948, 1}, {236, 1}, {3061, 1}, {3450, 1}, {11457,1}, {5920, 1}, {3351, 1})
		Self.DepositItems({2903, 2})
		Self.WithdrawItems(2, {2903, 0, 0})
		wait(1500,1900)
		if (LogoutStamina) and (Self.Stamina() < 960) then
			Walker.Stop()
		else
			Walker.Start()
		end
 
 	elseif (labelName == "Potions") then
		Walker.Stop()
		if (Self.ItemCount(238) < MaxMana) or (Self.ItemCount(3155) < MaxSD) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(238) < MaxMana) then
				BuyItems(238, MaxMana)
				wait(500)
				BuyItems(238, MaxMana)
				wait(500)
				BuyItems(238, MaxMana)
				wait(500)
				BuyItems(238, MaxMana)
				wait(500)
				BuyItems(238, MaxMana)
			end
			wait(1000)
			if (Self.ItemCount(3155) < MaxSD) then
				BuyItems(3155, MaxSD)
				wait(500)
				BuyItems(3155, MaxSD)
				wait(500)
				BuyItems(3155, MaxSD)
				wait(500)
				BuyItems(3155, MaxSD)
				wait(500)
				BuyItems(3155, MaxSD)
			end
		end
		Walker.Start()

	elseif (labelName == "Pythius") then
		Walker.Stop()	
		Self.SayToNpc({"hi", "mission", "undead", "treasure", "yes", "offer", "yes", "golden mug"}, 65)
		Walker.Start()
	
	elseif (labelName == "UsePick") then	
		Self.UseItemWithGround(PickID, 32566, 31338, 9)
		wait(2000)
		
	elseif (labelName == "resetbp") then
		Walker.Stop()
		Container.Close(GoldBP)
		wait(1000)		
		Container.GetFirst():OpenChildren(GoldBP)
		wait(1000)
		Container.GetByName(GoldBP):Minimize()
		if (HideEquipment) then
			Client.HideEquipment()
			wait(1000)
		end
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