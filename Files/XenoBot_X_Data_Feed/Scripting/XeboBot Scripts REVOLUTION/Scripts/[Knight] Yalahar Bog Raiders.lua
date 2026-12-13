---------------------------------
-------Yalahar Bog Raiders-------
-------By Hypn0tic Ki11er--------
-------------Enjoy!!!------------
---------------------------------

-----Backpack Settings------
GoldBP = "Beach Backpack" -- Name of your current Gold Backpack
LootBP = "Crystal Backpack" -- Name of your current Loot Backpack


--------Hunt Options--------
HuntDown1 = true --Do you want to hunt Nightmares and Mutated Tigers?

--------Deoisitor Settings--------
Stack = 0 --In what slot (inside Depot) do you want to deposit Stackable items? (0 = 1)
NStack = 1 --In what slot (inside Depot) do you want to deposit Non-stackable items? (1 = 2)

--------Soft Boots Settings-------
SoftBoots = true --Whether you are using Soft Boots.
SecondaryBootID = 4033 --Boots you use (when not using softs(keep it in main BP       4033 = Draken Boots. 3079 = Boots of Haste.
BoatAccess = true --Can you travel with Karith (Yalahar) to Venore (Without going through Liberty Bay)?

---------Checker Settings---------
LeaveNoSofts = true --Whether you want to leave if you don't have any soft boots left.
LeaveUponGoldAmount = true --Whether you want to leave upon reaching a certain gold amount (determined below).
GoldToLeave = 6000 --Amount of gold before you leave the cave.
MinCap = 15 --At what capacity do you want to leave the cave?
ManasToLeave = 45 --How many Mana Potions to leave the cave?
HealthsToLeave = 30 --How many Health Potions to leave the cave?

---------Purchase Settings---------
---Support---
WantedHPS = 75 --How many Health Potions do you want in your BP?
WantedMPS = 700 --How many Mana Potions do you want in your BP?
HealthCost = 190 --How much each Health Potion costs.
ManaCost = 50 --How much each Mana Potion costs.
HealthPotID = 239 --Health Potion ID.
ManaPotID = 268 --Mana Potion ID.

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
loadSettings("[Knight] Yalahar Bog Raiders", "All")
setTargetingEnabled(true)
setLooterEnabled(true)

function onWalkerSelectLabel(labelName)
if (labelName == "ItitialChecker") then
	setWalkerEnabled(false)
        if ((Self.ItemCount(3549) == 0)) and ((Self.ItemCount(6529) == 0)) and ((SoftBoots == true)) or ((Self.ItemCount(ManaPotID) < WantedMPS)) or ((Self.ItemCount(HealthPotID) < WantedHPS)) or (LeaveUponGoldAmount == true) and ((Self.ItemCount(3031) <= 3000)) then
		gotoLabel("Depot")
		setWalkerEnabled(true)
		else
			gotoLabel("ToHunt")
			setWalkerEnabled(true)
		end
elseif (labelName == "ResetBP") then
	setWalkerEnabled(false)
	Self.CloseContainers()
	repeat
		wait(900)
	until (Self.UseItemFromEquipment("backpack") > 0)
	wait (1000)
	Container.GetFirst():OpenChildren(Item.GetID(GoldBP), Item.GetID(LootBP))
	setWalkerEnabled(true)
elseif (labelName == "Bank") then
	setWalkerEnabled(false)
	delayWalker(7000) --Stops walker so that the character doesn't move away from the NPC.
	Self.SayToNpc("hi")
	sleep(math.random(700, 1400)) --Sleep between everything the character says to avoid suspicion.
	Self.SayToNpc("deposit all")
	sleep(math.random(300, 1000)) --Sleep between everything the character says to avoid suspicion.
	Self.SayToNpc("yes")
	sleep(math.random(700, 1400)) --Sleep between everything the character says to avoid suspicion.
	Self.WithdrawMoney((ManaCost*(WantedMPS-Self.ItemCount(ManaPotID))))
	Self.WithdrawMoney((HealthCost*(WantedHPS-Self.ItemCount(HealthPotID))))
	if ((SoftBoots == true)) and ((BoatAccess == true)) and ((Self.ItemCount(3549) == 0)) and ((Self.ItemCount(6529) == 0)) then
			Self.WithdrawMoney((10000*(Self.ItemCount(6530))))
			Self.WithdrawMoney(370)
			wait(500)
		elseif ((SoftBoots == true)) and ((BoatAccess == false)) and ((Self.ItemCount(3549) == 0)) and ((Self.ItemCount(6529) == 0)) then
			Self.WithdrawMoney((10000*(Self.ItemCount(6530))))
			Self.WithdrawMoney(1160)
			wait(500)
		else
			wait(500)
	end
	sleep(math.random(800, 1500)) --Sleep between everything the character says to avoid suspicion.
	setWalkerEnabled(true)
elseif (labelName == "Depositor") then
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems(
		{6499, Stack}, --Demonic Essence
		{10312, Stack}, --Scythe Leg
		{10311, Stack}, --Sabretooth
		{10306, Stack}, --Essence of a Bad Dream
		{9667, Stack}, --Boggy Dreads
		{10293, Stack}, --Striped Fur
		{10308, Stack}, --Mutated Flesh
		{9055, Stack}, --Glob of Tar
		{9054, Stack}, --Glob of Acid Slime
		{9053, Stack}, --Glob of Mercury
		{5944, Stack}, --Soul Orb
		{6574, Stack}, --Bar of Chocolate
		{841, Stack},  --Peanut
		{3054, NStack}, --Silver Amulet
		{3079, NStack}, --Boots of Haste
		{8063, NStack}, --Paladin Armor
		{7451, NStack}, --Shadow Sceptre
		{3342, NStack}, --War Axe
		{8043, NStack}, --Focus Cape
		{7436, NStack}, --Knight Legs
		{3371, NStack}, --Angelic Axe
		{5668, NStack}, --Mysterious Voodoo Doll
		{8084, NStack}, --Springsprout Rod
		{6525, NStack}, --Skeleton Decoration
		{7454, NStack}, --Glorious Axe
		{7387, NStack}, --Diamond Sceptre
		{3385, NStack}, --Crown Helmet
		{3415, NStack}, --Guardian Shield
		{9027, NStack}, --Crystal Of Focus
		{6299, NStack}, --Death Ring
		{3432, NStack}, --Ancient Shield
		{8044, NStack} --Belted Cape
)
wait(1500,1900)
	setWalkerEnabled(true)
elseif (labelName == "BuyPotions") then
	setWalkerEnabled(false)
	delayWalker(10000) --Stops walker so that the character doesn't move away from the NPC.
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700)) --Sleep between everything the character says to avoid suspicion.
	Self.SayToNpc({"Hi", "flasks", "yes", "yes", "yes", "yes", "yes", "Trade"}, 100)
	sleep(math.random(800, 1700)) --Sleep between everything the character says to avoid suspicion.
	Self.SayToNpc("trade")
	sleep(math.random(2000, 2400)) --Sleep between everything the character says to avoid suspicion.
	buyitems(ManaPotID, (WantedMPS-Self.ItemCount(ManaPotID)))
	buyitems(HealthPotID, (WantedHPS-Self.ItemCount(HealthPotID)))
	sleep(math.random(800, 1700)) --Sleep between everything the character says to avoid suspicion.
	setWalkerEnabled(true)
