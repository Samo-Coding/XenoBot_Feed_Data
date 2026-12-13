----------------------[[ NAKUU.TK ]]----------------------
-------------------[[ YALAHAR QUARAS ]]-------------------

---------------------[[ BACKPACKS ]]----------------------
--				[1] Main Backpack (Default: Backpack)
--				[2] Creature Products Backpack (Default: Green Backpack)
--				[3] Loot Backpack (Default: Blue Backpack)
--				[4] Gold Backpack (Default: Golden Backpack)
--				[5] Supplies Backpack (Default: Pirate Backpack)

----------------------[[ DEPOSIT ]]-----------------------
--				[1] Backpack (Creature Products)
--				[2] Backpack (Rares)

----------------------[[ SETTINGS ]]----------------------

-- CAP AND STAMINA
minimumCap = 100  -- Leaves spawn if below MinimumCap
LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 1080 --- How much stamina do you want to log out at? (60 = 1 hour)
------------- ONLY PICK ONE -------------
Sword = false --- Do you want to train sword fighting?
Axe = false --- Do you want to train axe fighting?
Club = false --- Do you want to train club fighting?
Distance = false --- Do you want to train distance fighting?
Magic = true --- Do you want to train Magic level?

-- SUPPLIES
manaID = 238  -- ID of Mana Potions
manaPots = 400  -- Amount of Mana Potions
manaMin = 150 -- Min amount of Mana Potions
manaPrice = 120  -- Price of Mana Potions

runeID = 3202  -- ID of Rune
runeAmount = 1000 -- Amount of Runes to buy
runeMin = 50  -- Minimum amount of Runes before leaving spawn
runePrice = 37 -- Price of Rune

withdrawRunes = false -- Set 'true' to withdraw runes from depo (3rd backpack) otherwise it will buy from NPC

-- BACKPACKS
mainBP = "Backpack Of Holding"	-- Name of Main Backpack
stackBP = "Camouflage Backpack"	-- Name of Backpack for Creature Products
lootBP = "Brocade Backpack"	-- Name of Backpack for Loot
goldBP = "Blue Backpack"	-- Name of Backpack for Gold
manaBP = "Golden Backpack"	-- Name of backpack with Mana Potions and Runes

-- SOFT BOOTS
Softboots = true --- Do you want to use SoftBoots?
ManaToEquip = 80 -- Mana Percent to equip soft boots
ManaToNormal = 95 -- Mana Percent to equip normal boots
NormalBoots = 3079 -- ID of your normal boots.

-- HUNTING
HardCoreRoom = false
DropVials = true
DropGold = true -- Drop Gold below 150 cap
-- LOAD [M-SPELLS] YALAHAR QUARAS LUA FOR EXORI CASTER

-------------------[[ END OF SETTINGS ]]------------------
------------------[[ DO NOT EDIT BELOW ]]-----------------

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onLabel")

    print("YALAHAR QUARAS. CHECK OUT WWW.NAKUU.TK FOR MORE SCRIPTS.")
    wait(2000)

