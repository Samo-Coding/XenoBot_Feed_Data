---------------------------------
------- North Sea Serpents ------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

----------- BP SETUP ------------
-- [BP 1] - Main
-- [BP 2] - Potions
-- [BP 3] - Ammunition
-- [BP 4] - Products
-- [BP 5] - Rares
-- [BP 6] - Gold

----------- DP SETUP ------------
-- [DP 1] -- Rares
-- [DP 2] -- Products
-- [DP 3] -- Rings
-- [DP 4] -- Leviathan Loot (Tasker will be implemented)

---------- Settings ---------
local MinMana = 100 --- How many mana potions until you leave the hunt.
local MaxMana = 700 --- How many mana potions you begin the hunt with.

local MinHealth = 20 --- How many health potions until you leave the hunt.
local MaxHealth = 50 --- How many health potions you begin the hunt with.

local AmmoID = 15793 --- The item ID of the ammunition you will use.
local MinAmmo = 200 --- How much ammunition until you leave the hunt.
local MaxAmmo = 1300 --- How much ammunition you begin the hunt with.
local AmmoPrice = 20 --- How much does your ammunition cost.

--------- HUNT SETTINGS ---------
local GoldBP = 8860 --- Item ID of your gold backpack.
local MinCap = 100 ---- if less then script will exit spawn
local HuntLocation = 'both' --- Choose if you want to hunt the 'north' part or 'south' part or 'both' of North Sea Serpents

--------- EXTRA SETTINGS --------
local Softboots = true
local LogoutStamina = true --- Do you want to logout if low stamina?
local MinStamina = 1800 --- How much stamina do you want to log out at? (60 = 1 hour)
local Skill = 'distance' --- What skill do you want to train? (sword, club, axe, distance, magic)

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
    North Sea Serpents by Xiaospike & Joshwa534]])
    wait(5000)
	
function onWalkerSelectLabel(labelName)
	if (labelName == "CheckerN") then
		if (HuntLocation == 'north') then
			if (Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7642) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
				Walker.Goto("Leave")
			else
				Walker.Goto("KeepHuntingN")
			end	
		elseif (HuntLocation == 'both') then
			if (Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7642) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
				Walker.Goto("Leave")
			else
				Walker.Goto("KeepHuntingS")
			end	
		end
			
	elseif (labelName == "CheckerS") then
		if (HuntLocation == 'south') then
			if (Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7642) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
				Walker.Goto("Leave")
			else
				Walker.Goto("KeepHuntingS")
			end
		elseif (HuntLocation == 'both') then
			if (Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7642) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
				Walker.Goto("Leave")
			else
				Walker.Goto("CheckHunt")
			end
		end
		
	elseif (labelName == "checkmanaz") then
		if (Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7642) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
			Walker.Goto("Leave")
		end
		
	elseif (labelName == "checkstuff") then
		local ESTMana = (MaxMana-20)
		Walker.ConditionalGoto((Self.ItemCount(237) < ESTMana) or (Self.ItemCount(7642) < MaxHealth), "Resupply", "checksoft")
		
	elseif (labelName == "checksoft") then
		Walker.ConditionalGoto((Softboots) and (Self.ItemCount(6530) > 0), "RefillSofts", "NoSofts")

	elseif (labelName == "CheckHunt") then
		Walker.ConditionalGoto((HuntLocation == 'north'), "KeepHuntingN", "KeepHuntingS")
		
	elseif (labelName == "Go2Leave") then
        Walker.Goto("Leave")
		
	elseif (labelName == "Bank") then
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
		Self.DepositItems({8050,0},{823,0},{8043,0},{9303,0},{8083,0},{815,0},{3297,0},{8042,0})
		Self.DepositItems({3029,1},{238,1},{236,1},{3061,1},{9666,1})
		Self.DepositItems({3049,2},{3098,2})
		Self.DepositItems({7428,3},{9613,3})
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
		Creature.Follow("Robert")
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
	
	elseif (labelName == "checkskill") then
		if Skill == 'sword' then
			Self.UseItemFromGround(32247, 31064, 6)
		elseif Skill == 'axe' then
			Self.UseItemFromGround(32249, 31064, 6)
		elseif Skill == 'club' then
			Self.UseItemFromGround(32251, 31064, 6)
		elseif Skill == 'distance' then
			Self.UseItemFromGround(32246, 31066, 6)
		elseif Skill == 'magic' then
			Self.UseItemFromGround(32252, 31066, 6)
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