elseif (labelName == "Checker") then
	if ((Self.ItemCount(3549) == 0)) and ((Self.ItemCount(6529) == 0)) and (Self.Feet().id ~= 6529) and ((LeaveNoSofts == true)) and ((SoftBoots == true)) or (Self.Cap() <= MinCap) or ((Self.ItemCount(ManaPotID) < ManasToLeave)) or ((Self.ItemCount(HealthPotID) < HealthsToLeave)) or (LeaveUponGoldAmount == true) and ((Self.ItemCount(3031) >= GoldToLeave)) then
		wait(500)
		gotoLabel("Leave")
	else
		wait(500)
	end
elseif (labelName == "EndChecker") then
	if ((Self.ItemCount(3549) == 0)) and ((Self.ItemCount(6529) == 0)) and (Self.Feet().id ~= 6529) and ((LeaveNoSofts == true)) and ((SoftBoots == true)) or (Self.Cap() <= MinCap) or ((Self.ItemCount(ManaPotID) < ManasToLeave)) or ((Self.ItemCount(HealthPotID) < HealthsToLeave)) or (LeaveUponGoldAmount == true) and ((Self.ItemCount(3031) >= GoldToLeave)) then
		wait(500)
		gotoLabel("Leave")
	else
		wait(500)
		gotoLabel("KeepHunting")
	end
