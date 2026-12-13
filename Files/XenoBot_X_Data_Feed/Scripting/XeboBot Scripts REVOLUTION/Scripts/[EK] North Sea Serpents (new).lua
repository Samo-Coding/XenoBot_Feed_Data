---------------------------------
------- North Sea Serpents ------
----By Xiaospike & Joshwa534-----
------------Enjoy!!!-------------
---------------------------------

----------- BP SETUP ------------
-- [BP 1] - Main
-- [BP 2] - Potions
-- [BP 3] - Products
-- [BP 4] - Rares
-- [BP 5] - Gold

----------- DP SETUP ------------
-- [DP 1] -- Rares
-- [DP 2] -- Products
-- [DP 3] -- Rings
-- [DP 4] -- Leviathan Loot (Tasker will be implemented)

---------- Settings ---------
local MinMana = 100 --- How many mana potions until you leave the hunt.
local MaxMana = 1300 --- How many mana potions you begin the hunt with.

local MinHealth = 20 --- How many health potions until you leave the hunt.
local MaxHealth = 50 --- How many health potions you begin the hunt with.

--------- HUNT SETTINGS ---------
local GoldBP = 8860 --- Item ID of your gold backpack.
local MinCap = 100 ---- if less then script will exit spawn
local HuntLocation = 'south' --- Choose if you want to hunt the 'north' part or 'south' part or 'both' of North Sea Serpents

--------- EXTRA SETTINGS --------
local Softboots = true
local LogoutStamina = true --- Do you want to logout at 16 hours? (Inside the depot)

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
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  

    print([[
    North Sea Serpents by Xiaospike & Joshwa534]])
    wait(5000)
	

function CheckerN()
	if (HuntLocation == 'north') then
		if (Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
			gotoLabel("Leave")
		else
			gotoLabel("KeepHuntingN")
		end	
	elseif (HuntLocation == 'both') then
		if (Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
			gotoLabel("Leave")
		else
			gotoLabel("KeepHuntingS")
		end	
	end
end
			
function CheckerS()
	if (HuntLocation == 'south') then
		if (Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
			gotoLabel("Leave")
		else
			gotoLabel("KeepHuntingS")
		end
	elseif (HuntLocation == 'both') then
		if (Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
			gotoLabel("Leave")
		else
			gotoLabel("CheckHunt")
		end
	end
end

function checkmanaz()
	if (Self.ItemCount(268) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(7643) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)) then 
		gotoLabel("Leave")
	end
end

function checkstuff()
	local ESTMana = (MaxMana-20)
	Walker.ConditionalGoto((Self.ItemCount(268) < ESTMana) or (Self.ItemCount(7643) < MaxHealth), "Resupply", "checksoft")
end
		
function checksoft()
	Walker.ConditionalGoto((Softboots) and (Self.ItemCount(6530) > 0), "RefillSofts", "NoSofts")
end

function CheckHunt()
	if (HuntLocation == 'south') then
		gotoLabel("KeepHuntingS")
	else 
		gotoLabel("KeepHuntingN")
	end
end
	
function Go2Leave()
    gotoLabel("Leave")
end

function Bank()
	local withdrawManas = math.max(MaxMana - Self.ItemCount(268), 0)*50
	local withdrawHealths = math.max(MaxHealth - Self.ItemCount(7643), 0)*310
	local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
	local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawSoftboots)
	local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
	Walker.Stop()
	Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
	if (totalmoneyneeded > 0) then
		Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)
	end 
	wait(2000)
	Walker.Start()
end

function deposit()
	Walker.Stop()
	Self.ReachDepot()
	Self.DepositItems({8050,0},{823,0},{8043,0},{9303,0},{8083,0},{815,0},{3297,0},{8042,0})
	Self.DepositItems({3029,1},{238,1},{236,1},{3061,1},{237,1},{9666,1})
	Self.DepositItems({3049,2},{3098,2})
	Self.DepositItems({7428,3},{9613,3})
	wait(1500,1900)
	if (LogoutStamina) and (Self.Stamina() < 960) then
		Cavebot.Stop()
	else
		Walker.Start()
	end	
end
		
function potions()
	Walker.Stop()
	if (Self.ItemCount(268) < MaxMana) or (Self.ItemCount(7643) < MaxHealth) then
		Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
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
			BuyItems(268, MaxMana)
			wait(500)
			BuyItems(268, MaxMana)
			wait(500)
			BuyItems(268, MaxMana)
			wait(500)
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
end

function resetbp()
	Walker.Stop()
	Container.Close(GoldBP)
	wait(1000)		
	Container.GetFirst():OpenChildren(GoldBP)
	wait(1000)
	Container.GetByName(GoldBP):Minimize()
	Walker.Start()	
end
	
function ToVenore()
	setWalkerEnabled(false)
	Creature.Follow("Captain Breezelda")
	wait(3000,4000)
	Self.SayToNpc({"hi", "venore", "yes"}, 70, 5)
	wait(3000,4000)
	setWalkerEnabled(true)
end
		
function Venore()
	if (Self.Position().y < 32000) then
		gotoLabel("ToVenore")
	end
end
	
function Softboot()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "soft boots", "yes"}, 65)
	wait(700,1000)
	setWalkerEnabled(true)
