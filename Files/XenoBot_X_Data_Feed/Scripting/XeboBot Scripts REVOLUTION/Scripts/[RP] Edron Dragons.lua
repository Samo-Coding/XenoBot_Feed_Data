---------------------------------
------- Edron Dragon Lair --------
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
local MaxMana = 170 	--- How many mana potions you begin the hunt with?

local MinHealth = 10 	--- How many health potions until you leave the hunt?
local MaxHealth = 30 	--- How many health potions you begin the hunt with?

local GoldBP = 'Golden Backpack'
local SupplyBP = 'Purple Backpack'
local MinCap = 100 		--- If less then script will exit spawn.
local HideEquipment = true --- Do you want to minimize your equipment?

local AmmoID = 3450	--- What ammunition are you using?
local MinAmmo = 200		--- How much ammunition until you leave hunt?
local MaxAmmo = 700	--- How much ammunition do you begin the hunt with?
local AmmoPrice = 7	--- What is the price of your selected ammunition?

local Softboots = false --- Do you use softboots?

local LogoutStamina = true --- Do you want to logout if low stamina?
local MinStamina = 840 --- How much stamina do you want to log out at? (60 = 1 hour)
------------- ONLY PICK ONE -------------
local Skill = 'distance' --- What skill do you want to train? (sword, club, axe, distance, magic)

local Hardcore = false --- How Beast Are You? (Level 200+ if full spawn)

--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

print([[
~ Edron Dragon Lair ~
]])
	
function onWalkerSelectLabel(labelName)
	if (labelName == "checkHunt") then
		Walker.ConditionalGoto((Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(AmmoID) <= MinAmmo) or (Self.ItemCount(236) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "keepHunting")
		
		elseif (labelName == "Hardcore") then
		local BeastMana = (MinMana+20)
		local BeastAmmo = (MinAmmo+50)
		Walker.ConditionalGoto((Hardcore) and (Self.ItemCount(237) > BeastMana) and (Self.Cap() > MinCap) and (Self.ItemCount(236) > MinHealth) and (Self.ItemCount(AmmoID) > BeastAmmo) or ((LogoutStamina) and (Self.Stamina() < 840)), "GoHardcore", "NoHardcore")
		
	elseif (labelName == "CheckSB")then
		if (Softboots == true) and (Self.ItemCount(6530) > 0) then
			gotoLabel("RefillSB")
		else
			gotoLabel("NoSofts")
		end	
		
	elseif (labelName == "CheckStuff") then
		local ESTMana = (MaxMana - 10)
		local ESTAmmo = (MaxAmmo - 20)
		Walker.ConditionalGoto((Self.ItemCount(237) < ESTMana) or (Self.ItemCount(236) < MaxHealth) or (Self.ItemCount(AmmoID) < ESTAmmo), "Resupply", "ToHunt")
		
	elseif (labelName == "Bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(237), 0)*80
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(236), 0)*100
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

	elseif (labelName == "Deposit") then
		Walker.Stop()
		Self.ReachDepot()
		Self.DepositItems({3386, 0}, {7402, 0}, {7430, 0}, {7408, 0}, {818, 0}, {3010, 0})
		Self.DepositItems({3392, 1}, {3280, 1}, {3071, 1})
		Self.DepositItems({3428, 2}, {3416, 2}, {3322, 2}, {3297, 2})
		Self.DepositItems({5907, 3}, {7399, 3}, {7397, 3}, {7400, 3}, {7394, 3}, {5875, 3})
		Self.DepositItems({5896, 4}, {5894, 4}, {268, 4}, {5882, 4}, {3028, 4}, {9644, 4}, {3029, 4}, {5897, 4}, 
				{5948, 4}, {5902, 4}, {11457, 4}, {5920, 4}, {5877, 4}, {3061, 4}, {11469, 4}, {266, 4})
		wait(1500,1900)
		
	elseif (labelName == "Potions") then
		Walker.Stop()
		if (Self.ItemCount(237) < MaxMana) or (Self.ItemCount(236) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(237) < MaxMana) then
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
			end
			if (Self.ItemCount(236) < MaxHealth) then
				BuyItems(236, MaxHealth)
				wait(500)
			end
			wait(200, 500)
		end
		Walker.Start()

	elseif (labelName == "ammo") then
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
		end
		MoveYourShit(AmmoID, SupplyBP)
		wait(1000)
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
		if Skill == 'sword' then
			Self.UseItemFromGround(32196, 32292, 7)
		elseif Skill == 'axe' then
			Self.UseItemFromGround(32198, 32292, 7)
		elseif Skill == 'club' then
			Self.UseItemFromGround(32200, 32292, 7)
		elseif Skill == 'distance' then
			Self.UseItemFromGround(32202, 32292, 7)
		elseif Skill == 'magic' then
			Self.UseItemFromGround(32204, 32292, 7)
		end
		
	elseif (labelName == "NoSofts") then
		print([[Back to PG]])

	elseif (labelName == "openbp") then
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

function MoveYourShit(itemid, toBPname)
    local frombp = Container.GetFirst()
    local tobp = Container.GetByName(toBPname)
    while (frombp:CountItemsOfID(itemid) > 0) do
        for spot = 0, frombp:ItemCount() do
            local item = frombp:GetItemData(spot)
            if (item.id == itemid) then 
                frombp:MoveItemToContainer(spot, tobp:Index(), 0)
                wait(500)
                break
            end
        end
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