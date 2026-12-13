--------------------[[ PORT HOPE ]]----------------------
----------------------[[ HYDRAS ]]-----------------------

----------------------[[ SETTINGS ]]---------------------

-- CAP AND STAMINA
minimumCap = 200  -- Leaves spawn if below MinimumCap
staminaLogout = true  -- Logout if less than 16h stamina (true/false)

-- POTIONS
manaID = 237  -- ID of Mana Potions
manaPots = 400  -- Amount of Mana Potions
manaMin = 150 -- Min amount of Mana Potions
manaPrice = 80  -- Price of Mana Potions

-- AMMO
ammoID = 16141 -- Default: Prismatic Bolt
ammoAmount = 1100
ammoMin = 200
ammoPrice = 20

-- BACKPACKS
mainBP = "Dragon Backpack"	-- Name of Main Backpack
manaBP = "Blue Backpack"	-- Name of backpack with mana potions
lootBP = "Beach Backpack"	-- Name of loot backpack
goldBP = "Fur Backpack"	-- Name of backpack with gold
boltBP = "Red Backpack"	-- Name of backpack with bolts

lootDepoBP = 0	-- First backpack in depo for rare items
stackDepoBP = 1	-- First backpack in depo for stackable items

-- HUNTING
CastExori = true -- Exori Con
CastRecoverySpell = true -- "Utura Gran"
DropVials = true

-- SOFT BOOTS
local ManaToEquip = 90 -- Mana Percent to equip soft boots.
local NormalBoots = 3079 -- Item ID of your normal boots.
local Softboots = true --- Do you use softboots?

-------------------[[ END OF SETTINGS ]]-------------------
------------------------[[ DO NOT ]]-----------------------
---------------------[[ TOUCH BELOW ]]---------------------


Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onLabel")

print("Port Hope Hydras")
wait(1000)

-- WALKER_SELECTLABEL
function onLabel(labelName)
	if(labelName == "Deposit") then
		Walker.Stop()
		
		Self.ReachDepot()
		Self.DepositItems({10282, stackDepoBP}, {3029, stackDepoBP})
		Self.DepositItems({3369, lootDepoBP}, {3370, lootDepoBP}, {3392, lootDepoBP}, {3079, lootDepoBP}, {3436, lootDepoBP}, {3081, lootDepoBP})
		wait(1500,1900)
		
		Walker.Start()
	elseif(labelName == "Stamina") then
		if staminaLogout and (Self.Stamina() < 960) then
			print("Stamina is low, will logout in 15 minutes.")
			Walker.Stop()
		end
	elseif(labelName == "Backpacks") then
		Walker.Stop()
		
		Client.HideEquipment()
		--Self.CloseContainers()
		Container.Close(manaBP)
		Container.Close(lootBP)
		Container.Close(goldBP)
		Container.Close(boltBP)
		Container.GetFirst():OpenChildren({manaBP, true}, {lootBP, true}, {goldBP, true}, {boltBP, true})
		wait(1000)		
		Walker.Start()
		
	elseif(labelName == "BankNPC") then
		Walker.Stop()
		
		Self.SayToNpc({"Hi", "deposit all", "yes"}, 65)
		local withdrawMana = (manaPots-Self.ItemCount(manaID))*manaPrice
		if withdrawMana < 0 then
			withdrawMana = 0
		end
		local withdrawBolts = (ammoAmount-Self.ItemCount(ammoID))*ammoPrice
		if withdrawBolts < 0 then
			withdrawBolts = 0
		end
		local withdrawTotal = withdrawMana + withdrawBolts + 500
		if Softboots then
			withdrawTotal = withdrawTotal + 10000
		end
		if(withdrawTotal > 0) then
			Self.SayToNpc({"withdraw " .. withdrawTotal, "yes", "balance"}, 65)
		end
		
		Walker.Start()
		
	elseif(labelName == "CheckSofts") then
		if Softboots and Self.ItemCount(6530) > 0 then
			gotoLabel("GoSofts")
		else
			gotoLabel("SkipSofts")
		end
		
	elseif(labelName == "CheckBolts") then
		if Self.ItemCount(ammoID) >= ammoAmount then
			gotoLabel("SkipBolts")
		end
	
	elseif(labelName == "CheckPotions") then
		if Self.ItemCount(manaID) >= manaPots then
			gotoLabel("SkipPotions")
		end
	
	elseif(labelName == "CheckSupplies") then
		Walker.Stop()
		
		if Self.ItemCount(manaID) >= manaPots and Self.ItemCount(ammoID) >= ammoAmount then
			gotoLabel("SkipSupplies")
		else
			gotoLabel("Resupply")
		end
		
		Walker.Start()
	elseif(labelName == "BoltsNPC") then
		Walker.Stop()
		
		Self.SayToNpc({"hi", "trade"}, 65)
		wait(1000, 1500)
		
		if(Self.ItemCount(ammoID) < ammoAmount) then
			Self.ShopBuyItemsUpTo(ammoID, ammoAmount)
		end
		
		wait(1000, 1500)
		
		if(Self.ItemCount(ammoID) < ammoAmount) then
			Self.ShopBuyItemsUpTo(ammoID, ammoAmount)
		end
		
		Walker.Start()
	elseif(labelName == "PotionsNPC") then
		Walker.Stop()
		
		Self.SayToNpc({"hi", "vials", "yes", "trade"}, 65)
		repeat
			Self.SayToNpc({"vials", "yes"}, 65)
			wait(400, 600)
		until (Self.ItemCount(283) == 0 or Self.ItemCount(284) == 0 or Self.ItemCount(285) == 0)
		wait(1000, 1500)
		
		if(Self.ItemCount(manaID) < manaPots) then
			Self.ShopBuyItemsUpTo(manaID, manaPots)
		end
		
		wait(1000, 1500)
		
		if(Self.ItemCount(manaID) < manaPots) then
			Self.ShopBuyItemsUpTo(manaID, manaPots)
		end
		
		Walker.Start()
	elseif(labelName == "Check") then
		if (Self.ItemCount(manaID) < manaMin) or (Self.Cap() < minimumCap) or (Self.ItemCount(ammoID) < ammoMin) then
			gotoLabel("Leave")
		else
			gotoLabel("Continue")
		end
	end
