------------------------------
----Palace Ghastly Dragons----
------Brought to you by-------
-------------Roy--------------
------------------------------
--------- DP SETUP -----------
-- [DP 1] -- Cascade this.
-- [DP 2] -- Cascade this.
-- [DP 3] -- Cascade this.
-- [DP 4] -- Cascade this.
-- [DP 5] -- Cascade this.

--------- BP SETUP -----------
-- [BP 1] -- Main
-- [BP 2] -- Mana
-- [BP 3] -- Ammo
-- [BP 4] -- Rares
-- [BP 5] -- Rares
-- [BP 6] -- Products
-- [BP 7] -- Gold

--------- Backpacks -----------
mainBP = "Beach Backpack" --- Name of Main Backpack
manaBP = "Blue Backpack" --- Name of backpack with Mana Potions
ammoBP = "Jewelled Backpack" --- Name of Backpack for Ammunition
lootBP1 = "Brocade Backpack" --- Name of Backpack for Loot
lootBP2 = "Backpack" --- Name of Backpack for Loot
cpBP = "Red Backpack" --- Name of Backpack for Creature Products
goldBP = "Golden Backpack" --- Name of Backpack for Gold

------ REFILL SETTINGS -------
MinMana = 150 	--- How many mana potions until you leave the hunt?
MaxMana = 1100 	--- How many mana potions you begin the hunt with?

MinHealth = 20 	--- How many health potions until you leave the hunt?
MaxHealth = 70 	--- How many health potions you begin the hunt with?

GoldBP = 2871 --- Item ID of your gold backpack.
MinCap = 100 		--- If less then script will exit spawn.
HideEquipment = true --- Do you want to minimize your equipment?

AmmoID = 15793	--- What ammunition are you using?
MinAmmo = 300		--- How much ammunition until you leave hunt?
MaxAmmo = 1500	--- How much ammunition do you begin the hunt with?
AmmoPrice = 20	--- What is the price of your selected ammunition?

SellStuff = true --- Do you want to sell your Zao rares?
Shortcut = true --- Have you completed Mortal Kombat? (Mission 10)
Softboots = true --- Do you use softboots?

LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 2130 --- How much stamina do you want to log out at? (60 = 1 hour)
Skill = 'distance' --- What skill do you want to train? (sword, club, axe, distance, magic)

--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

print([[
~ Palace Ghastly Dragons ~
~ By Roy ~
]])
	
