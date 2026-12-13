--------------------------------
---------- Banuta -1 -----------
----By Xiaospike & Joshwa534----
------------Enjoy!!!------------
--------------------------------

--[[
100% AFK Banuta -1 for Mages Youtube:
http://www.youtube.com/watch?v=z2W3a3PY5YI
]]

----------- DP SETUP -----------
-- [DP 1] - Stackables
-- [DP 2] - Blue Djinn
-- [DP 3] - Green Djinn
-- [DP 4] - Rashid

----------- BP SETUP -----------
-- [BP 1] - Main
-- [BP 2] - Supplies
-- [BP 3] - Rares
-- [BP 4] - Product
-- [BP 5] - Rings

-------- REFILL SETTINGS --------
MinMana = 150 --- How many mana potions until you leave the hunt?
MaxMana = 600 --- How many mana potions you begin the hunt with?

MinSD = 90 --- How many Sudden Death Runes until you leave the hunt?
MaxSD = 400 --- How many Sudden Death Runes begin the hunt with?
MinTS = 200 --- How many Sudden Death Runes until you leave the hunt?
MaxTS = 1000 --- How many Sudden Death Runes begin the hunt with?

--------- HUNT SETTINGS ---------
Frost = true --- Do you want to hunt the ice area?
AfterFrost = true --- Do you want to hunt past the ice area? If true, 'Frost' must also be true.

MinCap = 150 --- If you have less cap than this, your character will exit the spawn.
Softboots = true --- Do you want to use softboots?
BootsID = 3079 --- What is the ID of your default boots?
DropGold = true --- Do you want to drop gold on the ground if below 100 capacity?
DropFlask = true --- Do you want to drop empty flasks on the ground if below 150 capacity?

--------- SUPPLY SETTINGS ---------
SupplyBP = 2869 --- Item ID of your potions backpack.
HideEquipment = true --- Do you want to minimize your equipment?
mainBP = "Beach Backpack" --- Name of Main Backpack
manaBP = "Blue Backpack" --- Name of backpack with Mana Potions
lootBP = "Golden Backpack" --- Name of Backpack for Loot
cpBP = "Fur Backpack" --- Name of Backpack for Creature Products
ringBP = "Backpack" --- Name of Backpack for Gold

LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 1400 --- How much stamina do you want to log out at? (60 = 1 hour)
Skill = 'magic' --- What skill do you want to train? (sword, club, axe, distance, magic)
PZZone = true

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