end
	
function MoreSofts()
	if (Self.ItemCount(6530) > 0) then
		gotoLabel("repairmode")
	end
end

function ToSvargrond()
	setWalkerEnabled(false)
	Creature.Follow("Captain Fearless")
	wait(3000,4000)
	Self.SayToNpc({"hi", "svargrond", "yes"}, 70, 5)
	wait(3000,4000)
	setWalkerEnabled(true)
end

function Svargrond()
	if (Self.Position().y > 32000) then
		gotoLabel("ToSvargrond")
	end
end

function OnBoat1()
	setWalkerEnabled(false)
	Creature.Follow("Captain Haba")
	wait(3000,4000)
	Self.SayToNpc({"hi", "passage", "yes"}, 70, 5)
	wait(3000,4000)
	setWalkerEnabled(true)
end
	
function Trip1()
	if (Self.Position().y > 31100) then
		gotoLabel("OnBoat1")
	end
end
		
function Tele1()
	Self.Step(NORTH)
	wait(3000,4000)
	setTargetingEnabled(true)
	wait(3000,4000)
	setLooterEnabled(true)
end
	
function TeleWork1()
	if (Self.Position().z ~= 8) then
		gotoLabel("READY")
	end
end

function UpNorth()
	setTargetingEnabled(false)
	setLooterEnabled(false)
	Self.Turn(NORTH)
	Self.Step(NORTH)
	wait(500)
	if (Self.Position().z ~= 8) or (Self.Position().z ~= 9) then
		Self.Cast("Exani Hur Up")
	end
	wait(1000)
	setTargetingEnabled(true)
	setLooterEnabled(true)
end

function UpEast()
	setTargetingEnabled(false)
	setLooterEnabled(false)
	Self.Turn(EAST)
	Self.Step(EAST)
	if (Self.Position().z ~= 8) or (Self.Position().z ~= 9) then
		Self.Cast("Exani Hur Up")
	end
	wait(1000)
	setTargetingEnabled(true)
	setLooterEnabled(true)
end

function UpSouth()
	setTargetingEnabled(false)
	setLooterEnabled(false)
	Self.Turn(SOUTH)
	Self.Step(SOUTH)
	if (Self.Position().z ~= 8) or (Self.Position().z ~= 9) then
		Self.Cast("Exani Hur Up")
	end
	wait(1000)
	setTargetingEnabled(true)
	setLooterEnabled(true)
end

function UpWest()
	setTargetingEnabled(false)
	setLooterEnabled(false)
	Self.Turn(WEST)
	Self.Step(WEST)
	if (Self.Position().z ~= 8) or (Self.Position().z ~= 9) then
		Self.Cast("Exani Hur Up")
	end
	wait(1000)
	setTargetingEnabled(true)
	setLooterEnabled(true)
end

function DownNorth()
	setTargetingEnabled(false)
	setLooterEnabled(false)
	Self.Turn(NORTH)
	Self.Step(NORTH)
	if (Self.Position().z ~= 9) or (Self.Position().z ~= 10) then
		Self.Cast("Exani Hur Down")
	end
	wait(1000)
	setTargetingEnabled(true)
	setLooterEnabled(true)
end

function DownEast()
	setTargetingEnabled(false)
	setLooterEnabled(false)
	Self.Turn(EAST)
	Self.Step(EAST)
	if (Self.Position().z ~= 9) or (Self.Position().z ~= 10) then
		Self.Cast("Exani Hur Down")
	end
	wait(1000)
	setTargetingEnabled(true)
	setLooterEnabled(true)
end

function DownSouth()
	setTargetingEnabled(false)
	setLooterEnabled(false)
	Self.Turn(SOUTH)
	Self.Step(SOUTH)
	if (Self.Position().z ~= 9) or (Self.Position().z ~= 10) then
		Self.Cast("Exani Hur Down")
	end
	wait(1000)
	setTargetingEnabled(true)
	setLooterEnabled(true)
end

function DownWest()
	setTargetingEnabled(false)
	setLooterEnabled(false)
	Self.Turn(WEST)
	Self.Step(WEST)
	if (Self.Position().z ~= 9) or (Self.Position().z ~= 10) then
		Self.Cast("Exani Hur Down")
	end
	wait(1000)
	setTargetingEnabled(true)
	setLooterEnabled(true)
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