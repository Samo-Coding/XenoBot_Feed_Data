
-------Created By Frytu----------


----------- Info ------------
-- [BP 1] -- Main
-- [BP 2] -- Looted items
-- [BP 3] -- Stackable items
-- [BP 4] -- Gold

------------ Settings -----------

-- Mana Potions --

local ManasToLeave = 250	-- Min. Manas to keep hunting
local WantedManas = 700		-- How much manas to buy?
local ManaPotID = 268 		-- Mana Potion ID
local ManaCost = 50 		-- How much mana potion cost?

-- Health Potions --

local HealthToLeave = 10		-- Min. HP pots to keep hunting
local WantedHealth = 40		-- How much HP pots to buy?
local HealthPotID = 239		-- Health Potion ID
local HealthCost = 190		-- How much health potion cost?

-- Other Options --

local MainBP = 2854 		-- Main BP ID   (Brown)
local ItemBP = 2871 		-- Looted items BP ID	 (Golden)
local StackBP = 5801 		-- Looted stackable items BP ID	 (Jawelled)
local GoldBP = 2866 		-- Money BP ID	 (Yellow)
local MinCap = 50 			-- Min. Cap to keep hunting
local HideEquipment = false -- Hide EQ? Recommended if you use little monitor



Targeting.Start()
Looter.Start()


---------Don't change anything under it!---------



--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------
--------------------------------------------------------------------

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

local info = [[]]
    wait(5000)
	
    print([[
    -Banuta -1 by Frytu-]])
    wait(5000)
	
-----------------------------------------------------------------------------------------------------------------------------------------
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)

	if (labelName == "Bank") then
		setWalkerEnabled(false)
        	delayWalker(5000) 
        	Self.Say("hi")
        	sleep(math.random(700, 1400)) 
        	Self.SayToNpc("deposit all")
        	sleep(math.random(300, 1000))
        	Self.SayToNpc("yes")
			sleep(math.random(700, 1400))
			Self.WithdrawMoney((ManaCost*(WantedManas-Self.ItemCount(ManaPotID)))+(HealthCost*(WantedHealth-Self.ItemCount(HealthPotID))))
			sleep(math.random(700, 1400)) 
			Self.SayToNpc("yes")
			setWalkerEnabled(true)
			
		end

	if (labelName == "Reset") then
		Walker.Stop()
		Container.Close(ItemBP)	
		wait(1000)	
		Container.Close(StackBP)
		wait(1000)
		Container.Close(GoldBP)
		wait(1000)
		Container.GetFirst():OpenChildren(ItemBP)
		wait(1000)
		Container.GetFirst():OpenChildren(StackBP)
		wait(1000)
		Container.GetFirst():OpenChildren(GoldBP)
		wait(1000)		
		if (HideEquipment) then
			Client.HideEquipment()
			wait(1000)
		end
		Walker.Start()	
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
		print("Ilosc znalezionych Depo: " .. tostring(#DepotPos))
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
				print("To depo jest zajete, szukam dalej.")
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
		print("Nie udalo sie dotrzec do depo... " .. tries .. " szukam dalej.")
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

if (labelName == "Depo") then
		setWalkerEnabled(false)
		Self.ReachDepot()
		Self.DepositItems(
		{5925, 0}, 	
		{10244, 0}, 	
		{10282, 0}, 
		{3098, 0}, 	
		{3081, 0}, 	
		{3369, 0}, 
		{3370, 0}, 
		{3436, 0}, 	
		{3392, 0}, 		
		{3079, 0}, 	
		{10309, 0}, 	
		{3032, 0}, 
		{7643, 0}, 	
		{812, 0}, 
		{811, 0}, 	
		{3029, 0},
		{10313, 0},
		{3381, 0},
		{3428, 0},
		{7456, 0},
		{7386, 0},
		{8074, 0},
		{8052, 0},
		{3371, 0},
		{5879, 0},
		{828, 0}
		)
		wait(1500,1900)
					
	elseif (labelName == "Buy pots") then
		setWalkerEnabled(false)
		delayWalker(10000) 
		Self.SayToNpc("hi")
		sleep(math.random(800, 1700)) 
		Self.SayToNpc({"Hi", "flasks", "yes", "yes", "yes", "Trade"}, 65)
		sleep(math.random(800, 1700)) 
		Self.SayToNpc("trade")
		sleep(math.random(2000, 2400)) 
        	Self.ShopBuyItem(ManaPotID, (WantedManas-Self.ItemCount(ManaPotID)))
		sleep(math.random(2000, 2400)) 
        	Self.ShopBuyItem(HealthPotID, (WantedHealth-Self.ItemCount(HealthPotID)))
		sleep(math.random(800, 1700))
		setWalkerEnabled(true)
		
	
if (labelName == "Check pots") then
	    if (Self.ItemCount(ManaPotID) <= ManasToLeave) or (Self.ItemCount(HealthPotID) <= (HealthToLeave)) then
            gotoLabel("Pots")
        else
            gotoLabel("Go hunt")	
	end
	
	end
--	elseif (labelName == "Check DL") then
--		if (DL == true) then
--            gotoLabel("DL")
--        else
--            gotoLabel("No DL")
--		end	
		
		elseif (labelName == "Checker") then
		wait(300)
		if (Self.Cap() >= MinCap) and (Self.ItemCount(ManaPotID) >= ManasToLeave) and (Self.ItemCount(HealthPotID) >= HealthToLeave) then
		gotoLabel("Hunt")
		else
		gotoLabel("Leave")
				
end
end
end

------------------------Just notes----------------------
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
