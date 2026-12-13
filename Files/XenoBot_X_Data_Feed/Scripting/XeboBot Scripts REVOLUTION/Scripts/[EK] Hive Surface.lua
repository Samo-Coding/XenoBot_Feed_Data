---------------------------------
----------Hive Surface-----------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

--------- BP SETUP ----------
-- [BP 1] - Main
-- [BP 2] - Potions
-- [BP 3] - Products
-- [BP 4] - Rares
-- [BP 5] - Gold

--------- DP SETUP ----------
-- [DP 1] - Products
-- [DP 2] - Rares

------ REFILL SETTINGS ------
local MinMana = 500 --- How many mana potions until you leave the hunt.
local MaxMana = 1300 --- How many mana potions you begin the hunt with.

local MinHealth = 25 --- How many health potions until you leave the hunt.
local MaxHealth = 50 --- How many health potions you begin the hunt with.

--------- HUNT SETTINGS ---------
local GoldBP = 2867 --- Item ID of your gold backpack.
local MinCap = 100 --- Leaves spawn when character reaches this cap.

--------- EXTRA SETTINGS --------
local Softboots = true
local SellProducts = true
local LogoutStamina = true --- Do you want to logout if low stamina?
local MinStamina = 1400 --- How much stamina do you want to log out at? (60 = 1 hour)

BootsID = 4033 --- What is the ID of your default boots?
DropGold = true --- Do you want to drop gold on the ground if below 100 capacity?
DropFlask = true --- Do you want to drop empty flasks on the ground if below 150 capacity?
PZZone = true

local Skill = 'sword' --- What skill do you want to train? (sword, club, axe, distance, magic)

Targeting.Start()
Looter.Start()
 
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
------------------ DO NOT TOUCH THIS CODE --------------------------
-------------------- IF YOU DO NOT KNOW ----------------------------
-------------------- WHAT YOU ARE DOING ----------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
 
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
 
    print([[
    Hive Surface by Xiaospike & Joshwa534]])
    wait(5000)
       
function onWalkerSelectLabel(labelName) 
    if (labelName == "checker") then
		Walker.ConditionalGoto((Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < MinStamina)), "leave", "keepHunting")		
    
	elseif (labelName == "keepHunting") then
		PZZone = false
		
	elseif (labelName == "leave") then
		PZZone = true
		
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
	
    elseif (labelName == "checkstuff") then
        local ESTMana = (MaxMana-20)
		Walker.ConditionalGoto((Self.ItemCount(268) < ESTMana) or (Self.ItemCount(7643) < MaxHealth), "resupply", "toHunt")

	elseif (labelName == "CheckSB")then
		if (Softboots == true) and (Self.ItemCount(6530) > 0) then
			gotoLabel("RefillSB")
		else
			gotoLabel("NoSofts")
		end
		
	elseif (labelName == "bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(268), 0)*50
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(7643), 0)*310
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawSoftboots)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)
			wait(1000,2000)
			Self.SayToNpc({"withdraw", "3000", "yes"}, 65)
		end  
		wait(2000)
		Walker.Start()
 
    elseif (labelName == "deposit") then
        Walker.Stop()
        Self.ReachDepot()
        Self.DepositItems({14249, 0}, {14088, 0}, {3554, 0}, {14089, 0}, {14086, 0}, {14087, 0}, {3036, 0}, {3326, 0}, {3391, 0}, {3038, 0}, {7413, 0}, {8084, 0}, {3055, 0}, {3279, 0}, {3037, 0}, {6299, 0}, {7449, 0}, {3098, 0}, {3053, 0})
        Self.DepositItems({14225, 1},{7440, 1},{7440, 1},{282, 1}, {281, 1}, {3010, 1}, {14082, 1}, {14077, 1}, {14078, 1}, {14080, 1}, {3027, 1}, {3032, 1}, {9057, 1}, {14079, 1}, {3033, 1}, {14081, 1}, {239, 1}, {14083, 1}, {14076, 1}, {238, 1})
		Walker.Start()
 
	elseif (labelName == "SellStuff") then		
		Walker.Stop()
		if (SellProducts) then
			Self.SayToNpc({"hi", "trade", "creature products"}, 65)
			wait(800, 1500)
			SellItems(14225)
			wait (500)   
			SellItems(14076)
			wait (500)
			SellItems(14077)
			wait (500)
			SellItems(14083)
			wait (500)   
			SellItems(14079)
			wait (500)
			SellItems(14081)
			wait (500)
			SellItems(14080)
			wait (500)   
			SellItems(14225)
			wait (500)
			Self.SayToNpc({"hi", "trade", "magical", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes"}, 65)
		end
		Walker.Start()

	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(268) < MaxMana) or (Self.ItemCount(7643) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade", "magical"}, 65)
			wait(2000)
			if (Self.ItemCount(268) < MaxMana) then
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
				BuyItems(268, MaxMana)
				wait(500)
			end
			if (Self.ItemCount(7643) < MaxHealth) then
				BuyItems(7643, MaxHealth)
				wait(500)
			end
			wait(200, 500)
		end
		Walker.Start()				
				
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

----------------------- Modules ----------------------

Module.New('ManaDance', function(module)
local ManaBP = "Zaoan Chess Box"
local ManaID = 268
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
   module:Delay(1000,2000)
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