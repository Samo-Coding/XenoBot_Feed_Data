--------------------------------------
---- Kazordoon West Mines By Roy! ----
------------- Version 1.0 ------------
--------------------------------------

------------------------------------------------------------
-------------- What cave do you want to hunt? --------------
------------------------------------------------------------
HuntCave = 'east' 	---- Choose if you want to hunt the 'east' cave or 'west' cave or 'both' caves.
------------------------------------------------------------
------------------------------------------------------------
------------------------------------------------------------

--Item IDs--
ManaPot = 237
HealthPot = 7642
AmmoID = 15793

--Amount to Buy--
BuyMana = 400
BuyHealth = 30
MaxAmmo = 1600

--Amount to Refill--
MinCap = 100
NeedMana = 50
NeedHealth = 10
NeedAmmo = 200

--Price of Items--
ManaPrice = 80
HealthPrice = 190

AmmoBP = "Blue Backpack"
GoldBP = 8860      --ID of your gold backpack (cascaded).
StackDP = 0	-- Slot of DP that will be Stackable Items.
RareDP = 1	-- Slot of DP that will be Non-Stackable Items.
RingDP = 2	-- Slot of DP that will be Ring and Amulet Items.
AmmoDP = 3	-- Slot of DP that will be for your ammunition.
 
----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Kazordoon Drillworms By Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  
 
--===========##[FUNCTIONS]##===========--

function WhatCave()
	if (HuntCave == 'both') then
	elseif (HuntCave == 'east') then
	elseif (HuntCave == 'west') then
		Walker.Goto("WestCave")
	end
end

function AndWest()
	if (HuntCave == 'both') and ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > NeedMana)) and ((Self.ItemCount(HealthPot) > NeedHealth)) and ((Self.ItemCount(AmmoID) > NeedAmmo)) then
		Walker.Goto("WestCave")
	else
		Walker.Goto("GoRefill")
	end
end

function AndEast()
	if (HuntCave == 'both') and ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > NeedMana)) and ((Self.ItemCount(HealthPot) > NeedHealth)) and ((Self.ItemCount(AmmoID) > NeedAmmo)) then
		Walker.Goto("EastCave")
	else
		Walker.Goto("GoRefill")
	end
end

function HaveAmmo()
	if (Self.ItemCount(AmmoID) < 1000) then
		Walker.Goto("AmmoAgain")
	else
	end
end

function LastCheck()
	if (Self.ItemCount(AmmoID) < 1000) then
		Walker.Stop()
	else
		Walker.Goto("goDPtoBoat")
	end
end

function Refill()
	Walker.Goto("GoRefill")
end

function Restart()
	Walker.Goto("Start")
end

function HaveStam()
	if (LogoutStamina) and (Self.Stamina() < 960) then
		Walker.Stop()
	else
		Walker.Start()
	end
end

-----------------East Cave-----------------

function RestartEast()
	if (HuntCave == 'both') or ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) or ((Self.ItemCount(AmmoID) <= NeedAmmo)) then
		Walker.Goto("LeaveEast")
	else
		Walker.Goto("HuntEast")
	end
end

function CheckEast()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) or ((Self.ItemCount(AmmoID) <= NeedAmmo)) then
        gotoLabel("LeaveEast")
	end
end

-----------------East Cave-----------------

function RestartWest()
	if (HuntCave == 'both') or ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) or ((Self.ItemCount(AmmoID) <= NeedAmmo)) then
		Walker.Goto("LeaveWest")
	else
		Walker.Goto("HuntWest")
	end
end

function CheckWest()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) or ((Self.ItemCount(AmmoID) <= NeedAmmo)) then
        gotoLabel("LeaveWest")
	end
end

-----------------Shops and Town------------------

function DPtoBoat()
	setWalkerEnabled(false)
	if(Self.Position().x == 32654 and Self.Position().y == 31901 and Self.Position().z == 8) then
		Self.UseItemFromGround(Self.Position().x-1, Self.Position().y, Self.Position().z)
	else
		Walker.Goto("goDPtoBoat")
	end
	wait(1000,2000)
	setWalkerEnabled(true)
end

function BoattoDP()
	setWalkerEnabled(false)
	if(Self.Position().x == 32674 and Self.Position().y == 31974 and Self.Position().z == 15) then
		Self.UseItemFromGround(Self.Position().x+1, Self.Position().y, Self.Position().z)
	else
		Walker.Goto("goBoattoDP")
	end
	wait(1000,2000)
	setWalkerEnabled(true)
end

function Deposit()
	Walker.Stop()
	Self.ReachDepot()
	Self.DepositItems(
	{5880,StackDP},
    {3370,RareDP},
    {3371,RareDP},
    {5879,StackDP},
    {3071,RareDP},
    {7408,RingDP},
    {828,RareDP},
    {3055,RareDP},
    {3010,StackDP},
    {9644,StackDP},
    {3029,StackDP},
    {9692,StackDP},
    {11485,StackDP},
    {12600,StackDP},
	{3053,RingDP},
    {236,StackDP},
    {16135,StackDP},
    {10305,StackDP},
    {16123,StackDP},
	{12600,StackDP},
    {16122,StackDP},
    {16124,StackDP},
	{16133,StackDP},
    {3097,RingDP},
	{814,RingDP},
    {5880,StackDP},
	{7452,RareDP}
	)
	wait(1500,1900)
end

function GetAmmo()
	Walker.Stop()
	Self.ReachDepot()
	wait(1000)
	local AmmotoWithdraw = (MaxAmmo-Self.ItemCount(AmmoID))
	Self.WithdrawItems2(AmmoDP, {AmmoID, 0, AmmotoWithdraw})
	wait(1000,1900)
	Walker.Start()
