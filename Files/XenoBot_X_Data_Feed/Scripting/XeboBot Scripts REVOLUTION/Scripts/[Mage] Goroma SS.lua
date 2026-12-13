---------------------------------------------------
-----------------------------------------------------
--       ___   __ _____           _       _        --
--      | \ \ / // ____|         (_)     | |       --
--      | |\ V /| (___   ___ _ __ _ _ __ | |_ ___  --
--  _   | | > <  \___ \ / __| '__| | '_ \| __/ __| --
-- | |__| |/ . \ ____) | (__| |  | | |_) | |_\__ \ --
--  \____//_/ \_\_____/ \___|_|  |_| .__/ \__|___/ --
--                                 | |             --
--                                 |_|             --
-----------------------------------------------------
-----------------------------------------------------

----------- BP SETUP ------------
-- [BP 1] - Main Backpack
-- [BP 2] - Mana Backpack
-- [BP 3] - Non-Stackable Backpack
-- [BP 4] - Stackable Backpack
-- [BP 5] - Gold Backpack (Cascaded)

---------- DEPOT SETUP -----------
-- [BP 1] - Stackables Backpack
-- [BP 2] - Non Stackables Backpack

---------------------------------------------------------------
------------------------  SETTINGS  ---------------------------
---------------------------------------------------------------
SoftBoots = false         		---- Do you use Softboots true/false
DropGold = true 				---- Do you want to drop gold on the ground if below 200 capacity?
PickID = 3456       			---- The item ID of the pick you use
LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 1400 --- How much stamina do you want to log out at? (60 = 1 hour)
------------- ONLY PICK ONE -------------
Sword = true --- Do you want to train sword fighting?
Axe = false --- Do you want to train axe fighting?
Club = false --- Do you want to train club fighting?
Distance = false --- Do you want to train distance fighting?
Magic = false --- Do you want to train Magic level?
---------------------------------------------------------------
MaxMPots = 1300                  ---- Amount of mana potions to refill
MinMPots = 100                  ---- If less then x MP, script will refill

MaxHPots = 30                   ---- Amount of Health potions to refill
MinHPots = 10                   ---- If less then x HP, script will refill

MinCap = 70                     ---- if less, script will refill

GoldBp = "brocade backpack"    	---- Backpack with gold

---------------------------------------------------------------
-------------  DO NOT CHANGE ANYTHING BELOW  ------------------
---------------------------------------------------------------

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

local info = [[
JXScripts: Forbidden Island Quaras
	By Avani]]

Targeting.Start()
Looter.Start()

function onWalkerSelectLabel(labelName)
	if (labelName == "Check") then
		Walker.ConditionalGoto((Self.ItemCount(268) <= MinMPots) or (Self.Cap() < MinCap) or (Self.ItemCount(239) <= MinHPots) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "Hunt")

	elseif (labelName == "InitialCheck") then
		Walker.ConditionalGoto((Self.ItemCount(268) >= MaxMPots) and (Self.ItemCount(239) >= MaxHPots), "GoHunt", "GoBank")

	elseif (labelName == "SuppliesCheck") then
		Walker.ConditionalGoto((Self.ItemCount(268) <= (MaxMPots*0.9)) and (Self.ItemCount(239) <= (MaxHPots*0.9)), "GoBank")

	elseif (labelName == "Bank") then
		local mpwith = (50*(MaxMPots-Self.ItemCount(268)))
		local hpwith = (190*(MaxHPots-Self.ItemCount(239)))
		local softwith = (11000*(Self.ItemCount(6530)))
		Walker.Stop()
		wait(500, 900)
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		Self.SayToNpc({"withdraw " .. (mpwith+softwith), "yes", "withdraw " .. hpwith, "yes", "withdraw " .. 1000, "yes", "balance"}, 65)
		wait(500, 900)
		Walker.Start()

	elseif (labelName == "Start") then
		print(info)
	elseif (labelName == "GoHunt") then
		print("Going under the sea!")

	elseif (labelName == "CheckSoft") then
		if (SoftBoots == true) and (Self.ItemCount(6530) > 0) then
			Walker.Goto("GoSoft")
		else 
			Walker.Goto("Start")
		end
	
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
		
	elseif (labelName == "ResetBp") then
		Walker.Stop()
		Container.Close(GoldBp)
		wait(1000)		
		Container.GetFirst():OpenChildren(GoldBp)
		wait(1000)
		Container.GetByName(GoldBp):Minimize()
		Walker.Start()

	elseif (labelName == "Potion") then
		Walker.Stop()
		if (Self.ItemCount(268) < MaxMPots) or (Self.ItemCount(239) < MaxHPots) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(268) < MaxMPots) then
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
				BuyItems(268, MaxMPots)
				wait(500)
			end
			if (Self.ItemCount(239) < MaxHPots) then
				BuyItems(239, MaxHPots)
				wait(500)
			end
			wait(200, 500)
		end
		Walker.Start()   

	elseif (labelName == "Deposit") then
		Walker.Stop()
		Self.ReachDepot()
		Self.DepositItems(
			{5895, 0},
			{11491, 0},
			{11490, 0},
			{11488, 0},
			{3028, 0},
			{3027, 0},
			{11489, 0},
			{3030, 0},
			{3032, 0},
			{3029, 0},
			{3033, 0},
			{3026, 0},
			{11487, 0},
			{3061, 0},
			{7643, 0},
			{9667, 0},
			{7642, 0},
			{3370, 1},
			{12318, 1},
			{3073, 1},
			{3098, 1},
			{3049, 1},
			{8063, 1},
			{8084, 1},
			{8083, 1},
			{8044, 1}
		)
	end
