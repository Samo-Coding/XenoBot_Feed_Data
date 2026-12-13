---------------------------------
------- Zao Muggy Plains --------
----------](HARDCORE)[-----------
--- By Xiaospike & Joshwa534 ----
----------- Enjoy!!! ------------
---------------------------------

--[[
100% AFK Zao Muggy Plains for Paladins Youtube:
http://www.youtube.com/watch?v=he_a_uSfWM0
]]

--------- DP SETUP ----------
-- [DP 1] -- Cascade this.
-- [DP 2] -- Cascade this.
-- [DP 3] -- Cascade this.
-- [DP 4] -- Cascade this.
-- [DP 5] -- Cascade this.

--------- BP SETUP ----------
-- [BP 1] -- Main
-- [BP 2] -- Ammo
-- [BP 3] -- Products
-- [BP 4] -- Rares
-- [BP 5] -- Gold

------ REFILL SETTINGS ------
local MinMana = 100 	--- How many mana potions until you leave the hunt?
local MaxMana = 700 	--- How many mana potions you begin the hunt with?

local MinHealth = 10 	--- How many health potions until you leave the hunt?
local MaxHealth = 30 	--- How many health potions you begin the hunt with?

local GoldBP = 8860 --- Item ID of your gold backpack.
local MinCap = 100 		--- If less then script will exit spawn.
local HideEquipment = true --- Do you want to minimize your equipment?

local AmmoID = 15793	--- What ammunition are you using?
local MinAmmo = 300		--- How much ammunition until you leave hunt?
local MaxAmmo = 2100	--- How much ammunition do you begin the hunt with?
local AmmoPrice = 20	--- What is the price of your selected ammunition?

local SellStuff = true --- Do you want to sell your Zao rares?
local Shortcut = true --- Have you completed Mortal Kombat? (Mission 10)
local Softboots = true --- Do you use softboots?

local LogoutStamina = true --- Do you want to logout if low stamina?
local MinStamina = 1800 --- How much stamina do you want to log out at? (60 = 1 hour)
------------- ONLY PICK ONE -------------
local Sword = false --- Do you want to train sword fighting?
local Axe = false --- Do you want to train axe fighting?
local Club = false --- Do you want to train club fighting?
local Distance = true --- Do you want to train distance fighting?
local Magic = false --- Do you want to train Magic level?

local Village = true -- Do you want to enter the East Village? (Level 150 Required if full spawn)
local BEASTMODE = true --- How Beast Are You? (Level 200+ if full spawn)

--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

print([[
~ Zao Muggy Plains Hardcore ~
~ By Xiaospike & Joshwa534 ~
Zao An Ni Hao!]])
	
function onWalkerSelectLabel(labelName)
	if (labelName == "checker") then
		Walker.ConditionalGoto((Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(AmmoID) <= MinAmmo) or (Self.ItemCount(7642) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "keepHunting")
		
	elseif (labelName == "checkshortcut") then
		Walker.ConditionalGoto((Shortcut), "shortcut", "noshortcut")
	
	elseif (labelName == "CheckVillage") then
		Walker.ConditionalGoto((Village) and (Self.ItemCount(237) > MinMana) and (Self.Cap() > MinCap) and (Self.ItemCount(7642) > MinHealth) and (Self.ItemCount(AmmoID) > MinAmmo), "Village", "NoVillage")
	
	elseif (labelName == "AREYOUBEAST") then
		local BeastMana = (MinMana+100)
		local BeastAmmo = (MinAmmo+300)
		Walker.ConditionalGoto((BEASTMODE) and (Self.ItemCount(237) > BeastMana) and (Self.Cap() > MinCap) and (Self.ItemCount(7642) > MinHealth) and (Self.ItemCount(AmmoID) > BeastAmmo) or ((LogoutStamina) and (Self.Stamina() < 840)), "BeastMode", "PussyMode")
		
	elseif (labelName == "CheckSB")then
		if (Softboots == true) and (Self.ItemCount(6530) > 0) then
			gotoLabel("RefillSB")
		else
			gotoLabel("NoSofts")
		end	
		
	elseif (labelName == "checkstuff") then
		local ESTMana = (MaxMana - 20)
		local ESTAmmo = (MaxAmmo - 100)
		Walker.ConditionalGoto((Self.ItemCount(237) < ESTMana) or (Self.ItemCount(7642) < MaxHealth) or (Self.ItemCount(AmmoID) < ESTAmmo), "Resupply", "ToHunt")
		
	elseif (labelName == "bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(237), 0)*80
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(7642), 0)*190
		local withdrawAmmo = math.max(MaxAmmo - Self.ItemCount(AmmoID), 0)*AmmoPrice
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawAmmo + withdrawSoftboots)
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
		Self.DepositItems({10384, 0}, {10386, 0}, {10387, 0}, {10388, 0}, {10411, 0}, {10455, 0})
		Self.DepositItems({3071, 1}, {3313, 1}, {11703, 1}, {11702, 1}, {5904, 1})
		Self.DepositItems({10439, 2}, {3556, 2})
		Self.DepositItems({3428, 3}, {8043, 3}, {3037, 3}, {3065, 3})
		Self.DepositItems({3061, 4}, {3732, 4}, {238, 4}, {10444,4}, {3032, 4}, {10418, 4}, {10408, 4}, {5881, 4}, {5876, 4}, {10415, 4}, {10416, 4}, {10413, 4}, {10414, 4}, {10419, 4}, {3028, 4}, {3033, 4}, {10279, 4}, {281, 4}, {236, 4}, {239, 4}, {10417, 4})
		wait(1500,1900)
		
	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(237) < MaxMana) or (Self.ItemCount(7642) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(237) < MaxMana) then
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
			end
			if (Self.ItemCount(7642) < MaxHealth) then
				BuyItems(7642, MaxHealth)
				wait(500)
			end
			wait(200, 500)
		end
		Walker.Start()

	elseif (labelName == "buyammo") then
		Walker.Stop()
		Self.SayToNpc({"hi", "trade"}, 65)
		wait(1000)
		if (Self.ItemCount(AmmoID) < (MaxAmmo)) then
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
		end
		Walker.Start()
	
	elseif (labelName == "checkstamina") then
		if (LogoutStamina) and (Self.Stamina() <= MinStamina) then
			gotoLabel("nostamina")
		else
			gotoLabel("havestamina")
		end
	
	elseif (labelName == "adstone") then
		if (Self.ItemCount(16277) > 0) then
			gotoLabel("usestone")
		else
			Self.SayToNpc({"hi", "adventurer stone", "yes"}, 65)
		end
		
	elseif (labelName == "usestone") then
		if (Self.ItemCount(16277) > 0) then
			Self.UseItem(16277)
		else
			gotoLabel("adstone")
		end
	
	elseif (labelName == "checkskill") then
		if (Sword) then
			Self.UseItemFromGround(32196, 32292, 7)
		elseif (Axe) then
			Self.UseItemFromGround(32198, 32292, 7)
		elseif (Club) then
			Self.UseItemFromGround(32200, 32292, 7)
		elseif (Distance) then
			Self.UseItemFromGround(32202, 32292, 7)
		elseif (Magic) then
			Self.UseItemFromGround(32204, 32292, 7)
		end
		
	elseif (labelName == "NoSofts") then
		print([[Back to PG]])
		
	elseif (labelName == "LooterOff") then
		Looter.Stop()
		
	elseif (labelName == "LooterOn") then
		Looter.Start()
		
	elseif (labelName == "CheckSell") then
		if (SellStuff == true) then
			gotoLabel("Selldoor")
		else
			gotoLabel("NoSell")
		end
		
	elseif (labelName == "SellItems") then
		if (SellItems) then
			Walker.Stop()
			Self.SayToNpc({"Hi", "Trade"}, 65)
			wait(1500)
			Self.ShopSellAllItems(10385)
			wait(1000)
			Self.ShopSellAllItems(10323)
			wait(1000)
			Self.ShopSellAllItems(10390)
			wait(1000)
			Self.ShopSellAllItems(10387)
			wait(1000)
			Self.ShopSellAllItems(10384)
			wait(1000)
			Self.ShopSellAllItems(10388)
			wait(1000)
			Self.ShopSellAllItems(10386)
			wait(1000)
			Self.ShopSellAllItems(10418)
			wait(1000)
			Self.ShopSellAllItems(10416)
			wait(1000)
			Self.ShopSellAllItems(10408)
			wait(1000)
			Self.ShopSellAllItems(10392)
			wait(1000)
			Walker.Start()
		end	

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