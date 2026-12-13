--Item IDs--
ManaPot = 237
HealthPot = 7642
Bolts = 15793

--Boltsunt to Buy--
BuyMana = 800
BuyHealth = 50
BuyBolts = 2100

--Boltsunt to Refill--
MinCap = 50
NeedMana = 100
NeedHealth = 20
NeedBolts = 200

--Price of Items--
ManaPrice = 80
HealthPrice = 190
BoltsPrice = 20

GoldBP = 2871      --ID of your gold backpack (cascaded).
StackDP = 0	-- Slot of BP that will be Stackable Items.
RareDP = 1	-- Slot of BP that will be Non-Stackable Items.
LowVDP = 2	-- Slot of BP that will be Low Value Items.
RingDP = 3	-- Slot of BP that will be Ring and Amulet Items.
BPDP = 4	-- Slot of BP that will be Jewelled Backpack Items.

Hardcore = false
 
----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Formorgar Mines Made by Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  
 
--===========##[FUNCTIONS]##===========--
 
function NorthCheck()
    if (Self.Cap() <= MinCap) or (Self.ItemCount(ManaPot) <= NeedMana) or (Self.ItemCount(HealthPot) <= NeedHealth) or (Self.ItemCount(Bolts) <= NeedBolts) then
		gotoLabel("NorthExit")
	else
	end
end

function SouthCheck1()
    if (Self.Cap() <= MinCap) or (Self.ItemCount(ManaPot) <= NeedMana) or (Self.ItemCount(HealthPot) <= NeedHealth) or (Self.ItemCount(Bolts) <= NeedBolts) then
		gotoLabel("SouthExit1")
	else
	end
end

function SouthCheck2()
    if (Self.Cap() <= MinCap) or (Self.ItemCount(ManaPot) <= NeedMana) or (Self.ItemCount(HealthPot) <= NeedHealth) or (Self.ItemCount(Bolts) <= NeedBolts) then
		gotoLabel("SouthExit2")
	else
	end
end

function Check1()
    if (Self.Cap() <= MinCap) or (Self.ItemCount(ManaPot) <= NeedMana) or (Self.ItemCount(HealthPot) <= NeedHealth) or (Self.ItemCount(Bolts) <= NeedBolts) then
		gotoLabel("Leave1")
	else
	end
end

function Right1()
    if (Self.Cap() <= MinCap) or (Self.ItemCount(ManaPot) <= NeedMana) or (Self.ItemCount(HealthPot) <= NeedHealth) or (Self.ItemCount(Bolts) <= NeedBolts) then
		gotoLabel("GoRight1")
	else
	end
end

function Right2()
    if (Self.Cap() <= MinCap) or (Self.ItemCount(ManaPot) <= NeedMana) or (Self.ItemCount(HealthPot) <= NeedHealth) or (Self.ItemCount(Bolts) <= NeedBolts) then
		gotoLabel("GoRight2")
	else
	end
end

function UporDown()
	if (Hardcore) then
		gotoLabel("GoDownStairs")
	else
		gotoLabel("HuntUp")
	end
end

function ResetRight()
	gotoLabel("HuntDown")
end

function ResetHunt()
	gotoLabel("HuntUp")
end

function Restart()
	gotoLabel("Start")
end

function GoLeave()
	gotoLabel("Leave")
end

function StepEast()
	setWalkerEnabled(false)
	delayWalker(5000)
	Self.Step(EAST)
	wait(1000, 2000)
	setWalkerEnabled(true)
end

function Up()
	setWalkerEnabled(false)
	Self.Turn('west')
    sleep(math.random(600, 1100))
    Self.Say("exani hur up")
    wait(2500)
	setWalkerEnabled(true)
end

function Down()
	setWalkerEnabled(false)
	Self.Turn('east')
    sleep(math.random(600, 1100))
    Self.Say("exani hur down")
    wait(2500)
	setWalkerEnabled(true)
end

function CheckStairs1()
	setWalkerEnabled(false)
	if(Self.Position().x == 32146 and Self.Position().y == 31083 and Self.Position().z == 5) then
		gotoLabel("UpStairs")
	end
	wait(1000,2000)
	setWalkerEnabled(true)
end

function CheckStairs2()
	setWalkerEnabled(false)
	if(Self.Position().x == 32144 and Self.Position().y == 31083 and Self.Position().z == 3) then
		gotoLabel("DownStairs")
	end
	wait(1000,2000)
	setWalkerEnabled(true)
end