end

-- MODULES
Module.New("Move-Potions-Bolts", function(module)
	if Self.ItemCount(ammoID) >= 1 or Self.ItemCount(manaID) >= 1 then
		local MoveBoltsBP = Container.New(boltBP)
		local MoveManasBP = Container.New(manaBP)
		local containers = Container.GetAll()
		for i=1 , #containers do
			local c = Container.New(containers[i])
			for spot = 0, c:ItemCount() do
				local item = c:GetItemData(spot)
				if (item.id == ammoID and c:Name() ~= boltBP) then
					c:MoveItemToContainer(spot, MoveBoltsBP:Index(), 0)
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

local targets = {"Hydra"}
if CastExori then
	Module.New("Exori Ico Strike", function(module)
		if Self.Mana() > 200 then
			local c = Creature.GetByID(Self.TargetID())
			if table.contains(targets, c:Name()) then
				if Self.TargetID() ~= 0 then
					if Self.CanCastSpell("Exori Con") then
					Self.Say("Exori Con")
					wait(2100, 2500)
					end
				end
			end
		end
		module:Delay(1000)
	end)
end

if CastRecoverySpell then
	Module.New('Recovery', function(module)
		local Player = Creature.New(Self.ID())
		if Player:HealthPercent() < 93 and Self.Mana() > 100 and Self.CanCastSpell("utura gran") then
			Self.Say("utura gran")
			module:Delay(60000)
		else
			module:Delay(1000)
		end
	end)
end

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
if SoftBoots then
	Module.New('equip softs', function(module)
		if (Self.ManaPercent() <= ManaToEquip) and (Self.Feet().id ~= 3549) and (Self.ItemCount(6529) > 0) then
			Self.Equip(6529, "feet")
			module:Delay(1000)
		elseif (Self.ManaPercent() >= ManaToEquip) or (Self.Feet().id == 6530) and (Self.Feet().id ~= NormalBoots) then
			Self.Equip(NormalBoots, "feet")
			module:Delay(1000)
		end
		
	end)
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