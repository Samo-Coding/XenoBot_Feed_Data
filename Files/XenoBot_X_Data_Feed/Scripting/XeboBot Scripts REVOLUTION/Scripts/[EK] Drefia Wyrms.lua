---------------------------------
-----------Drefia Wyrms----------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

--[[
100% AFK Drefia Wyrms for Knights Youtube:
http://www.youtube.com/watch?v=wEqSwP6IpKo
]]

-----------------------------
---------BP SETUP------------
-----------------------------
-- [BP 1] - Main
-- [BP 2] - Potions
-- [BP 3] - Products + Stealth Rings Backpack
-- [BP 4] - Rares
-- [BP 5] - Wands
-- [BP 6] - Focus Capes
-- [BP 7] - Gold

----------- DP SETUP ------------
-- [DP 1] - Rares
-- [DP 2] - Products

-------- REFILL SETTINGS --------
local MinMana = 100 --- How many mana potions until you leave the hunt.
local MaxMana = 1900 --- How many mana potions you begin the hunt with.

local MinHealth = 20 --- How many health potions until you leave the hunt.
local MaxHealth = 30  --- How many health potions you begin the hunt with.

--------- HUNT SETTINGS ---------
local GoldBP = 2866 --- Item ID of your gold backpack.
local MinCap = 150 --- Leaves spawn when character reaches this cap.
local LogoutStamina = true --- Do you want to logout at 16 hours? (Inside the depot)

Targeting.Start()
Looter.Start()

------------------------------------------------------------
------------------------------------------------------------
------------------------------------------------------------
------------------ DO NOT TOUCH THIS CODE ------------------
-------------------- IF YOU DO NOT KNOW --------------------
-------------------- WHAT YOU ARE DOING --------------------
------------------------------------------------------------
------------------------------------------------------------
------------------------------------------------------------

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

    print([[
    Drefia Wyrms by Xiaospike & Joshwa534]])
    wait(5000)
	
function onWalkerSelectLabel(labelName)
	if (labelName == "checker") then
		Walker.ConditionalGoto((Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "leaveCave", "keepHunting")
		
	elseif (labelName == "checkstuff") then
		local ESTMana = (MaxMana-20)
		Walker.ConditionalGoto((Self.ItemCount(268) < ESTMana) or (Self.ItemCount(7643) < MaxHealth), "Resupply", "ToHunt")
		
	elseif (labelName == "bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(268), 0)*50
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(7643), 0)*310
		local totalmoneyneeded = (withdrawManas + withdrawHealths)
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
		Self.DepositItems({10290, 0}, {3079, 0}, {8027, 0}, {3434, 0}, {7456, 0}, {8073, 0}, {8043, 0}, {3324, 0}, {8092, 0}, {7430, 0}, {8045, 0}, {9304, 0}, {3574, 0}, {3067, 0}, {8093, 0}, {816, 0}, {3284, 0})
		Self.DepositItems({3010, 1},{5914, 1},{9665, 1},{1149, 1},{3034, 1},{3028, 1},{3027, 1},{9685, 1},{236, 1},{5913, 1},{237, 1},{3052, 1},{2995, 1})
		wait(1500,1900)
		if (LogoutStamina) and (Self.Stamina() < 960) then
			Cavebot.Stop()
		else
			Walker.Start()
		end

	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(268) < MaxMana) or (Self.ItemCount(7643) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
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
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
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
		
	elseif (labelName == "EquipRing") then
		Walker.Stop()
		wait(1000)
	    if Self.Ring().id ~= getActiveRingID(Item.GetID("Stealth Ring")) and (Self.ItemCount(Item.GetID("Stealth Ring")) > 0)then
			Self.Equip(Item.GetID("Stealth Ring"), "ring")
		end
		Walker.Start()

	elseif (labelName == "EquipRing2") then
		Walker.Stop()
		wait(1000)
	    if Self.Ring().id ~= getActiveRingID(Item.GetID("crystal ring")) and (Self.ItemCount(Item.GetID("crystal ring")) > 0)then
			Self.Equip(Item.GetID("crystal ring"), "ring")
		end
		Walker.Start()
		
	elseif (labelName == "resetbp") then
		Walker.Stop()
		Container.Close(GoldBP)
		wait(500)		
		Container.GetFirst():OpenChildren(GoldBP)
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