function AtTop()
	setWalkerEnabled(false)
	if(Self.Position().z == 2) then
		gotoLabel("Top")
	else
		gotoLabel("LevitateUp")
	end
	wait(1000,2000)
	setWalkerEnabled(true)
end

function AtBottom()
	setWalkerEnabled(false)
	if(Self.Position().z == 5) then
		gotoLabel("Bottom")
	else
		gotoLabel("LevitateDown")
	end
	wait(1000,2000)
	setWalkerEnabled(true)
end

function DoorSouth()
	setWalkerEnabled(false)
	if(Self.Position().x == 32134 and Self.Position().y == 31094 and Self.Position().z == 6) then
		Self.UseDoor(Self.Position().x, Self.Position().y+1, Self.Position().z)
	else
		gotoLabel("ThroughDoor1")
	end
	wait(1000,2000)
	setWalkerEnabled(true)
end

function DoorNorth()
	setWalkerEnabled(false)
	if(Self.Position().x == 32134 and Self.Position().y == 31096 and Self.Position().z == 6) then
		Self.UseDoor(Self.Position().x, Self.Position().y-1, Self.Position().z)
	else
		gotoLabel("ThroughDoor2")
	end
	wait(1000,2000)
	setWalkerEnabled(true)
end
 
function LeverEast1()
	setWalkerEnabled(false)
	local item = Map.GetTopUseItem(32156, 31125, 10) 
	if (item.id == (2772)) then  
		Self.UseItemFromGround(32156, 31125, 10)
		wait(500, 1000)
	else
	end
	setWalkerEnabled(true)
end

function LeverEast2()
	setWalkerEnabled(false)
	local item = Map.GetTopUseItem(32156, 31125, 10) 
	if (item.id == (2773)) then  
		Self.UseItemFromGround(32156, 31125, 10)
		wait(500, 1000)
	else
	end
	setWalkerEnabled(true)
end

function CheckSofts()
	if (Self.ItemCount(6530) > 0) or (Self.Feet().id == 6530) then
		gotoLabel("RefillSofts")
	else
		gotoLabel("NoRefill")
	end
end

function SoftsRefilled()
	gotoLabel("NoRefill")
end

