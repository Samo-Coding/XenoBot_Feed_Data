----------------------[[ NAKUU.TK ]]----------------------
----------------------[[ STAMPORS ]]----------------------

---------------------[[ BACKPACKS ]]----------------------
--				[1] Main Backpack (Default: Backpack)
--				[2] Supplies Backpack (Default: Pirate Backpack)
--				[3] Creature Products Backpack (Default: Green Backpack)
--				[4] Loot Backpack (Default: Blue Backpack)
--				[5] Gold Backpack (Default: Golden Backpack)

----------------------[[ DEPOSIT ]]-----------------------
--				[1] Backpack (Creature Products)
--				[2] Backpack (Rares)

----------------------[[ SETTINGS ]]----------------------

-- CAP AND STAMINA
minimumCap = 150  -- Leaves spawn if below MinimumCap
staminaLogout = true  -- Logout if less than 16h stamina (true/false)

-- POTIONS
manaID = 238  -- ID of Mana Potions
manaPots = 500  -- Amount of Mana Potions
manaMin = 150 -- Min amount of Mana Potions
manaPrice = 120  -- Price of Mana Potions

-- BACKPACKS
mainBP = "Beach Backpack"	-- Name of Main Backpack
manaBP = "Blue Backpack"	-- Name of backpack with Mana Potions
cpBP = "Camouflage Backpack"	-- Name of Backpack for Creature Products
lootBP = "Purple Backpack"	-- Name of Backpack for Loot
goldBP = "Fur Backpack"	-- Name of Backpack for Gold

-- HUNTING
Shortcut = true --- Have you completed Mortal Kombat? (Mission 10)
Softboots = true --- Do you use softboots?
HardCore = true

-------------------[[ END OF SETTINGS ]]------------------
------------------[[ DO NOT EDIT BELOW ]]-----------------

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onLabel")

    print("STAMPORS. CHECK OUT WWW.NAKUU.TK FOR MORE SCRIPTS.")
    wait(2000)

local PZZone = true

function onLabel(label)
	if(label == "PotionsNPC") then
		if (Self.ItemCount(manaID) < manaPots) or (Self.Flasks() > 0) then
			Self.SayToNpc({"hi"}, 65)
			wait(200, 400)
			if (Self.Flasks() > 0) then
				tries = 1
				repeat
					Self.SayToNpc({"flasks", "yes"}, 65)
					tries = tries + 1
					wait(200, 400)
				until (Self.Flasks() <= 0 or tries > 10)
			end
			if (Self.ItemCount(manaID) < manaPots) then
				Self.SayToNpc({"trade"}, 65)
				wait(200, 400)
				if (Self.ItemCount(manaID) < manaPots) then
					Self.ShopBuyItemsUpTo(manaID, manaPots)
					wait(200, 400)
				end
			end
		end
	
	elseif(label == "checkshortcut") then
		Walker.ConditionalGoto((Shortcut), "shortcut", "noshortcut")
	
	elseif(label == "CheckSofts") then
		if Softboots and Self.ItemCount(6530) > 0 then
			gotoLabel("GoSofts")
		else
			gotoLabel("SkipSofts")
		end
	
	elseif(label == "CheckSupplies") then
		if (Self.ItemCount(manaID) < manaPots) then
			gotoLabel("Resupply")
		else
			gotoLabel("ToHunt")
			PZZone = false
		end

	elseif(label == "CheckHC") then
		if HardCore and (Self.ItemCount(manaID) > manaMin) then
			gotoLabel("GoHC")
		else
			gotoLabel("SkipHC")
		end
		
	elseif(label == "Check") then
		if (Self.Cap() < minimumCap) or (Self.ItemCount(manaID) < manaMin) then
			gotoLabel("Leave")
			PZZone = true
			print("Leaving Cave")
		else
			gotoLabel("Continue")
			PZZone = false
		end
		
	elseif(label == "CheckHCpos") then
		if (Self.Position().y < 31390) then
			gotoLabel("TeleportHC")
			print("Going Hardcore!")
		end
		
	elseif(label == "Backpacks") then
		Client.HideEquipment()
			
		Self.CloseContainers()
		wait(200, 400)
		Self.OpenMainBackpack(true):OpenChildren({manaBP, true}, {cpBP, true}, {lootBP, true}, {goldBP, true})
		wait(200, 400)
		if Container.New(mainBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(goldBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
			print("Backpacks opened successfully")
		else
			gotoLabel("Backpacks")
		end
		
	elseif(label == "Stamina") then
		if staminaLogout and (Self.Stamina() < 960) then
			print("Stamina is low, will logout in 15 minutes.")
			Walker.Stop()
		end
		
	elseif(label == "Deposit") then
		Self.ReachDepot()
		Self.DepositItems({12314, 0}, {12312, 0}, {12313, 0}, {9057, 0}, {236, 0})
		Self.DepositItems({3370, 1}, {7452, 1}, {3279, 1})
		
	elseif(label == "BankNPC") then
		Self.SayToNpc({"hi"}, 65)
		wait(200, 400)
		if (Self.Money() > 0) then
			Self.SayToNpc({"deposit all", "yes"}, 65)
		end
		local withdrawMana = ((manaPots-Self.ItemCount(manaID))*manaPrice)
		if withdrawMana < 0 then
			withdrawMana = 0
		end
		local withdrawSofts = 0
		if (Softboots) then
			withdrawSofts = Self.ItemCount(6530)*10000
		end
		local withdraw = withdrawMana + withdrawSofts + 1000
		if (withdraw > 0 )then
			Self.SayToNpc({"withdraw " .. withdraw, "yes", "balance"}, 65)
		end
	end
end

-- FUNCTIONS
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