---------------------------------
----------Orc Fortress-----------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

--------- BP SETUP ----------
--[BP 1] -- Main
--[BP 2] -- Sword Rings
--[BP 3] -- Products + Rares
--[BP 4] -- Gold

--------- DP SETUP ---------
--[DP 1] -- Rares
--[DP 2] -- Products
--[DP 3] -- Crap Items
--[DP 4] -- Sword Rings

------ REFILL SETTINGS ------
local MinMana = 50 --- How many mana potions until you leave the hunt.
local MaxMana = 200 --- How many mana potions you begin the hunt with.

local MinHealth = 10 --- How many health potions until you leave the hunt.
local MaxHealth = 30 --- How many health potions you begin the hunt with.

local GoldBP = 2867 --- Item ID of your gold backpack. Red: 2867 Brochade: 8860
local MinCap = 100 --- Leaves spawn when character reaches this cap.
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

	print([[
    Orc Fortress by Xiaospike & Joshwa534]])
    wait(5000)
	
function onWalkerSelectLabel(labelName)
    if (labelName == "Checker") then
		Walker.ConditionalGoto((Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(239) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 1400)), "Leave", "Start")
		
	elseif (labelName == "Checkstuff") then
		Walker.ConditionalGoto((Self.ItemCount(268) < MaxMana) or (Self.ItemCount(239) < MaxHealth), "goBank", "ToHunt")
		
	elseif (labelName == "bank") then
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

	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(268) < MaxMana or Self.ItemCount(239) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(268) < MaxMana) then
				BuyItems(268, MaxMana)
				wait(200)
				BuyItems(268, MaxMana)
				wait(200)
			end
			if (Self.ItemCount(239) < MaxHealth) then
				BuyItems(239, MaxHealth)
			end
			wait(200, 500)
		end
		Walker.Start()
		
	elseif (labelName == "SellStuff") then
		Walker.Stop()
		Self.SayToNpc({"hi", "trade"}, 65)
		wait(1500)
		Self.ShopSellAllItems(3269)
		wait(1000)
		Self.ShopSellAllItems(3269)
		wait(1000)
		Self.ShopSellAllItems(3269)
		wait(1000)
		Self.ShopSellAllItems(3269)
		wait(1000)
		Walker.Start()
		
	elseif (labelName == "Deposit") then
		Walker.Stop()
		Self.DepositItems({5907, 0}, {3063, 0}, {3391, 0}, {3369, 0}, {818, 0}, {3322, 0}, {3072, 0}, {10196, 1}, {11477, 1}, {11480, 1}, {11478, 1}, {11452, 1}, {10318, 1}, {11479, 1}, {11453, 1}, {5875, 2}, {5896, 2}, {5897, 2}, {5902, 2}, {7397, 2}, {7394, 2}, {7400, 2}, {7395, 2}, {3091, 3})
		wait(1500,1900)
		if (LogoutStamina) and (Self.Stamina() < 1400) then
			Walker.Stop()
		else
			Walker.Start()
		end
		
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