end

function Bank()
	setWalkerEnabled(false)
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("deposit all")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	if
		(Self.ItemCount(ManaPot) < BuyMana) then
		Self.WithdrawMoney((ManaPrice*(BuyMana-Self.ItemCount(ManaPot))))
	end
	if
		(Self.ItemCount(HealthPot) < BuyHealth) then
		Self.WithdrawMoney((HealthPrice*(BuyHealth-Self.ItemCount(HealthPot))))
	end
	Self.WithdrawMoney(500)
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	Self.SayToNpc({"ticket", "yes"}, 65)
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function PotionCheck()
	if (Self.ItemCount(ManaPot) < BuyMana) and (Self.ItemCount(AmmoID) < MaxAmmo) then
	else
		Walker.Goto("goDPtoBoat")
	end
end

function Potions()
	setWalkerEnabled(false)
	Creature.Follow("Sigurd")
	delayWalker(7000)
	Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
	sleep(math.random(1200, 1700))
	if (Self.ItemCount(ManaPot) < BuyMana) then
		BuyItems(ManaPot, BuyMana)
		wait(500)
		BuyItems(ManaPot, BuyMana)
		wait(1500)
		BuyItems(ManaPot, BuyMana)
		wait(500)
		BuyItems(ManaPot, BuyMana)
		wait(1500)
		BuyItems(ManaPot, BuyMana)
		wait(500)
		BuyItems(ManaPot, BuyMana)
		wait(1500)
		BuyItems(ManaPot, BuyMana)
		wait(500)
		BuyItems(ManaPot, BuyMana)
		wait(1500)
		BuyItems(ManaPot, BuyMana)
		wait(500)
		BuyItems(ManaPot, BuyMana)
		wait(1500)
	end
	if (Self.ItemCount(HealthPot) < BuyHealth) then
		BuyItems(HealthPot, BuyHealth)
		wait(500)
	end
	wait(200, 500)
	Self.StopFollow()
	Self.SayToNpc("bye")
	setWalkerEnabled(true)	
end

function OpenBps()
		setWalkerEnabled(false)
		Container.Close(GoldBP)
		wait(1000)		
		Container.GetFirst():OpenChildren(GoldBP)
		wait(1000)
		Container.GetByName(GoldBP):Minimize()
		setWalkerEnabled(true)
end

------------------------------------
----------Other Functions-----------
----------DO NOT MESS HERE----------
------------------------------------

function BuyItems(item, count) -- item = item id, count = how many you want to buy up to
	wait(900, 1200)
	if (Self.ItemCount(item) < count) then
		Self.ShopBuyItem(item, (count-Self.ItemCount(item)))
		wait(200, 500)
	end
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

Self.ReachDepot = function (tries)
    local tries = tries or 3
    setWalkerEnabled(false)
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
                    setWalkerEnabled(true)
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

function Self.WithdrawItems2(slot, ...)
    local function withdrawFromChildContainers(items, parent, slot)
        local bid = parent:GetItemData(slot).id
        if (#items > 0) and (Item.isContainer(bid)) then
            parent:UseItem(slot, true) -- open backpack on the slot
        else
            return true
        end
        wait(500, 900)
        local child = Container.GetLast() -- get the child opened backpack
        if (child:ID() == bid) then -- the child bp id matches the itemid clicked, close enough
            local childCount = child:ItemCount()
            local offset = 0
            local count = {}
            for spot = 0, childCount - 1 do -- loop through all the items in depot backpack
                local item = child:GetItemData(spot - offset)
                local data, index = table.contains(items, item.id, 1)--, table.find(items, item.id)
                if (data) then
                    if (not count[item.id]) then count[item.id] = 0 end -- start the count
                    local DestinationBp = Container.GetByName(AmmoBP)
					local dest = DestinationBp
                    local skip = false
                    local toMove = item.count -- we think we're going to move all the item at first, this may change below
                    
                    local slotnum = tonumber(data[2])
                    if (slotnum) then
                        slot = slotnum
                    end
                    toMove = math.min(data[3] - count[item.id], item.count) -- get what's left to withdraw or all of the item, whichever is least
                    if((count[item.id] + toMove) > data[3])then -- this is probably not needed, but just incase we are trying to move more than the limit
                        skip = true -- skip the entire moving
                        table.remove(items, index) -- remove the item from the list
                    end
                    
                    if not (skip) then
                        local compCount = child:CountItemsOfID(item.id)
                        child:MoveItemToContainer(spot - offset, dest:Index(), slot, toMove)
                        wait(500, 900)
                        if(compCount > child:CountItemsOfID(item.id))then -- less of the itemid in there now, item moved successfully.. most likely.
                            count[item.id] = count[item.id] + toMove
                            if(toMove == item.count)then -- if we deposited a full item stack then decrease the offset, if not remove the item since we're done.
                                offset = offset + 1
                            else
                                table.remove(items, index)
                            end
                        else
                            return true -- we didn't move the item, container is full. TODO: recurse the player containers.
                        end
                    end
                end
            end
            return withdrawFromChildContainers(items, child, child:ItemCount() - 1)
        end
        return false
    end
    setBotEnabled(false) -- turn off walker/looter/targeter
    local depot = Self.OpenDepot()
    if (depot) then -- did we open depot?
		local items = {}
		for i = 1, #arg do
			local data = arg[i]
			items[i] = {Item.GetItemIDFromDualInput(data[1]), data[2], data[3]}
		end
		
        withdrawFromChildContainers(items, depot, slot)
    end
    setBotEnabled(true)
    delayWalker(2500)
end