function onWalkerSelectLabel(labelName)
	if (labelName == "Start") then
		if (HideEquipment) then
			Client.HideEquipment()
			wait(1000)
		end
		Self.CloseContainers()
		wait(200, 400)
		Self.OpenMainBackpack(true):OpenChildren({manaBP, true}, {lootBP, true}, {cpBP, true}, {ringBP, true})
		wait(200, 400)
		if Container.New(mainBP).isOpen() and Container.New(ringBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
		else
			gotoLabel("start")
		end
	
	elseif (labelName == "Checker") then
		Walker.ConditionalGoto((Self.ItemCount(238) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(3155) <= MinSD) or (Self.ItemCount(3202) <= MinTS) or ((LogoutStamina) and (Self.Stamina() < MinStamina)), "Leave", "KeepHunting")

	elseif (labelName == "CheckSupply") then
		if (Self.ItemCount(238) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(3155) <= MinSD) or (Self.ItemCount(3202) <= MinTS) or ((LogoutStamina) and (Self.Stamina() < MinStamina)) then 
			Walker.Goto("Leave")
		end	

	elseif (labelName == "CheckFrost") then
		Walker.ConditionalGoto((Frost) and (Self.ItemCount(238) > MinMana) and (Self.Cap() > MinCap) and (Self.ItemCount(3155) > MinSD) and (Self.ItemCount(3202) > MinTS), "Frost", "NoFrost")

	elseif (labelName == "CheckAFrost") then
		Walker.ConditionalGoto((AfterFrost) and (Self.ItemCount(238) > MinMana) and (Self.Cap() > MinCap) and (Self.ItemCount(3155) > MinSD) and (Self.ItemCount(3202) > MinTS), "AfterFrost", "NoAFrost")		

	elseif (labelName == "CheckStuff") then
		local ESTMana = (MaxMana - 20)
		Walker.ConditionalGoto((Self.ItemCount(238) < ESTMana) or (Self.ItemCount(3155) < MaxSD) or (Self.ItemCount(3202) < MinTS), "Resupply", "ToHunt")
		
	elseif (labelName == "Deposit") then
		Walker.Stop()
		if (HideEquipment) then
			Client.HideEquipment()
			wait(1000)
		end
		Self.UseItemFromGround(33196, 32874, 7)
		wait(1000)
		dofile("Item IDs Test.Lua")
		Self.SortItems({BootsOfHaste,BDBP},{RoyalHelmet,BDBP},{CrownArmor,BDBP})
		Self.SortItems({KnightArmor,GDBP},{WarriorHelmet,GDBP})
		Self.SortItems({MercenarySword,RBP},{TerraAmulet,RBP},{MedusaShield,RBP})
		Self.SortItems({ZaoanRobe,CPTH},{Drakinata,CPFR},{BrokenHalbard,CPFR},{SnakeSkin,CPVN})
		Self.SortItems({GiantShrimp,OM},{FishFin,OS},{SoulStone,ON})

	elseif (labelName == "Bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(238), 0)*120
		local withdrawSDs = math.max(MaxSD - Self.ItemCount(3155), 0)*108
		local withdrawTSs = math.max(MaxTS - Self.ItemCount(3202), 0)*37
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local TravelMoney = 2000
		local totalmoneyneeded = (withdrawManas + withdrawSDs + withdrawTSs + withdrawSoftboots + TravelMoney)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
		end  
		wait(2000)
		Walker.Start()		

	elseif (labelName == "SwordBreaker") then
		loadSettings("[Mage] Banuta Anti-Stuck", "Targeting")
		Targeting.Start()
		setLooterEnabled(false)
		Self.Cast("Utani Gran Hur")
		print([[
		Operation Sword Breaker
		!!! DO NOT SAVE YOUR SETTINGS AT THIS POINT IN TIME !!!!]])	

	elseif (labelName == "Firestorm") then
		loadSettings("[Mage] Banuta -1", "Targeting")
		Targeting.Start()
		Looter.Start()
		print([[
		Targeting Enabled...
		Looter Enabled...
		It is safe to save your settings now.]])
	
	elseif (labelName == "Potions") then
		Walker.Stop()
		if (Self.ItemCount(238) < MaxMana) or (Self.ItemCount(3155) < MaxSD) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(238) < MaxMana) then
				BuyItems(238, MaxMana)
				wait(250)
				BuyItems(238, MaxMana)
				wait(250)
				BuyItems(238, MaxMana)
				wait(250)
				BuyItems(238, MaxMana)
				wait(250)
				BuyItems(238, MaxMana)
				wait(250)
			end
			MoveYourShit(238, SupplyBP)
			wait(1000)
			if (Self.ItemCount(3155) < MaxSD) then
				BuyItems(3155, MaxSD)
				wait(250)
			end
			MoveYourShit(3155, SupplyBP)
			wait(1000)
		end
		Walker.Start()
	
	elseif (labelName == "Runes") then
		Walker.Stop()
		if (Self.ItemCount(3202) < MaxTS) then
			Self.SayToNpc({"hi", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(3202) < MaxTS) then
				BuyItems(3202, MaxTS)
				wait(250)
				BuyItems(3202, MaxTS)
				wait(250)
				BuyItems(3202, MaxTS)
				wait(250)
				BuyItems(3202, MaxTS)
				wait(250)
				BuyItems(3202, MaxTS)
				wait(250)
				BuyItems(3202, MaxTS)
				wait(250)
				BuyItems(3202, MaxTS)
				wait(250)
			end
			MoveYourShit(3202, SupplyBP)
			wait(1000)
		end
		Walker.Start()
			
	elseif (labelName == "CheckSB")then
		Walker.Stop()
		if (Softboots == true) and (Self.ItemCount(6530) > 0) then
			gotoLabel("RefillSB")
		else
			gotoLabel("NoSB")
		end
		Walker.Start()

	elseif (labelName == "KeepHunting") then
		PZZone = false
	
	elseif (labelName == "Leave") then
		PZZone = true
	
	elseif (labelName == "CheckStamina") then
		if (LogoutStamina) and (Self.Stamina() <= MinStamina) then
			gotoLabel("NoStamina")
		else
			gotoLabel("HaveStamina")
		end
	
	elseif (labelName == "CheckSkill") then
		if Skill == 'sword' then
			Self.UseItemFromGround(32641, 32793, 7)
		elseif Skill == 'axe' then
			Self.UseItemFromGround(32633, 32800, 7)
		elseif Skill == 'club' then
			Self.UseItemFromGround(32637, 32800, 7)
		elseif Skill == 'distance' then
			Self.UseItemFromGround(32633, 32793, 7)
		elseif Skill == 'magic' then
			Self.UseItemFromGround(32641, 32795, 7)
		end
	end
end

----------------------- Modules ----------------------

if DropGold then
	Module.New("drop-gold", function(module)
		if (Self.ItemCount(3031) > 0) and (Self.Cap() <= 100) then
	        Self.DropItem(Self.Position().x, Self.Position().y, Self.Position().z, 3031)
	    end
	    module:Delay(1000)
	end)
end

local flasks = {283, 284, 285}
if DropFlask then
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
    if (Self.ManaPercent() <= 85) and (Self.Feet().id ~= 3549) and (Self.ItemCount(6529) > 0) and (not PZZone) then
        Self.Equip(6529, "feet")
        module:Delay(1000)
    elseif (Self.ManaPercent() >= 95) or (Self.Feet().id == 6530) and (Self.Feet().id ~= BootsID) or PZZone then
        Self.Equip(BootsID, "feet")
        module:Delay(1000)
    end
end)

Module.New('equip rings', function(module)
    local Backpack = Container.GetByName(ringBP)
    if (Self.Ring().id ~= 3100) and (Self.Ring().id ~= 3089) then
        for Spot = 0, Backpack:ItemCount() do
            local Ring = Backpack:GetItemData(Spot)
            if (Ring.id == 3098) then
                Backpack:MoveItemToEquipment(Spot, "ring")
			elseif (Ring.id == 3052) then
                Backpack:MoveItemToEquipment(Spot, "ring")
            end
        end
	end
	module:Delay(1000)
end)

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

function Self.SortItems(...)
    local function depositToChildContainer(fromCont, fromSpot, parent, slot)
        local bid = parent:GetItemData(slot).id
        if(Item.isContainer(bid))then -- valid container
            parent:UseItem(slot, true) -- open backpack on the slot
            wait(500, 900)
            local child = Container.GetLast() -- get the child opened backpack
            if(child:ID() == bid)then -- the child bp id matches the itemid clicked; failsafe
                local bic = child:ItemCount()
                if(child:ItemCapacity() == bic)then -- backpack is full, even closer
                    local fic = fromCont:ItemCount()
                    fromCont:MoveItemToContainer(fromSpot, child:Index(), bic - 1)
                    wait(500, 900)
                    if(fic > fromCont:ItemCount())then -- item moved successfully
                        return {child:Index(), bic - 1}
                    else -- failed to move, recurse further
                        return depositToChildContainer(fromCont, fromSpot, child, bic - 1)
                    end
                end
            end
        end
        return false
    end

    setBotEnabled(false) -- turn off walker/looter/targeter

    local indexes = Container.GetIndexes() -- store open indexes so we only loop through backpacks we had open before we started depositing
    local depot = Self.OpenHomeDepot()
    if (depot) then -- did we open depot?
		local items = {}
		for i = 1, #arg do
			local data = arg[i]
			newitem = {}
			if (type(data) == 'table') then
				newitem[1] = Item.GetItemIDFromDualInput(data[1])
				newitem[2] = data[2]
			else
				newitem[1] = Item.GetItemIDFromDualInput(data)
				newitem[2] = 0
			end
			items[i] = newitem
		end
    
        local bp = Container.GetFirst()
        local children = {}
        while(bp:isOpen())do
            if table.contains(indexes, bp:Index())then
                local name = bp:Name()
                if(name ~= "Golden Bag") and (name ~= "Demon Backpack")then
                    local offset = 0
                    for spot = 0, bp:ItemCount() - 1 do -- loop through all the items in loot backpack
                        local item = bp:GetItemData(spot - offset)
                        local data = table.contains(items, item.id, 1)
                        if (data) then -- the item is in the deposit list
                            local slot = data[2] -- which depot slot to deposit to
                            local depositCont, depositSlot = depot, slot
                            local child = children[slot + 1]
                            if(child)then -- we have already recursed to a child for this slot
                                depositCont, depositSlot = Container.GetFromIndex(child[1]), child[2]
                            elseif(not Container.GetByName("Demon Backpack"):isOpen())then -- this slot has not been recursed AND depot is closed :(
                                local reopen = Self.OpenHomeDepot() -- try to reopen depot
                                if(reopen)then -- if successful
                                    depot = reopen -- register our new depot =D
                                    depositCont = depot -- pass to our move function
                                end
                            end
                            local bpc = bp:ItemCount()
                            bp:MoveItemToContainer(spot - offset, depositCont:Index(), depositSlot)
                            wait(600, 1500)
                            if(bpc > bp:ItemCount())then -- item moved successfully
                                offset = offset + 1 -- we took an item out, the ones afterwards will shift back one
                            else -- item did not move succesfully
                                local cont = depositToChildContainer(bp, spot - offset, depositCont, depositSlot) -- try to move in child containers
                                if(cont)then -- deposited item successfully
                                    children[slot + 1] = cont
                                    offset = offset + 1 -- we took an item out, the ones afterwards will shift back one
                                else
                                    children[slot + 1] = nil
                                end
                            end
                        end
                    end
                end
            end
            bp = bp:GetNext() -- next backpack
        end
    end
    setBotEnabled(true)
    delayWalker(2500)
end

function Self.OpenHomeDepot()
    delayWalker(5000)
	local locker, depot = Container.GetByName("Golden Bag"), Container.GetByName("Demon Backpack")
	if (depot:isOpen()) then -- depot is already open
		return depot
	end
	if (not locker:isOpen()) then -- depot is not open
		Self.UseItemFromGround(33196, 32874, 7)
		wait(1200,1400)
		locker = Container.GetByName("Golden Bag")
	end
    if (locker:isOpen()) then  -- if the locker opened successfully
        locker:UseItem(0, true) -- open depot
        wait(1000, 1400)
        depot = Container.GetByName("Demon Backpack")
        if (depot:isOpen()) then  -- if the depot opened successfully
            return depot
        end
    end
    return false
end

function Self.ItemCount(itemid, container, countEquipment)
	if (countEquipment == nil) then countEquipment = true end
	
	itemid = Item.GetItemIDFromDualInput(itemid)
    if (container) then -- count specific container
        return Container.GetByName(container):CountItemsOfID(itemid) or 0
    end
    local value = 0
    if (countEquipment) then
        local slots = {Self.Head, Self.Armor, Self.Legs, Self.Feet, Self.Amulet, Self.Weapon, Self.Ring, Self.Shield, Self.Ammo}
        for i = 1, #slots do -- count slots
            local slot = slots[i]()
            if(slot.id == itemid)then
                value = value + math.max(slot.count, 1)
            end
        end
    end
    
    if (container == nil) then -- count everything
        local cont = Container.GetFirst()
        while (cont:isOpen()) do
            value = value + cont:CountItemsOfID(itemid)
            cont = cont:GetNext()
        end
    end
    return value
end