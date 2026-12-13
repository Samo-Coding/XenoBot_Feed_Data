---------------------------------
------Okolnir Frost Dragons------
------HARDCORE (lEVEL 200+)------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

----------- BP SETUP ------------
-- [BP 1] - Main
-- [BP 2] - Potions
-- [BP 3] - Rares
-- [BP 4] - Rares
-- [BP 5] - Products
-- [BP 6] - Gold

---------DP SETUP------------
-- [DP 1] -- Rares
-- [DP 2] -- Products
-- [DP 3] -- Golden Mugs & Shards

---------- Settings ---------
local MinMana = 250 --- How many mana potions until you leave the hunt. (Very Highly recommended not to change this value)
local MaxMana = 1900 --- How many mana potions you begin the hunt with.

local MinHealth = 50 --- How many health potions until you leave the hunt.
local MaxHealth = 100 --- How many health potions you begin the hunt with.

--------- HUNT SETTINGS ---------
local GoldBP = 2866 --- Item ID of your gold backpack.
local MinCap = 150 ---- if less then script will exit spawn
local BEASTMODE = true --- Are You Beast? (Atleast Level 225)
local Hardcore = true --- Put "true" for hardcore mode, Put "false" for softcore mode. (Atleast level 225)

--------- EXTRA SETTINGS --------
local Softboots = false --- Do you use softboots?
local LogoutStamina = true --- Do you want to logout at 16 hours? (Inside the depot)

--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
------------------ DO NOT TOUCH THIS CODE --------------------------
-------------------- IF YOU DO NOT KNOW ----------------------------
-------------------- WHAT YOU ARE DOING ----------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

    print([[
    Okolnir Frost Dragons Hardcore by Xiaospike & Joshwa534]])
    wait(5000)
	
function onWalkerSelectLabel(labelName)
	if (labelName == "checker1") then
		Walker.ConditionalGoto((Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "KeepHunting1")

	elseif (labelName == "AREYOUBEAST") then
		local BeastMana = (MinMana+50)
		print([[ARE YOU BEAST??]])
		wait(1000)
		Walker.ConditionalGoto((BEASTMODE) and (Self.ItemCount(268) > BeastMana) and (Self.Cap() > MinCap) and (Self.ItemCount(7643) > MinHealth), "BeastMode", "PussyMode")
	
	elseif (labelName == "ExitBeast") then
		Walker.Goto("YOUZBAWSS")

	elseif (labelName == "CheckHCE1") then
		Walker.ConditionalGoto((Hardcore) and (Self.ItemCount(268) > MinMana) and (Self.Cap() > MinCap) and (Self.ItemCount(7643) > MinHealth), "HardcoreE1", "SoftcoreE1")
		
	elseif (labelName == "CheckHCE2") then
		Walker.ConditionalGoto((Hardcore) and (Self.ItemCount(268) > MinMana) and (Self.Cap() > MinCap) and (Self.ItemCount(7643) > MinHealth), "HardcoreE2", "SoftcoreE2")

	elseif (labelName == "CheckHCE3") then
		Walker.ConditionalGoto((Hardcore) and (Self.ItemCount(268) > MinMana) and (Self.Cap() > MinCap) and (Self.ItemCount(7643) > MinHealth), "HardcoreE3", "SoftcoreE3")		
		
	elseif (labelName == "BeastCheck") then
		Walker.Stop()
		if (Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) then 
			Walker.Goto("NoBeast")
		end
		Walker.Start()
		
	elseif (labelName == "checkstuff") then
		local ESTMana = (MaxMana-20)
		Walker.ConditionalGoto((Self.ItemCount(268) < ESTMana) or (Self.ItemCount(7643) < MaxHealth), "Resupply", "checksofts")
		
	elseif (labelName == "checksoft") then
		Walker.ConditionalGoto((Softboots) and (Self.ItemCount(6530) > 0), "RefillSofts", "NoSofts")
		
	elseif (labelName == "Bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(268), 0)*50
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(7643), 0)*310
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local withdrawTravelMoney = 1000
		local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawSoftboots + withdrawTravelMoney)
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
		Self.DepositItems({3386, 0}, {3392, 0}, {7402, 0}, {7399, 0}, {3428, 0}, {3280, 0}, {818, 0}, {3416, 0}, {8072, 0}, {3071, 0}, {7430, 0}, {3322, 0}, {3284, 0}, {3297, 0})
		Self.DepositItems({3028, 1}, {9661, 1}, {5877, 1}, {3373, 1},{5882, 1}, {3029, 1}, {5948, 1}, {236, 1}, {3061, 1}, {3450, 1}, {11457,1}, {5920, 1}, {3351, 1})
		Self.DepositItems({2903, 2}, {7290, 0})
		wait(1500,1900)
		if (LogoutStamina) and (Self.Stamina() < 960) then
			Cavebot.Stop()
		else
			Walker.Start()
		end	
		
	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(268) < MaxMana) or (Self.ItemCount(7643) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(268) < MaxMana) then
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
			end
			if (Self.ItemCount(7643) < MaxHealth) then
				BuyItems(7643, MaxHealth)
				wait(500)
			end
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