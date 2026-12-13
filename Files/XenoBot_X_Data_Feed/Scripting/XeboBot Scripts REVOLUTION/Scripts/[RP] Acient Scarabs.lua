--Item IDs--
ManaPot = 237
AmmoID = 7378

--Distanceunt to Buy--
BuyMana = 200
MaxAmmo = 20

--Distanceunt to Refill--
MinCap = 10
NeedMana = 25
MinAmmo = 8

--Price of Items--
ManaPrice = 80
AmmoPrice = 20

GoldBP = 'Golden Backpack'

StackDP = 0	-- Slot of BP that will be Stackable Items.
RareDP = 1	-- Slot of BP that will be Non-Stackable Items.
 
----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Ancient Scarabs Made by Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  
 
--===========##[FUNCTIONS]##===========--
 
function Check()
    if (Self.Cap() <= MinCap) or (Self.ItemCount(ManaPot) <= NeedMana) or (Self.ItemCount(AmmoID) <= MinAmmo) then
		gotoLabel("Leave")
	else
	end
end

function ResetHunt()
	if (Self.Cap() <= MinCap) or (Self.ItemCount(ManaPot) <= NeedMana) or (Self.ItemCount(AmmoID) <= MinAmmo) then
	gotoLabel("Leave")
	else
	gotoLabel("Hunt")
	end
end

function Restart()
	gotoLabel("Start")
end

function CheckSofts()
	if (Self.ItemCount(6530) > 0) or (Self.Feet().id == 6530) then
		gotoLabel("RefillSofts")
	else
	end
end

function SoftsDone()
	gotoLabel("ToHunt")
end

function Deposit()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems(
	{830,RareDP}, --<!-- terra hood -->
    {3440,RareDP}, --<!-- scarab shield -->
    {3328,RareDP}, --<!-- daramanian waraxe -->
    {9631,StackDP}, --<!-- scarab pincers -->
    {3032,StackDP}, --<!-- small emerald -->
    {3025,RareDP}, --<!-- ancient amulet -->
    {3018,RareDP}, --<!-- scarab amulet -->
    {3033,StackDP}, --<!-- small amethyst -->
    {3042,StackDP}, --<!-- scarab coin -->
    {236,RareDP}, --<!-- strong health potion -->
    {9641,StackDP} --<!-- piece of scarab shell -->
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
	if
		(Self.ItemCount(AmmoID) < MaxAmmo) then
		Self.WithdrawMoney((AmmoPrice*(MaxAmmo-Self.ItemCount(AmmoID))))
	end
	if
		(Self.ItemCount(6530) > 0) or (Self.Feet().id == 6530) then
		Self.WithdrawMoney(12000)
	end
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function Potions()
	setWalkerEnabled(false)
	delayWalker(7000) 
	Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "trade"}, 65)
	sleep(math.random(1200, 1700))
	if (Self.ItemCount(ManaPot) < BuyMana) then
		BuyItems(ManaPot, BuyMana)
		wait(500)
		BuyItems(ManaPot, BuyMana)
		wait(1500)
		BuyItems(ManaPot, BuyMana)
		wait(500)
	end
	wait(200, 500)		
	setWalkerEnabled(true)	
end

function Ammo()
	setWalkerEnabled(false)
	delayWalker(7000) 
	Self.SayToNpc({"hi", "trade"}, 65)
	sleep(math.random(1200, 1700))
	if (Self.ItemCount(AmmoID) < MaxAmmo) then
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
	end
	wait(200, 500)		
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

function ToAnkrahmun()
	setWalkerEnabled(false)
	Creature.Follow("Captain Fearless")
	wait(3000,4000)
	Self.SayToNpc({"hi", "ankrahmun", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function resetbp()
	Walker.Stop()
	Container.Close(GoldBP)
	wait(1000)
	Container.GetFirst():OpenChildren(GoldBP)
	wait(1000)
	Container.GetByName(GoldBP):Minimize()
	if (HideEquipment) then
		Client.HideEquipment()
		wait(1000)
	end
	Walker.Start()	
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