elseif (labelName == "DownCheck1") then
	if (HuntDown1 == false) then
		wait(500)
		gotoLabel("NoDown1")
	else
		wait(500)
	end
elseif (labelName == "DownCheck2") then
	if (HuntDown1 == false) then
		wait(500)
		gotoLabel("NoDown2")
	else
		wait(500)
	end
elseif (labelName == "DownCheck3") then
	if (HuntDown1 == false) then
		wait(500)
		gotoLabel("NoDown3")
	else
		wait(500)
	end
elseif (labelName == "DownCheck4") then
	if (HuntDown1 == false) then
		wait(500)
		gotoLabel("NoDown4")
	else
		wait(500)
	end
elseif (labelName == "DownCheck5") then
	if (HuntDown1 == false) then
		wait(500)
		gotoLabel("NoDown5")
	else
		wait(500)
	end
elseif (labelName == "CheckSofts") then
	delayWalker(1000)
	setWalkerEnabled(false)
	if ((Self.ItemCount(3549) == 0)) and ((Self.ItemCount(6529) == 0)) and ((SoftBoots == true)) then
		gotoLabel("ToVenore")
		setWalkerEnabled(true)
	else
		gotoLabel("ToHunt")
		setWalkerEnabled(true)
	end
elseif (labelName == "KeepHunting") then
	if (Self.Feet().id ~= 3549) and (Self.Feet().id ~= 6529) and ((SoftBoots == true)) then
		if ((Self.ItemCount(3549) == 0)) then
			setWalkerEnabled(false)
			Self.Equip(6529, "feet")
			wait(500)
			setWalkerEnabled(true)
		else
			setWalkerEnabled(false)
			Self.Equip(3549, "feet")
			wait(500)
			setWalkerEnabled(true)
		end
	end
elseif (labelName == "Leave") then
	setWalkerEnabled(false)
	Self.Equip(SecondaryBootID, "feet")
	wait(500)
	setWalkerEnabled(true)
end
end

----------------------------------------
------------OTHER FUNCTIONS-------------
------------DO NOT MESS HERE------------
----------------------------------------

function buyitems(item, count)
	count = tonumber(count) or 1
	repeat
		local amnt = math.min(count, 100)
		if(Self.ShopBuyItem(item, amnt) == 0)then
			return printf("ERROR: failed to buy item: %s", tostring(item))
		end
        wait(200,500)
		count = (count - amnt)
	until count <= 0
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

