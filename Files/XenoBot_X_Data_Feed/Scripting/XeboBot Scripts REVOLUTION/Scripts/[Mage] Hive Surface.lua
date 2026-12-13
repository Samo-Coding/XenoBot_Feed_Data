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
local ManaPot = 238 --- ID of Mana Potion.
local MinMana = 250 --- How many mana potions until you leave the hunt.
local MaxMana = 360 --- How many mana potions you begin the hunt with.

local GFB = 3191 --- ID of Rune.
local MinGFB = 200 --- How many health potions until you leave the hunt.
local MaxGFB = 800 --- How many health potions you begin the hunt with.

--------- HUNT SETTINGS ---------
local GoldBP = 2872 --- Item ID of your gold backpack.
local MinCap = 100 --- Leaves spawn when character reaches this cap.

--------- EXTRA SETTINGS --------
local HuntTower = false --- Do you want to hunt the south tower? (Recommend level 250+)
local SellProducts = true
local LogoutStamina = true --- Do you want to logout at 16 hours? (Inside the depot)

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
		Walker.ConditionalGoto((Self.ItemCount(ManaPot) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(GFB) <= MinGFB) or ((LogoutStamina) and (Self.Stamina() < 840)), "leave", "keepHunting")		
               
    elseif (labelName == "checkstuff") then
        local ESTMana = (MaxMana-20)
		Walker.ConditionalGoto((Self.ItemCount(ManaPot) < ESTMana) or (Self.ItemCount(GFB) < MaxGFB), "resupply", "toHunt")

	elseif (labelName == "Tower") then
		Walker.ConditionalGoto((HuntTower), "GoTower", "NoTower")
	
	elseif (labelName == "bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(ManaPot), 0)*120
		local withdrawHealths = math.max(MaxGFB - Self.ItemCount(GFB), 0)*45
		local totalmoneyneeded = (withdrawManas + withdrawHealths)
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
        Self.DepositItems({14249, 0}, {14088, 0}, {3554, 0}, {14089, 0}, {14086, 0}, {14087, 0}, {3036, 0}, {3326, 0}, {3391, 0}, {3038, 0}, {7413, 0}, {8084, 0}, {3055, 0}, {3279, 0}, {3037, 0}, {6299, 0}, {7449, 0}, {3098, 0}, {3053, 0})
        Self.DepositItems({14225, 1},{7440, 1},{7440, 1},{282, 1}, {281, 1}, {3010, 1}, {14082, 1}, {14077, 1}, {14078, 1}, {14080, 1}, {3027, 1}, {3032, 1}, {9057, 1}, {14079, 1}, {3033, 1}, {14081, 1}, {239, 1}, {14083, 1}, {14076, 1})
		if (LogoutStamina) and (Self.Stamina() < 960) then
			Cavebot.Stop()
		else
			Walker.Start()
		end
 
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
		if (Self.ItemCount(ManaPot) < MaxMana) or (Self.ItemCount(GFB) < MaxGFB) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade", "magical"}, 65)
			wait(2000)
			if (Self.ItemCount(ManaPot) < MaxMana) then
				BuyItems(ManaPot, MaxMana)
				wait(500)
				BuyItems(ManaPot, MaxMana)
				wait(500)
				BuyItems(ManaPot, MaxMana)
				wait(500)
				BuyItems(ManaPot, MaxMana)
				wait(500)
			end
			if (Self.ItemCount(GFB) < MaxGFB) then
				BuyItems(GFB, MaxGFB)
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