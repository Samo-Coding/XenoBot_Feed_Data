--Item IDs--
ManaPot = 237
HealthPot = 236
Distance = 7378
Food = 3725

--Distanceunt to Buy--
BuyMana = 200
BuyHealth = 20
BuyDistance = 45
BuyFood = 100

--Distanceunt to Refill--
MinCap = 50
NeedMana = 40
NeedHealth = 10
NeedDistance = 10
NeedFood = 50

--Price of Items--
ManaPrice = 80
HealthPrice = 100
DistancePrice = 15
FoodPrice = 10
 
----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Goroma Cults Made by Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  
 
--===========##[FUNCTIONS]##===========--
 
function Check()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) or ((Self.ItemCount(Distance) <= NeedDistance)) then
        gotoLabel("Leave")
    else
	end
end

function PreCheck()
    if ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) or ((Self.ItemCount(Distance) <= NeedDistance)) then
        gotoLabel("Start")
    else
	end
end

function Reset()
	gotoLabel("Hunt")
end
 
function Deposit()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({268, 0}, {11512, 0}, {3069, 0}, {10276, 0}, {10315, 0}, {3324, 0}, {3567, 0}, {3071, 0}, {5801, 0}, {5668, 0}, {2995, 0}, {3055, 0}, {3067, 0}, {3566, 0}, {7424, 0}, {7426, 0}, {12308, 0}, {3065, 0}, {11652, 0}, {3030, 0}, {9638, 0}, {9639, 0}, {11492, 0}, {3032, 0}, {5810, 0}, {3029, 0}, {6087, 0}, {6088, 0}, {6089, 0}, {6090, 0})
	wait(1500,1900)
	setWalkerEnabled(true)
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
	if
		(Self.ItemCount(Distance) < BuyDistance) then
		Self.WithdrawMoney((DistancePrice*(BuyDistance-Self.ItemCount(Distance))))
	end
	if
		(Self.ItemCount(Food) < BuyFood) then
		Self.WithdrawMoney((FoodPrice*(BuyFood-Self.ItemCount(Food))))
	end
	Self.SayToNpc("withdraw 3000")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function Potions()
	setWalkerEnabled(false)
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("vial")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	Self.SayToNpc("trade")
	sleep(math.random(800, 1700))
	if
		(Self.ItemCount(ManaPot) < BuyMana) then
		buyitems(ManaPot, (BuyMana-Self.ItemCount(ManaPot)))
	end
	if
		(Self.ItemCount(HealthPot) < BuyHealth) then
		buyitems(HealthPot, (BuyHealth-Self.ItemCount(HealthPot)))
	end
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function DistanceShop()
	setWalkerEnabled(false)
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("trade")
	sleep(math.random(800, 1700))
	if
		(Self.ItemCount(Distance) < BuyDistance) then
		buyitems(Distance, (BuyDistance-Self.ItemCount(Distance)))
	end
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function CheckFood()
	setWalkerEnabled(false)
	if
		(Self.ItemCount(Food) < NeedFood) then
		gotoLabel("ToEdron")
	else
		gotoLabel("ToGoroma()")
	end
	setWalkerEnabled(true)
end

function ToEdron()
	setWalkerEnabled(false)
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("edron")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function FoodShop()
	setWalkerEnabled(false)
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("trade")
	sleep(math.random(800, 1700))
	buyitems(Food, (BuyFood-Self.ItemCount(Food)))
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function ToLB()
	setWalkerEnabled(false)
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("liberty bay")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function ToGoroma()
	setWalkerEnabled(false)
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("goroma")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function ToRefill()
	setWalkerEnabled(false)
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("liberty bay")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function ReopenBps()
	resetBackpacks()
end

------------------------------------
----------Other Functions-----------
----------DO NOT MESS HERE----------
------------------------------------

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