function closeBackpacks()
    local displayName = "CloseBackpacks"
    local tmpBP = Container.GetFirst() 
    local cascaded = {}
    while tmpBP:isOpen() do
        for spot = 0, tmpBP:ItemCount() do
            local item = tmpBP:GetItemData(spot)
            if item.id == tmpBP:ID() then
                table.insert(cascaded, tmpBP:ID())
                tmpBP = tmpBP:GetNext()
            end
        end
        tmpBP = Container.GetFirst()
        if not table.contains(cascaded, tmpBP:ID()) or tmpBP:ItemCount() == 0 then -- Backpack is main or last cascaded. Closing...
            Self.UseItem(tmpBP:ID())
            wait(500, 900)
        end
        if #cascaded > 0 then -- Any cascaded backpacks?
            for i = 1, #cascaded do
                if tmpBP:ID() == cascaded[i] then -- Found cascaded backpack.
                    if tmpBP:ItemCount() > 0 then -- Backpack contains atleast one item, check for another bp.
                        for spot = 0, tmpBP:ItemCount() do
                            local item = tmpBP:GetItemData(spot)
                            if item.id == tmpBP:ID() then -- Found anoter cascade bp, opening...
                                tmpBP:UseItem(spot, true)
                                break
                            end
                        end
                    end
                end
            end
        end
        wait(500, 900)
        tmpBP = Container.GetFirst() -- Get a new bp to check.
        if tmpBP:ID() == 0 then -- No more open backpacks.
            print("All backpacks were successfully closed.")
        end
    end
    return true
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

function openBackpacks(...)
    local displayName = "OpenBackpacks"
    local backpacks = {...}
    Self.UseItem(Self.Backpack().id) -- Open main backpack.
    print("Opening main backpack.")
    wait(500, 900)
    main = Container.GetFirst()
    if #backpacks > 0 then
        for i = 1, #backpacks do
            if type(backpacks[i]) == 'table' then -- Is parent container specified?
                tmpBP = Container.GetByName(backpacks[i][1])
                for spot = 0, tmpBP:ItemCount() do
                    item = tmpBP:GetItemData(spot)
                    if item.id == backpacks[i][2] then
                        tmpBP:UseItem(spot)
                        print("Opening backpack from list. " .. backpacks[i][1] .. ", " .. backpacks[i][2])
                        wait(500, 800)
                    end
                end
            else -- If there is no parent specified we will use the main bp.
                for spot = 0, main:ItemCount() do
                    item = main:GetItemData(spot)
                    if item.id == backpacks[i] then
                        main:UseItem(spot)
                        print("Opening backpack from list, " .. backpacks[i])
                        wait(500, 800)
                    end
                end
            end
        end
        local indexes = Container.GetIndexes()
        for i = 1, #indexes do
            if type(backpacks[i]) == "table" then
                if Container.GetFromIndex(indexes[i]):ID() ~= backpacks[i][1] then
                    return false
                end
            else
                if Container.GetFromIndex(indexes[i]):ID() ~= backpacks[i] then
                    return false
                end
            end
        end
        return true
    end
end

function getOpenBackpacks()
    local indexes = Container.GetIndexes() -- Find index for all open backpacks
    local open = {} -- Create a place to store our open backpacks
    for i = 1, #indexes do -- Search all open backpacks
        tmpBP = Container.GetFromIndex(indexes[i])
        table.insert(open, tmpBP:ID()) -- Store this backpack
    end
    return open -- Return found backpacks
end

function resetBackpacks(tries)
    setWalkerEnabled(false)
    local open = getOpenBackpacks() -- Save a list of open backpacks
    local tries = 3 -- Give the script 3 tries to achieve a successful reset.
    repeat
        closeBackpacks() -- Close all backpacks
        wait(600, 800) -- wait a little bit
        local reopen = openBackpacks(unpack(open)) -- I store the return from openBackpacks, true if successfull, false otherwise
        if tries == 0 then -- Check how many tries function has left
            print("BackpackReset failed!") -- Tell the user reset has failed
            return false
        end
        tries = tries - 1 -- One try has been spent
    until reopen -- If reopen is true it means all backpacks were opened successfully and function is done
    print("BackpackReset was successfull!") -- Tell user reset was successful
    setWalkerEnabled(true)
    return true
end
