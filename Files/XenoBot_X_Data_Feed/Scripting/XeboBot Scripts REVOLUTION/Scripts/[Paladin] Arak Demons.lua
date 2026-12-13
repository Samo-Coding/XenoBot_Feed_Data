--Item IDs--
ManaPot = 237
HealthPot = 236
Distance = 7378
Food = 3725

--Distanceunt to Buy--
BuyMana = 700
BuyHealth = 100
BuyDistance = 60
BuyFood = 100

--Distanceunt to Refill--
MinCap = 50
NeedMana = 100
NeedHealth = 20
NeedDistance = 20
NeedFood = 50

--Price of Items--
ManaPrice = 80
HealthPrice = 100
DistancePrice = 15
FoodPrice = 10

GoldBP = 5949              --ID of your gold backpack (cascaded).
 
----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Arak Demons Made by Roy!")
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

function ResetHunt()
	gotoLabel("Hunt")
end

function StepNorth()
	setWalkerEnabled(false)
	delayWalker(5000)
	Self.Step(NORTH)
	wait(1000, 2000)
	setWalkerEnabled(true)
end
 
function StepSouth()
	setWalkerEnabled(false)
	delayWalker(5000)
	Self.Step(SOUTH)
	wait(1000, 2000)
	setWalkerEnabled(true)
end
 
function Depositer()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({3006, 0}, {3360, 0}, {825, 0}, {3567, 0}, {11454, 1}, {3081, 0}, {12308, 0}, {5907, 0}, {3554, 0}, 
	{3079, 0}, {5911, 1}, {7412, 0}, {3281, 0}, {7419, 0}, {3381, 0}, {3382, 0}, {821, 0}, {826, 0}, {811, 0}, {812, 0},
	{7456, 0}, {3419, 0}, {8073, 0}, {5904, 1}, {3324, 0}, {7397, 0}, {7440, 1}, {3416, 0}, {3280, 0}, {5898, 1}, {8084, 0},
	{7400, 0}, {3071, 0}, {7394, 0}, {3067, 0}, {3574, 0}, {7430, 0}, {3385, 0}, {7443, 1}, {5875, 0}, {3322, 0}, {3065, 0},
	{3415, 0}, {5896, 1}, {3418, 0}, {3279, 0}, {3069, 0}, {3072, 0}, {5894, 1}, {12541, 1}, {3297, 0}, {3429, 0}, {3034, 1},
	{3028, 1}, {3027, 1}, {3048, 0}, {3032, 1}, {11475, 1}, {3030, 1}, {11510, 1}, {3049, 0}, {3051, 0}, {3075, 0}, {5897, 1},
	{5902, 1}, {3076, 0}, {9645, 1}, {239, 1}, {10320, 1}, {9639, 1}, {3085, 0}, {7368, 1}, {11457, 1}, {5877, 1},
	{5913, 1}, {5920, 1}, {11512, 1}, {3061, 1}, {9647, 1}, {11474, 1}, {3052, 0}, {268, 1},
	{10303, 1}, {266, 1}, {3029, 1})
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
