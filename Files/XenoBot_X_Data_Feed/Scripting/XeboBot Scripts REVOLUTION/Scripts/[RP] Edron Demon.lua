---------------------------------
----------Edron Demons-----------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

--[[
100% AFK Edron Demons for Mages Youtube:
http://www.youtube.com/watch?v=gHzuKZrAgus
]]

--------- BP SETUP ----------
-- [BP 1] - Main Backpack
-- [BP 2] -	Mana Backpack
-- [BP 3] - Creature Product Backpack
-- [BP 4] - Loot Backpack
-- [BP 5] - Tomes, Golden Sickles, Orbs Backpack

--------- DP SETUP ----------
-- [DP 1] - Rares
-- [DP 2] - Gems, Rings, Tomes
-- [DP 3] - Orbs
-- [DP 4] - Golden Sickles

------ REFILL SETTINGS ------
local MinMana = 200 --- How many mana potions until you leave the hunt.
local MaxMana = 850 --- How many mana potions you begin the hunt with.
local MinHealth = 20
local MaxHealth = 50

------ AMMO SETTINGS -------
local MinAmmo = 300
local MaxAmmo = 1300
local AmmoID = 15793

------ EXTRA SETTINGS -------
goldBP = 8860
local MinCap = 50 --- Leaves spawn when character reaches this cap.
LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 960 --- How much stamina do you want to log out at? (60 = 1 hour)
------------- ONLY PICK ONE -------------
Sword = false --- Do you want to train sword fighting?
Axe = false --- Do you want to train axe fighting?
Club = false --- Do you want to train club fighting?
Distance = true --- Do you want to train distance fighting?
Magic = false --- Do you want to train Magic level?

local MushroomRefiller = true --- Do you want to use the brown mushroom refiller? Set "true" or "false".
local MaxMushrooms = 40 --- How many white mushrooms you begin the hunt with.

local Softboots = true --- Do you use softboots?

------ HUNTING SETTINGS -----
local WestTower = false --- Do you want to kill the west tower? Set "true" or "false".
local EastTower = false --- Do you want to kill the east tower? Set "true" or "false".

local ManaBP = "Blue Backpack"
local AmmoBP = "Red Backpack"
local ManaID = 237
BootsID = 3079 --- What is the ID of your default boots?
DropGold = true --- Do you want to drop gold on the ground if below 100 capacity?
DropFlask = true --- Do you want to drop empty flasks on the ground if below 150 capacity?
PZZone = true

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
    Edron Demon Forge by Xiaospike & Joshwa534]])
    wait(5000)
       