local PZZone = true
local CheckForStealth = false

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
			if (Self.ItemCount(manaID) < manaPots) or (Self.ItemCount(runeID) < runeAmount) then
				Self.SayToNpc({"trade"}, 65)
				wait(200, 400)
				if (Self.ItemCount(manaID) < manaPots) then
					Self.ShopBuyItemsUpTo(manaID, manaPots)
					wait(200, 400)
				end
				if (Self.ItemCount(runeID) < runeAmount) then
					Self.ShopBuyItemsUpTo(runeID, runeAmount)
					wait(200, 400)
				end
			end
		end

	elseif(label == "RunesNPC") then
		if (Self.ItemCount(runeID) < runeAmount) then
			Self.SayToNpc({"hi", "trade"}, 65)
			wait(200, 400)
			Self.ShopBuyItemsUpTo(runeID, runeAmount)
			wait(200, 400)
		end
	
	elseif(label == "CheckSofts") then
		if Softboots and Self.ItemCount(6530) > 0 then
			gotoLabel("GoSofts")
		else
			gotoLabel("SkipSofts")
		end
	
	elseif(label == "CheckSupplies") then
		if (Self.ItemCount(manaID) < manaPots) or (Self.ItemCount(runeID) < runeAmount) or (Softbotos and Self.ItemCount(6530) > 0) then
			gotoLabel("Resupply")
		else
			PZZone = false
			CheckForStealth = true
		end

	elseif(label == "CheckRunes") then
		if (Self.ItemCount(runeID) < runeAmount) then
			gotoLabel("GoEdron")
		else
			gotoLabel("SkipRunes")
		end
		
	elseif(label == "Check") then
		if (Self.Cap() < minimumCap) or (Self.ItemCount(manaID) < manaMin) or (Self.ItemCount(runeID) < runeMin) then
			gotoLabel("Leave")
			PZZone = true
			CheckForStealth = false
			print("Leaving Cave")
		else
			gotoLabel("Continue")
			PZZone = false
			CheckForStealth = true
		end

	elseif(label == "CheckHC") then
		if (HardCoreRoom) then
			gotoLabel("GoHC")
		else
			gotoLabel("SkipHC")
		end
		
	elseif(label == "Backpacks") then
		Client.HideEquipment()
			
		Self.CloseContainers()
		wait(200, 400)
		Self.OpenMainBackpack(true):OpenChildren({stackBP, true}, {lootBP, true}, {goldBP, true}, {manaBP, true})
		wait(200, 400)
		if Container.New(mainBP).isOpen() and Container.New(stackBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(goldBP).isOpen() and Container.New(manaBP).isOpen() then
			print("Backpacks opened successfully")
		else
			gotoLabel("Backpacks")
		end
		
	elseif (label == "checkstamina") then
		if (LogoutStamina) and (Self.Stamina() <= MinStamina) then
			gotoLabel("nostamina")
		else
			gotoLabel("havestamina")
		end
				
	elseif (label == "checkskill") then
		if (Sword) then
			Self.UseItemFromGround(32782, 31251, 5)
		elseif (Axe) then
			Self.UseItemFromGround(32784, 31251, 5)
		elseif (Club) then
			Self.UseItemFromGround(32786, 31251, 5)
		elseif (Distance) then
			Self.UseItemFromGround(32788, 31251, 5)
		elseif (Magic) then
			Self.UseItemFromGround(32790, 31251, 5)
		end
	
	elseif(label == "CheckWithdraw") then
		if withdrawRunes then
			gotoLabel("Withdraw")
		else
			gotoLabel("ToBank")
		end

	elseif(label == "Withdraw") then
		if Self.ItemCount(runeID) < runeAmount then
			Self.ReachDepot()
			Self.WithdrawItems(2, {runeID, 0, (runeAmount - Self.ItemCount(runeID, 0))})
		end

	elseif(label == "Deposit") then
		Self.ReachDepot()
		Self.DepositItems({3029, 0}, {11487, 0}, {11488, 0}, {11489, 0}, {11491, 0}, {3028, 0}, {3030, 0}, {11490, 0}, {5895, 0}, {3033, 0}, {3027, 0}, {3032, 0}, {3026, 0}, {3028, 0})
		Self.DepositItems({3073, 1}, {3370, 1}, {3369, 1}, {3567, 1}, {3381, 1}, {824, 1}, {12318, 1}, {5741, 1}, {7383, 1})
		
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
		local withdrawHealth = ((runeAmount-Self.ItemCount(runeID))*runePrice)
		if withdrawHealth < 0 then
			withdrawHealth = 0
		end
		local withdrawSofts = 0
		if (Softboots) then
			withdrawSofts = Self.ItemCount(6530)*10000
		end
		local withdraw = withdrawMana + withdrawHealth + withdrawSofts + 1500
		if (withdraw > 0 )then
			Self.SayToNpc({"withdraw " .. withdraw, "yes", "balance"}, 65)
		end
		
	end
end

-- MODULES
if DropGold then
	Module.New("drop-gold", function(module)
		if (Self.ItemCount(3031) > 0) and (Self.Cap() < 200) then
	        Self.DropItem(Self.Position().x, Self.Position().y, Self.Position().z, 3031)
	    end
	    module:Delay(1000)
	end)
end

Module.New("Move-Potions-Bolts", function(module)
	if Self.ItemCount(runeID) >= 1 or Self.ItemCount(manaID) >= 1 then
		local MoveManasBP = Container.New(manaBP)
		local containers = Container.GetAll()
		for i=1 , #containers do
			local c = Container.New(containers[i])
			for spot = 0, c:ItemCount() do
				local item = c:GetItemData(spot)
				if (item.id == runeID and c:Name() ~= manaBP) then
					c:MoveItemToContainer(spot, MoveManasBP:Index(), 0)
					wait(500)                   
					break
				elseif (item.id == manaID and c:Name() ~= manaBP) then
					c:MoveItemToContainer(spot, MoveManasBP:Index(), 0)
					wait(500)                   
					break
				end				
			end
		end
	end
	module:Delay(2000)
end)

local flasks = {283, 284, 285}
if DropVials then
	Module.New('vial dropper', function(module)
		local vialIndex = -1
		for i = 0, #Container.GetAll() do
			local c = Container.New(i)
			for s = 0, c:ItemCount() do
				local item = c:GetItemData(s)
				if table.contains(flasks, item.id) then
					vialIndex = c:Index()
					break
				end
			end
			if vialIndex > 0 then
				break
			end
		end
		local vialBp = Container.New(vialIndex)
		if Self.Cap() < 200 or vialBp:EmptySlots() < 3 then
			for s = 0, vialBp:ItemCount() do
				local item = vialBp:GetItemData(s)
				if table.contains(flasks, item.id) then
					vialBp:MoveItemToGround(s, Self.Position().x, Self.Position().y, Self.Position().z, 100)
					return
				end
			end
		end
		module:Delay(60000)
	end)
end

Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end
Module.New('equip softs', function(module)
    if (Self.ManaPercent() <= ManaToEquip) and (Self.Feet().id ~= 3549) and (Self.ItemCount(6529) > 0) and (not PZZone) then
        Self.Equip(6529, "feet")
        module:Delay(1000)
    elseif (Self.ManaPercent() >= ManaToNormal) or (Self.Feet().id == 6530) and (Self.Feet().id ~= NormalBoots) or PZZone then
        Self.Equip(NormalBoots, "feet")
        module:Delay(1000)
    end
	
end)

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