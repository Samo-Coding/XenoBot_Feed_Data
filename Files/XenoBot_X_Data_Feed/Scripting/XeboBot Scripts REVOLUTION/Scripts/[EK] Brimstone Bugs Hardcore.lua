---------------------------------
----Brimstone Bugs (Hardcore)----
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

--[[
100% AFK Hardcore Brimstone Bugs for Knights Youtube:
http://www.youtube.com/watch?v=RNZtlSnsDGY
]]

----------- DP SETUP ------------
-- [DP 1] - Rares
-- [DP 2] - Products
-- [DP 3] - Potions & Gems

----------- BP SETUP ------------
-- [BP 1] - Main
-- [BP 2] - Potions
-- [BP 3] - Products
-- [BP 4] - Rares
-- [BP 5] - Gold

-------- REFILL SETTINGS --------
local MinMana = 400 --- How many mana potions until you leave the hunt?
local MaxMana = 1900 --- How many mana potions you begin the hunt with?

local MinHealth = 25 --- How many health potions until you leave the hunt?
local MaxHealth = 50 --- How many health potions you begin the hunt with?

local SecondaryMinHealth = 30 --- How many health potions until you leave the hunt?
local SecondaryMaxHealth = 130 --- How many health potions you begin the hunt with?

--------- HUNT SETTINGS ---------
local GoldBP = 8860 --- Item ID of your gold backpack.
local MinCap = 150 --- If less then script will exit spawn.

--------- EXTRA SETTINGS --------
local Food = true --- Do you want to buy food?
local Softboots = false --- Do you use softboots?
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
Brimstone Bugs (Hardcore)
by Xiaospike & Joshwa534
(Zao An Ni Hao!)]])
    wait(5000)
	
function onWalkerSelectLabel(labelName)
	if (labelName == "Checker") then
		Walker.ConditionalGoto((Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or (Self.ItemCount(239) <= SecondaryMinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "KeepHunting")

	elseif (labelName == "SupplyCheck") then
		Walker.ConditionalGoto((Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or (Self.ItemCount(239) <= SecondaryMinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "Continue")

	elseif (labelName == "CheckSB")then
		Walker.ConditionalGoto((Softboots) and (Self.ItemCount(6530) > 0), "RefillSB", "NoSoft")
		
	elseif (labelName == "checkstuff") then
		local ESTMana = (MaxMana - 20)
		Walker.ConditionalGoto((Self.ItemCount(268) < ESTMana) or (Self.ItemCount(7643) < MaxHealth) or (Self.ItemCount(239) < SecondaryMaxHealth), "Resupply", "ToHunt")
		
	elseif (labelName == "bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(268), 0)*50
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(7643), 0)*310
		local withdrawSecondaryHealths = math.max(SecondaryMaxHealth - Self.ItemCount(239), 0)*190
		local withdrawFood = math.max(100 - Self.ItemCount(3723), 0)*4
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawSecondaryHealths + withdrawFood + withdrawSoftboots)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
		end  
		wait(2000)
		Walker.Start()

	elseif (labelName == "FOODPLAX") then
		Walker.Stop()
		if (Food) and (Self.ItemCount(3606) < 100) then
			Self.SayToNpc({"hi", "trade"}, 65)
			wait(500)
			BuyItems(3606, 100)
			wait(1000)
		end
		Walker.Start()		
		
	elseif (labelName == "deposit") then
        Walker.Stop()
        Self.ReachDepot()
		Self.DepositItems({7436,0}, {10384,0}, {10387,0}, {7386,0}, {9103,0}, {3428,0}, {10386,0}, {3055,0}, {10457,0}, {10412,0}, {3049,0})
		Self.DepositItems({10415,1}, {9662,1}, {11702,1}, {11703,1}, {3732,1}, {10305,1}, {10416,1}, {10315,1}, {10408,1}, {10455,1}, {9640,1}, {10411,1}, {5894,1})
		Self.DepositItems({3027,2}, {3032,2}, {3033,2}, {7443,2}, {236,2}, {237,2}, {5904,2})
		if (LogoutStamina) and (Self.Stamina() < 960) then
			Cavebot.Stop()
		else
			Walker.Start()
		end
		
	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(268) < MaxMana) or (Self.ItemCount(7643) < MaxHealth) or (Self.ItemCount(239) < SecondaryMaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(268) < MaxMana) then
				BuyItems(268, MaxMana)
				wait(200)
				BuyItems(268, MaxMana)
				wait(200)
				BuyItems(268, MaxMana)
				wait(200)
				BuyItems(268, MaxMana)
				wait(200)
				BuyItems(268, MaxMana)
				wait(200)
			end
			if (Self.ItemCount(7643) < MaxHealth) then
				BuyItems(7643, MaxHealth)
			end
			if (Self.ItemCount(239) < SecondaryMaxHealth) then
				BuyItems(239, SecondaryMaxHealth)
			end
			wait(200, 500)
		end
		Walker.Start()
		
	elseif (labelName == "SwordBreaker") then
		loadSettings("[EK] Brimstone Bugs Hardcore (If Stuck)", "Targeting")
		Targeting.Start()
		setLooterEnabled(false)
		Self.Say("Utani Hur")
print([[Operation Sword Breaker
!!! DO NOT SAVE YOUR SETTINGS AT THIS POINT IN TIME !!!!]])

	elseif (labelName == "StandDown") then
		loadSettings("[EK] Brimstone Bugs Hardcore", "Targeting")
		Targeting.Start()
		Looter.Start()
print([[Targeting Enabled...
Looter Enabled...
It is safe to save your settings now.]])
		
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