function Deposit()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems(
	{3366,RareDP}, -- magic plate armor -->
    {3414,RareDP}, -- mastermind shield -->
    {3057,RareDP}, -- amulet of loss -->
    {5741,RareDP}, -- skull helmet -->
    {7393,RareDP}, -- demon trophy -->
    {7382,RareDP}, -- demonrage sword -->
    {3554,RareDP}, -- steel boots -->
    {3364,RareDP}, -- golden legs -->
    {3420,RareDP}, -- demon shield -->
    {3079,RareDP}, -- boots of haste -->
    {3332,RareDP}, -- hammer of wrath -->
    {3281,RareDP}, -- giant sword -->
    {7419,RareDP}, -- dreaded cleaver -->
    {7451,RareDP}, -- shadow sceptre -->
    {3567,RareDP}, -- blue robe -->
    {7396,RareDP}, -- behemoth trophy -->
    {5887,StackDP}, -- piece of royal steel -->
    {3342,RareDP}, -- war axe -->
    {7427,RareDP}, -- chaos mace -->
    {7407,RareDP}, -- haunted blade -->
    {7426,RareDP}, -- amber staff -->
    {3320,RareDP}, -- fire axe -->
    {2958,RareDP}, -- war horn -->
    {3428,RareDP}, -- tower shield -->
    {3063,RareDP}, -- gold ring -->
    {11652,StackDP}, -- broken key ring -->
    {3324,RareDP}, -- skull staff -->
    {8043,RareDP}, -- focus cape -->
    {3371,RareDP}, -- knight legs -->
    {5801,BPDP}, -- jewelled backpack -->
    {3370,RareDP}, -- knight armor -->
    {7424,RareDP}, -- lunar staff -->
    {5879,StackDP}, -- spider silk -->
    {7413,RareDP}, -- titan axe -->
    {5668,LowVDP}, -- mysterious voodoo skull -->
    {6525,LowVDP}, -- skeleton decoration -->
    {3067,RareDP}, -- hailstorm rod -->
    {7387,RareDP}, -- diamond sceptre -->
    {3071,RareDP}, -- wand of inferno -->
    {5889,StackDP}, -- piece of draconian steel -->
    {829,RareDP}, -- glacier mask -->
    {3055,RareDP}, -- platinum amulet -->
    {3385,RareDP}, -- crown helmet -->
    {7437,RareDP}, -- sapphire hammer -->
    {9027,LowVDP}, -- crystal of focus -->
    {3065,RareDP}, -- terra rod -->
    {3016,RingDP}, -- ruby necklace -->
    {7290,LowVDP}, -- shard -->
    {5930,StackDP}, -- behemoth claw -->
    {5893,StackDP}, -- perfect behemoth fang -->
    {3279,RareDP}, -- war hammer -->
    {3284,RareDP}, -- ice rapier -->
    {3356,LowVDP}, -- devil helmet -->
    {6299,RareDP}, -- death ring -->
    {6499,StackDP}, -- demonic essence -->
    {5954,StackDP}, -- demon horn -->
    {3432,LowVDP}, -- ancient shield -->
    {6090,LowVDP}, -- music sheet -->
    {3010,StackDP}, -- emerald bangle -->
    {3060,RareDP}, -- orb -->
    {7449,LowVDP}, -- crystal sword -->
    {3081,RingDP}, -- stone skin amulet -->
    {5810,LowVDP}, -- pirate voodoo doll -->
    {5888,StackDP}, -- piece of hell steel -->
    {11455,StackDP}, -- cultish symbol -->
    {10316,StackDP}, -- unholy bone -->
    {10312,StackDP}, -- scythe leg -->
    {6089,LowVDP}, -- music sheet -->
    {10306,StackDP}, -- essence of a bad dream -->
    {10298,StackDP}, -- metal spike -->
    {3034,StackDP}, -- talon -->
    {7643,StackDP}, -- ultimate SD potion -->
    {3028,StackDP}, -- small diamond -->
    {3027,StackDP}, -- black pearl -->
    {9638,StackDP}, -- cultish mask -->
    {9661,StackDP}, -- frosty heart -->
    {6088,LowVDP}, -- music sheet -->
    {3048,RingDP}, -- might ring -->
    {3029,StackDP}, -- small sapphire -->
    {3032,StackDP}, -- small emerald -->
    {3049,RingDP}, -- stealth ring -->
    {3051,RingDP}, -- energy ring -->
    {3033,StackDP}, -- small amethyst -->
    {3026,StackDP}, -- white pearl -->
    {9639,StackDP}, -- cultish robe -->
    {239,StackDP}, -- great health potion -->
    {3053,RingDP}, -- time ring -->
    {3084,RingDP}, -- protection amulet -->
    {3098,RingDP}, -- ring of healing -->
    {3085,RingDP}, -- dragon necklace -->
    {3092,RingDP}, -- axe ring -->
    {236,StackDP}, -- strong SD potion -->
    {7368,StackDP}, -- assassin star -->
    {238,StackDP}, -- great mana potion -->
    {3052,RingDP}, -- life ring -->
    {5944,StackDP}, -- soul orb -->
    {3306,LowVDP} -- golden sickle -->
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
		(Self.ItemCount(HealthPot) < BuyHealth) then
		Self.WithdrawMoney((HealthPrice*(BuyHealth-Self.ItemCount(HealthPot))))
	end
	if
		(Self.ItemCount(Bolts) < BuyBolts) then
		Self.WithdrawMoney((BoltsPrice*(BuyBolts-Self.ItemCount(Bolts))))
	end
	if
		(Self.ItemCount(6530) > 0) or (Self.Feet().id == 6530) then
		Self.WithdrawMoney(12000)
	end
	Self.SayToNpc("withdraw 13000")
	sleep(math.random(800, 1700))
	Self.SayToNpc("yes")
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function Potions()
	setWalkerEnabled(false)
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
	sleep(math.random(800, 1700))
	setWalkerEnabled(true)
end

function BoltsShop()
	setWalkerEnabled(false)
	delayWalker(7000) 
	Creature.Follow("Robert")
	Self.SayToNpc({"hi", "trade"}, 65)
	sleep(math.random(1200, 1700))
	if (Self.ItemCount(Bolts) < BuyBolts) then
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
		BuyItems(Bolts, BuyBolts)
		wait(500)
	end
	sleep(math.random(800, 1700))
	Self.StopFollow()
	setWalkerEnabled(true)
end

function Softboots()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "soft boots", "yes"}, 65)
	wait(700,1000)
	setWalkerEnabled(true)
end

function ToVenore()
	setWalkerEnabled(false)
	Creature.Follow("Captain Breezelda")
	wait(700,1000)
	Self.SayToNpc({"hi", "venore", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function ToSvargrond()
	setWalkerEnabled(false)
	Creature.Follow("Captain Fearless")
	wait(700,1000)
	Self.SayToNpc({"hi", "svargrond", "yes"}, 70, 5)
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
