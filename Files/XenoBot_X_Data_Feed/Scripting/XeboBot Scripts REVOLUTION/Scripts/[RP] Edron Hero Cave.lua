--Item IDs--
ManaPot = 237
HealthPot = 236
Distance = 7378
Food = 3725

--Distanceunt to Buy--
BuyMana = 400
BuyHealth = 20
BuyDistance = 55
BuyFood = 100

--Distanceunt to Refill--
MinCap = 10
NeedMana = 100
NeedHealth = 10
NeedDistance = 10
NeedFood = 30

--Price of Items--
ManaPrice = 80
HealthPrice = 100
DistancePrice = 15
FoodPrice = 10

GoldBP = 8860              --ID of your gold backpack (cascaded).
 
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
 
function Check1()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) or ((Self.ItemCount(Distance) <= NeedDistance)) then
        gotoLabel("Leave1")
    else
	end
end

function Check2()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= NeedMana)) or ((Self.ItemCount(HealthPot) <= NeedHealth)) or ((Self.ItemCount(Distance) <= NeedDistance)) then
        gotoLabel("Leave2")
    else
	end
end

function ResetHunt()
	gotoLabel("Hunt")
end

function Reset()
	gotoLabel("Start")
end
 
function ToLeave1()
	gotoLabel("Leave1")
end

function CheckSofts()
	if (Self.ItemCount(6530) > 0) or (Self.Feet().id == 6530) then
		gotoLabel("RefillSofts")
	else
	end
end

function SoftsDone()
	gotoLabel("NoSofts")
end
 
function Depositer()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({268, 1}, {11475, 1}, {3324, 0}, {266, 1}, {3071, 0}, {3027, 1}, {9647, 1}, {2995, 0},
	{3067, 0}, {5911, 1}, {3381, 0}, {3382, 0}, {3385, 0}, {3065, 0}, {3419, 0}, {3280, 0}, {3048, 0}, {239, 1}, {3034, 1},
	{10320, 1}, {8073, 0}, {7456, 0}, {3574, 0}, {5877, 1}, {5920, 1}, {3322, 0}, {3297, 0}, {3416, 0}, {3028, 1},
	{3061, 1}, {7430, 0}, {5898, 1}, {3418, 0}, {3415, 0}, {5896, 1}, {5897, 1}, {5907, 0}, {5875, 0}, {5894, 1},
	{12308, 0}, {3069, 0})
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
	if
		(Self.ItemCount(6530) > 0) or (Self.Feet().id == 6530) then
		Self.WithdrawMoney(10000)
	end
	Self.SayToNpc("withdraw 3000")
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
	Self.SayToNpc("no")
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

function ReopenBps()
		setWalkerEnabled(false)
		Container.Close(GoldBP)
		wait(1000)		
		Container.GetFirst():OpenChildren(GoldBP)
		wait(1000)
		Container.GetByName(GoldBP):Minimize()
		setWalkerEnabled(true)
end

function SoftBoots()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "soft boots", "yes"}, 65)
	wait(700,1000)
	setWalkerEnabled(true)
end

function ToVenore()
	setWalkerEnabled(false)
	Creature.Follow("Captain Sinbeard")
	wait(3000,4000)
	Self.SayToNpc({"hi", "venore", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function ToEdron()
	setWalkerEnabled(false)
	Creature.Follow("Captain Fearless")
	wait(3000,4000)
	Self.SayToNpc({"hi", "edron", "yes"}, 70, 5)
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