end

---------------------------------------------------------------
----------------------  FUNCTIONS  ----------------------------
---------------------------------------------------------------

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

function BuyItems(item, count) -- item = item id, count = how many you want to buy up to
	wait(900, 1200)
	if (Self.ItemCount(item) < count) then
		Self.ShopBuyItem(item, (count-Self.ItemCount(item)))
		wait(200, 500)
	end
end

local flasks = {283, 284, 285}
Module.New('vial dropper', function()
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
	if Self.Cap() < 200 or vialBp:EmptySlots() < 5 then
		for s = 0, vialBp:ItemCount() do
			local item = vialBp:GetItemData(s)
			if table.contains(flasks, item.id) then
				vialBp:MoveItemToGround(s, Self.Position().x, Self.Position().y, Self.Position().z, 100)
				return
			end
		end
	end
end)

Module.New('drop gold', function(module)
	if (DropGold) and (Self.ItemCount(3031) > 0) and (Self.Cap() < 200) then
		Self.DropItem(Self.Position().x, Self.Position().y, Self.Position().z, 3031)
		module:Delay(1000)
	end
end)

Self.ManaPercent = function ()
    return math.abs(Self.Health() / (Self.MaxHealth() * 0.01))
end

Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end

Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end

Self.HealthPercent = function ()
    return math.abs(Self.Health() / (Self.MaxHealth() * 0.01))
end

local PvPSafe = false
local Attacks = {}
local Time = 0 --Don't change.
Attacks[1] = { words = 'exori', count = 3, range = 1, padding = 2 }
Attacks[2] = { words = 'exori gran', count = 4, range = 1, padding = 2 }
Attacks[3] = { words = 'exori min', count = 5, range = 1, padding = 2 }
Module.New('Spell Caster', function(module)
	for _, data in ipairs(Attacks) do
		local count = 0
		if (data.creatures) then
			local mobs = Self.GetTargets(data.range)
			for i = 1, #mobs do
				if (table.find(data.creatures, mobs[i]:Name(), false)) then
					count = count + 1
				end
			end
		else
			count = #Self.GetTargets(data.range)
		end
		if (count >= data.count and Self.CanCastSpell(data.words)) then
			if (not PvPSafe) or (PvPSafe and Self.isAreaPvPSafe(data.padding, true)) then
				if (data.useUtito) and (Self.CanCastSpell('utito tempo')) and (os.difftime(os.clock(), Time) > 10) then
					Time = os.clock()
					Self.Say('utito tempo')
					module:Delay(300, 500)
				end 
				Self.Say(data.words)
			end
		end
	end
end)