function onWalkerSelectLabel(labelName)
	if (labelName == "start") then
		if (HideEquipment) then
			Client.HideEquipment()
			wait(1000)
		end
		Self.CloseContainers()
		wait(200, 400)
		Self.OpenMainBackpack(true):OpenChildren({manaBP, true}, {ammoBP, true}, {lootBP1, true}, {lootBP2, true}, {cpBP, true}, {goldBP, true})
		wait(200, 400)
		if Container.New(mainBP).isOpen() and Container.New(goldBP).isOpen() and Container.New(lootBP1).isOpen() and Container.New(lootBP2).isOpen() and Container.New(ammoBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
			print("Backpacks opened successfully")
		else
			gotoLabel("start")
		end

	elseif (labelName == "checker") then
		Walker.ConditionalGoto((Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(AmmoID) <= MinAmmo) or (Self.ItemCount(7642) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "leave", "hunt")
	
	elseif (labelName == "checksupp") then
		Walker.ConditionalGoto((Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(AmmoID) <= MinAmmo) or (Self.ItemCount(7642) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "goleave", "gohunt")
		
	elseif (labelName == "checkshortcut") then
		Walker.ConditionalGoto((Shortcut), "shortcut", "noshortcut")
	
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
		wait(1500,1900)
		Self.DepositItems({10385, 0}, {10323, 0}, {10390, 0}, {3006, 0}, {10384, 0}, {10387, 0}, {812, 0}, {10388, 0}, {10451, 0},
		{10386, 0}, {813, 0}, {10392, 0})
		wait(1500,1900)
		Self.DepositItems({3071, 1}, {3370, 1}, {8895, 1}, {8896, 1}, {8894, 1})
		wait(1500,1900)
		Self.DepositItems({12549, 2}, {10398, 2}, {12307, 2}, {10438, 2}, {10439, 2}, {8043, 2}, {3038, 2})
		wait(1500,1900)
		Self.DepositItems({11454, 3}, {6499, 3}, {12309, 3}, {10449, 3}, {11658, 3}, {10310, 3}, {7643, 3}, {3030, 3}, {3032, 3},
		{10397, 3}, {10450, 3}, {239, 3}, {238, 3}, {5944, 3})
		wait(1500,1900)
		
	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(237) < MaxMana) or (Self.ItemCount(7642) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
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
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
			end
			wait(200, 500)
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
		
	elseif (labelName == "golure") then
		Targeting.Stop()
		Looter.Stop()

	elseif (labelName == "allsafe") then
		Targeting.Start()
		Looter.Start()

	elseif (labelName == "hunt") then
		loadSettings("[RP] Ghastly Dragons Palace", "Targeting")
		Targeting.Start()
		Looter.Start()
		
	elseif (labelName == "lure") then
		local count = getTargetCount(targetList)
		if(count)then
			if (count >= 1) then
				Targeting.Stop()
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("lurespot")
			end
		end

	elseif (labelName == "luremore") then
		if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
			gotoLabel("golure")
		else
			gotoLabel("leave")
		end
		
	elseif (labelName == "NoSofts") then
		print([[Back to PG]])
		
	elseif (labelName == "leave") then
		loadSettings("[RP] Ghastly Dragons Palace Route", "Targeting")
		Targeting.Start()
		Looter.Stop()
		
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
			Self.ShopSellAllItems(10385) -- zaoan helmet -->
			wait(1000)
			Self.ShopSellAllItems(10323) -- guardian boots -->
			wait(1000)
			Self.ShopSellAllItems(10390) -- zaoan sword -->
			wait(1000)
			Self.ShopSellAllItems(10384) -- zaoan armor -->
			wait(1000)
			Self.ShopSellAllItems(10387) -- zaoan legs -->
			wait(1000)
			Self.ShopSellAllItems(10388) -- drakinata -->
			wait(1000)
			Self.ShopSellAllItems(10386) -- zaoan shoes -->
			wait(1000)
			Self.ShopSellAllItems(10392) -- twin hooks -->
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
	
	elseif (labelName == "lootbps") then
		Walker.Stop()
		Container.Close(lootBP1)
		wait(1000)
		Container.GetFirst():OpenChildren(lootBP1)
		wait(1000)
		Container.GetByName(lootBP1):Minimize()
		wait(1000)
		Container.Close(lootBP2)
		wait(1000)
		Container.GetFirst():OpenChildren(lootBP2)
		wait(1000)
		Container.GetByName(lootBP2):Minimize()
		if (HideEquipment) then
			Client.HideEquipment()
			wait(1000)
		end
		Walker.Start()	
	end
end

----------------------- Functions ----------------------
function getTargetCount(targetList)
	local n = 0
	targetList = targetList or {"Ghastly Dragon"}
	for i = CREATURES_LOW, CREATURES_HIGH do
		local cid = Creature.GetFromIndex(i)
		if(cid:isValid() and cid:ID() ~= Self.ID())then
			if(cid:isOnScreen() and cid:isVisible() and cid:isAlive() and not cid:isPlayer())then
				if(table.find(targetList, cid:Name(), false) or (#targetList<1))then
					n = n + 1
				end
			end
		end
	end
	return n
end

Module.New("runaway", function(module)
	local count = getTargetCount(targetList)
	if(count)then
		if (count >= 4) then
			Targeting.Stop()
			Self.StopAttack()
			Looter.Stop()
			gotoLabel("leave")
		else
			wait(500)
		end
	end
	module:Delay(2000)
end)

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