function onWalkerSelectLabel(labelName)
 
    if (labelName == "Checker") then
		Walker.ConditionalGoto((Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(AmmoID) <= MinAmmo) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "keepHunting")             
               
    elseif (labelName == "CheckStuff") then
        local ESTMana = (MaxMana-20)
		Walker.ConditionalGoto((Self.ItemCount(237) < ESTMana) or (Self.ItemCount(AmmoID) < MaxAmmo), "Resupply", "ToHunt")

	elseif (labelName == "Bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(237), 0)*80
		local withdrawHealth = math.max(MaxHealth - Self.ItemCount(7642), 0)*120
		local withdrawAmmo = math.max(MaxAmmo - Self.ItemCount(AmmoID), 0)*20
		local withdrawMushrooms = math.max(MaxMushrooms - Self.ItemCount(3725), 0)*20
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local totalmoneyneeded = (withdrawManas + withdrawHealth + withdrawAmmo + withdrawMushrooms + withdrawSoftboots)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
		end  
		wait(2000)
		Walker.Start()
				
	elseif (labelName == "CheckSB")then
		Walker.ConditionalGoto((Softboots) and (Self.ItemCount(6530) > 0), "RefillSB", "NoSofts")
		
 	elseif (labelName == "Bridge") then
		Looter.Stop()
			
 	elseif (labelName == "Leaving") then
		Looter.Stop()			
			
	elseif (labelName == "ReadyUp") then
		Looter.Start()
		
	elseif (labelName == "EndBridge") then
		Looter.Start()
 
    elseif (labelName == "Deposit") then
        Walker.Stop()
        Self.ReachDepot()
        Self.DepositItems({3366, 0}, {3414, 0}, {7393, 0}, {7382, 0}, {3420, 0}, {3364, 0}, {3281, 0}, {3320, 0}, {3063, 0}, {3055, 0}, {3356, 0}, {3284, 0}, {817, 0}, {3071, 0}, {3280, 0}, {818, 0})
        Self.DepositItems({238, 1},{3030, 1},{3033, 1},{9057, 1},{6499, 1},{5954, 1},{3034, 1},{7643, 1}, {3032, 1}, {7368, 1}, {3731, 1}, {5906, 1})
		Self.DepositItems({3060, 2}, {5957, 2}, {3039, 2})
		Self.DepositItems({3306, 3}, {2848, 3})
		Self.DepositItems({3098, 4}, {3049, 4}, {3048, 4})
		Self.DepositItems({7642, 5})
		
	elseif (labelName == "Withdraw") then
		if Self.ItemCount(7642) < MaxHealth then
			Self.ReachDepot()
			Self.WithdrawItems(5, {7642, 0, (MaxHealth - Self.ItemCount(7642, 0))})
		end
 
 	elseif (labelName == "Potions") then
		Walker.Stop()
		if (Self.ItemCount(237) < MaxMana) then
			Self.SayToNpc({"hi", "flasks", "no", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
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
			end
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
			end
		end
		if (Self.ItemCount(7642) < MaxHealth) then
			BuyItems(7642, MaxHealth)
			wait(500)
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
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
		end
		if (Self.ItemCount(AmmoID) < (MaxAmmo)) then
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
		end
		if (Self.ItemCount(AmmoID) < (MaxAmmo)) then
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
			BuyItems(AmmoID, MaxAmmo)
			wait(500)
		end
		MoveAmmo()
		wait(500)
		Walker.Start()
		
	elseif (labelName == "SellFlasks") then
		Walker.Stop()
		Self.SayToNpc({"hi", "flasks", "no", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
		wait(2000)
		Walker.Start()				
				
	elseif (labelName == "CheckWestTower") then
		Walker.ConditionalGoto((WestTower), "WestTower", "NoWestTower")
				
	elseif (labelName == "CheckEastTower") then
		Walker.ConditionalGoto((EastTower), "EastTower", "NoEastTower")
			
	elseif (labelName == "BuyMush") then
        Walker.Stop()                
        Self.SayToNpc({"hi", "trade"}, 65)
        wait(2000)
        if (Self.ItemCount(3725) < MaxMushrooms) then
			BuyItems(3725, MaxMushrooms)
			wait(200, 500)
		end
		Walker.Start()
				
	elseif (labelName == "CheckMush") then
		if (MushroomRefiller) then
			Walker.Goto("GetMush")
		else
			Walker.Goto("NoMush")
		end
	
	elseif (labelName == "openbp") then
		Walker.Stop()
		Container.Close(goldBP)
		wait(1000)		
		Container.GetFirst():OpenChildren(goldBP)
		wait(1000)
		Container.GetByName(goldBP):Minimize()
		Walker.Start()	
	
	elseif (labelName == "checkstamina") then
		if (LogoutStamina) and (Self.Stamina() <= MinStamina) then
			gotoLabel("nostamina")
		else
			gotoLabel("havestamina")
		end

	elseif (labelName == "adstone") then
		if (Self.ItemCount(16277) > 0) then
			gotoLabel("usestone()")
		else
			Creature.Follow("Tyrias")
			wait(1000)
			Self.SayToNpc({"hi", "adventurer stone", "yes"}, 65)
		end

	elseif (labelName == "usestone") then
		if (Self.ItemCount(16277) > 0) then
			Self.UseItem(16277)
		else
			gotoLabel("adstone()")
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
	
	elseif (labelName == "keepHunting") then
		PZZone = false
	
	elseif (labelName == "Leave") then
		PZZone = true
	end
end

----------------------- Modules ----------------------
Module.New('Stalkers', function(module)
	BattleMessageProxy.OnReceive('Anti Stalker', function(proxy, message)
		if message:find("You lose (.+) hitpoints due to an attack by a stalker.") and Self.TargetID() == 0 then
			Walker.Stop()
			Self.Cast("exevo mas san")
			Walker.Start()
		end
	end)
end)

Module.New('DemonDust', function(module)
    if (Self.ItemCount(5942) >= 1 and Self.TargetID() == 0) then 
        for x = -7, 7, 1 do 
                for y = -5, 5, 1 do 
                local item = Map.GetTopUseItem(Self.Position().x + x, Self.Position().y + y,  

Self.Position().z) 
                if (item.id == 4097) then 
                    delayWalker(1000) 
                    Self.UseItemWithGround(5942, Self.Position().x + x, Self.Position().y + y,  

Self.Position().z) 
                    wait(300,1000) 
                end 
            end 
        end 
    end
    wait(400) 
end)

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

function MoveManas()
 	if Self.ItemCount(ManaID) >= 1 then
				local MainBp = Container.GetFirst()
				local DestinationBp = Container.GetByName(ManaBP)
				for spot = 0, MainBp:ItemCount() do
					local item = MainBp:GetItemData(spot) 				
						if (item.id == ManaID) then
						MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
						wait(200)
						break					
						end
				end	
	end
end

function MoveAmmo()
 	if Self.ItemCount(AmmoID) >= 1 then
				local MainBp = Container.GetFirst()
				local DestinationBp = Container.GetByName(AmmoBP)
				for spot = 0, MainBp:ItemCount() do
					local item = MainBp:GetItemData(spot) 				
						if (item.id == AmmoID) then
						MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
						wait(200)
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