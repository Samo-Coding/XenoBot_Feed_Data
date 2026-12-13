--Item IDs--
ManaPot = 268
HealthPot = 239
Food = 3725

--Distanceunt to Buy--
BuyMana = 400
BuyHealth = 30
BuyFood = 100

--Distanceunt to Refill--
MinCap = 50
NeedMana = 50
NeedHealth = 15

--Price of Items--
ManaPrice = 50
HealthPrice = 190
FoodPrice = 10

GoldBP = 2872      --ID of your gold backpack (cascaded).
StackDP = 0	-- Slot of BP that will be Stackable Items.
RareDP = 1	-- Slot of BP that will be Non-Stackable Items.
 
----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Made by Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  
 
--===========##[FUNCTIONS]##===========--
 
function Check()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) then
        gotoLabel("Leave")
    else
	end
end

function Reset()
	if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) then
        gotoLabel("Leave")
    else
		gotoLabel("Hunt")
	end
end
 
function Leave()
	setLooterEnabled(false)
end

function Depositer()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems(
	{3065,RareDP}, --<!-- terra rod -->
    {3037,RareDP}, --<!-- yellow gem -->
    {3556,StackDP}, --<!-- crocodile boots -->
    {5881,StackDP}, --<!-- lizard scale -->
    {3028,StackDP}, --<!-- small diamond -->
    {3032,StackDP}, --<!-- small emerald -->
    {3033,StackDP}, --<!-- small amethyst -->
    {5876,StackDP}, --<!-- lizard leather -->
    {3061,StackDP}, --<!-- life crystal -->
    {3052,RareDP}, --<!-- life ring -->
    {266,StackDP}, --<!-- health potion -->
    {10279,StackDP} --<!-- piece of crocodile leather -->
	)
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
	sleep(math.random(800, 1700))
	if
		(Self.ItemCount(HealthPot) < BuyHealth) then
		Self.WithdrawMoney((HealthPrice*(BuyHealth-Self.ItemCount(HealthPot))))
	end
	sleep(math.random(800, 1700))
	if
		(Self.ItemCount(Food) < BuyFood) then
		Self.WithdrawMoney((FoodPrice*(BuyFood-Self.ItemCount(Food))))
	end
	sleep(math.random(800, 1700))
	Self.SayToNpc("withdraw 5000")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function PotionShop()
	setWalkerEnabled(false)
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("vial")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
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

function ToEdron()
	setWalkerEnabled(false)
	Creature.Follow("Charles")
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("edron")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function ToPortHope()
	setWalkerEnabled(false)
	Creature.Follow("Captain Fearless")
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("port hope")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function OldAdall()
	setWalkerEnabled(false)
	Creature.Follow("Old Adall")
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("east")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setLooterEnabled(true)
	setWalkerEnabled(true)
end

function Lorek()
	setWalkerEnabled(false)
	Creature.Follow("Lorek")
	Self.SayToNpc("hi")
	sleep(math.random(800, 1700))
	Self.SayToNpc("centre")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function ReopenBps()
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