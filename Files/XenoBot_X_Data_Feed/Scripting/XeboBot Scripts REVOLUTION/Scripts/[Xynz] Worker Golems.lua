---------------------------------
------Yalahar Worker Golems------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

--------- BP SETUP ----------
-- [BP 1] - Main
-- [BP 2] - Potions
-- [BP 3] - Rares
-- [BP 4] - Product
-- [BP 5] - Gold

--------- DP SETUP ----------
-- [DP 1] - Rares
-- [DP 2] - Products

------ REFILL SETTINGS ------
local MinMana = 50 			--- How many mana potions until you leave the hunt?
local MaxMana = 325 			--- How many mana potions you begin the hunt with?
local runeID = 3202  			--- ID of Rune
local runeAmount = 1000 		--- Amount of Runes to buy
local runeMin = 100  			--- Minimum amount of Runes before leaving spawn
local runePrice = 37 			--- Price of Rune
	
------ EXTRA SETTINGS ------
local MinCap = 50 				--- If less then script will exit spawn.
local MushroomRefiller = true 	--- Do you want to use the white mushroom refiller?
local MaxMushrooms = 80 		--- How many white mushrooms you begin the hunt with.
local GoldBP =  2871			--- Item ID of your gold backpack.
local PotionBP = 2869 			--- Item ID of your Potion backpack.
local HideEquipment = true 		--- Do you want to minimize your equipment?
local Softboots = false			--- Do you want to use softboots?
local BootsID = 3079			--- What is the ID of your default boots?
local LogoutStamina = true 		--- Do you want to logout at 16 hours? (Inside the depot)

------ HUNTING SETTINGS ------
local Hole1 = true 				--- Do you want to hunt the northwest hole?
local Hole2 = true 				--- Do you want to hunt the southwest hole?
local Hardcore = true			--- Do you want to hunt the northeast hole? (Level 175+)

local PZZone = true

--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

print([[
~ Yalahar Worker Golems ~
~ By Xiaospike & Joshwa534 ~]])
    wait(5000)
	
function onWalkerSelectLabel(labelName)
	if (labelName == "Checker") then
		Walker.ConditionalGoto((Self.ItemCount(238) <= MinMana) or (Self.ItemCount(runeID) <= runeMin) or (Self.Cap() < MinCap) or ((Softboots) and (Self.ItemCount(6529) < 0)) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "KeepHunting")
		
	elseif (labelName == "checkstuff") then
		local ESTMana = (MaxMana - 20)
		local ESTRune = (runeAmount - 40)
		Walker.ConditionalGoto((Self.ItemCount(238) < ESTMana) or (Self.ItemCount(runeID) < ESTRune) or ((Softboots) and (Self.ItemCount(6529) < 0)), "Resupply", "ToHunt")
	
	elseif(labelName == "CheckRunes") then
		if (Self.ItemCount(runeID) < runeAmount) then
			gotoLabel("GoEdron")
		else
			gotoLabel("SkipRunes")
		end
	
	elseif (labelName == "bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(238), 0)*120
		local withdrawRunes = math.max(runeAmount - Self.ItemCount(runeID), 0)*runePrice
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local withdrawFoods = math.max(MaxMushrooms - Self.ItemCount(3725), 0)*10
		local totalmoneyneeded = (withdrawManas + withdrawRunes + withdrawSoftboots + withdrawFoods + 1000)
		local totalmoneyneeded2 = (withdrawManas + withdrawRunes + withdrawFoods + 1000)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		local MATHCEIL2 = (math.ceil((totalmoneyneeded2/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (Softboots) and (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)
		elseif (totalmoneyneeded2 > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL2, "yes"}, 65)
		end
		wait(2000)
		Walker.Start()
		
	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(238) < MaxMana) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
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
			MoveYourShit(238, PotionBP)
		end
		Walker.Start()
	
	elseif(labelName == "RunesNPC") then
		if (Self.ItemCount(runeID) < runeAmount) then
			Self.SayToNpc({"hi", "trade"}, 65)
			wait(200, 400)
			Self.ShopBuyItemsUpTo(runeID, runeAmount)
			wait(200, 400)
		end
	
	elseif (labelName == "deposit") then
		Walker.Stop()
		Self.ReachDepot()
		Self.DepositItems({12547,0}, {7428,0}, {7452,0}, {9064,0}, {9065,0}, {9066,0}, {9063,0}, {3279,0}, {8895,0}, {8898,0})
		Self.DepositItems({5880,1}, {7439,1}, {8775,1}, {3028,1}, {3048,1}, {9655,1}, {7642,1}, {239,1}, {3061,1})
		if (LogoutStamina) and (Self.Stamina() < 960) then
			Walker.Stop()
		else
			Walker.Start()
		end
		
	elseif (labelName == "CheckSB")then
		if (Softboots) and (Self.ItemCount(6530) > 0) then
			gotoLabel("RefillSB")
		else
			gotoLabel("NoSofts")
		end	
	
	elseif (labelName == "KeepHunting") then
		PZZone = false
	
	elseif (labelName == "Leave") then
		PZZone = true
	
	elseif (labelName == "checkmush") then
		Walker.ConditionalGoto((MushroomRefiller), "getmush", "nomush")

	elseif (labelName == "mushrooms") then
		Walker.Stop()
		if (Self.ItemCount(3725) < MaxMushrooms) then
			Self.SayToNpc({"hi", "trade"}, 65)
			wait(500)
			BuyItems(3725, MaxMushrooms)
			wait(200, 500)
		end
		Walker.Start()
		
	elseif (labelName == "CheckHole1") then
		if (Hole1) then
			if (Self.ItemCount(238) < MinMana) then
				Walker.Goto("SkipHole1")
			else
				Walker.Goto("Hole1")
			end
		else
			Walker.Goto("SkipHole1")
		end
		
	elseif (labelName == "CheckHole2") then
		if (Hole2) then
			if (Self.ItemCount(238) < MinMana) then
				Walker.Goto("SkipHole2")
			else
				Walker.Goto("Hole2")
			end
		else
			Walker.Goto("SkipHole2")
		end
		
	elseif (labelName == "CheckHardcore") then
		if (Hardcore) then
			if (Self.ItemCount(238) < MinMana) then
				Walker.Goto("SkipHardcore")
			else
				Walker.Goto("Hardcore")
			end
		else
			Walker.Goto("SkipHardcore")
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

--- Modules ---

Module.New('RuneDance', function(module)
local ManaBP = "Blue Backpack"
 	if Self.ItemCount(runeID) >= 1 then
				local MainBp = Container.GetFirst()
				local DestinationBp = Container.GetByName(ManaBP)
				for spot = 0, MainBp:ItemCount() do
					local item = MainBp:GetItemData(spot) 				
						if (item.id == runeID) then
						MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
						wait(200)
						break					
						end
				end
	end
   module:Delay(6000)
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
    if (Self.ManaPercent() <= 85) and (Self.Feet().id ~= 3549) and (Self.ItemCount(6529) > 0) and (not PZZone) then
        Self.Equip(6529, "feet")
        module:Delay(1000)
    elseif (Self.ManaPercent() >= 95) or (Self.Feet().id == 6530) and (Self.Feet().id ~= BootsID) or PZZone then
        Self.Equip(BootsID, "feet")
        module:Delay(1000)
    end
end)

----------------------- Functions ----------------------
function BuyItems(item, count)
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