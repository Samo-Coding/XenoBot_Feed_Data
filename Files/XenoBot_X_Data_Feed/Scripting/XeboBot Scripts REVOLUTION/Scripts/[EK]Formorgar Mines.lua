
----------- DP SETUP -----------
-- [DP 1] - Stackables
-- [DP 2] - Rares
-- [DP 3] - Other Items
-- [DP 4] - Ringes
-- [DP 5] - Jewelled Backpacks

----------- BP SETUP -----------
-- [BP 1] - Main
-- [BP 2] - Supplies
-- [BP 3] - Stackable
-- [BP 4] - Rares
-- [BP 5] - Other Items
-- [BP 6] - Rings
-- [BP 7] - Gold

--Item IDs--
ManaID = 268
HealthID = 239

--Ammount to Buy--
MaxMana = 1300
MaxHealth = 50

--Ammount to Refill--
MinCap = 100
MinMana = 300
MinHealth = 30

--Price of Items--
ManaPrice = 50
HealthPrice = 190

Softboots = false --- Do you want to use softboots?
BootsID = 4033 --- What is the ID of your default boots? Draken Boots ID is 4033, Boots of Haste ID is 3079
DropGold = true --- Do you want to drop gold on the ground if below 100 capacity?
DropFlask = true --- Do you want to drop empty flasks on the ground if below 150 capacity?

--------- SUPPLY SETTINGS ---------
HideEquipment = true --- Do you want to minimize your equipment?
mainBP = "Demon Holding" --- Name of Main Backpack
manaBP = "Zaoan Chess Box" --- Name of backpack with Mana Potions
lootBP = "Backpack" --- Name of Backpack for Loot
loot1BP = "Blue Backpack" --- Name of Backpack for Loot
cpBP = "Fur Backpack" --- Name of Backpack for Creature Products
ringBP = "Beach Backpack" --- Name of Backpack for Rings
goldBP = "Golden Backpack" --- Name of Backpack for Gold

LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 1800 --- How much stamina do you want to log out at? (60 = 1 hour)
Skill = 'axe' --- What skill do you want to train? (sword, club, axe, distance, magic)
PZZone = true

StackDP = 0	-- Slot of BP that will be Stackable Items.
RareDP = 1	-- Slot of BP that will be Non-Stackable Items.
LowVDP = 2	-- Slot of BP that will be Low Value Items.
RingDP = 3	-- Slot of BP that will be Ring and Amulet Items.
BPDP = 4	-- Slot of BP that will be Jewelled Backpack Items.
 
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

function Start()
	if (HideEquipment) then
		Client.HideEquipment()
		wait(1000)
	end
	Self.CloseContainers()
	wait(200, 400)
	Self.OpenMainBackpack(true):OpenChildren({manaBP, true}, {lootBP, true}, {loot1BP, true}, {cpBP, true}, {ringBP, true}, {goldBP, true})
	wait(200, 400)
	if Container.New(mainBP).isOpen() and Container.New(ringBP).isOpen() and Container.New(goldBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(loot1BP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
	else
		gotoLabel("Start()")
	end
end

function NorthCheck()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaID) <= MinMana)) or ((Self.ItemCount(HealthID) <= MinHealth)) then
        gotoLabel("NorthExit")
    else
	end
end

function SouthCheck1()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaID) <= MinMana)) or ((Self.ItemCount(HealthID) <= MinHealth)) then
        gotoLabel("SouthExit1")
    else
	end
end

function SouthCheck2()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaID) <= MinMana)) or ((Self.ItemCount(HealthID) <= MinHealth)) then
        gotoLabel("SouthExit2")
    else
	end
end

function ResetHunt()
	gotoLabel("Hunt()")
end

function Hunt()
	PZZone = false
end

function Leave()
	PZZone = true
end

function Restart()
	gotoLabel("Start()")
end

function GoLeave()
	gotoLabel("Leave()")
end

function LeverSettings()
	loadSettings("FM Lever", "Targeting")
	Targeting.Start()
	setLooterEnabled(false)
	Self.Cast("Utani Gran Hur")
	print([[
	Operation Sword Breaker
	!!! DO NOT SAVE YOUR SETTINGS AT THIS POINT IN TIME !!!!]])	
end

function NormalSettings()
	loadSettings("[EK]Formorgar Mines", "Targeting")
	Targeting.Start()
	Looter.Start()
	print([[
	Targeting Enabled...
	Looter Enabled...
	It is safe to save your settings now.]])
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
	Self.Turn(WEST)
    sleep(math.random(600, 1100))
    Self.Say("exani hur up")
    wait(2500)
	setWalkerEnabled(true)
end

function Down()
	setWalkerEnabled(false)
	Self.Turn(EAST)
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
    {7643,StackDP}, -- ultimate health potion -->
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
    {238,StackDP}, -- great mana potion -->
    {3053,RingDP}, -- time ring -->
    {3084,RingDP}, -- protection amulet -->
    {3098,RingDP}, -- ring of healing -->
    {3085,RingDP}, -- dragon necklace -->
    {3092,RingDP}, -- axe ring -->
    {236,StackDP}, -- strong health potion -->
    {7368,StackDP}, -- assassin star -->
    {237,StackDP}, -- strong mana potion -->
    {3052,RingDP}, -- life ring -->
    {5944,StackDP}, -- soul orb -->
    {3306,LowVDP} -- golden sickle -->
	)
	wait(1500,1900)
	setWalkerEnabled(true)
end

function Bank()
	setWalkerEnabled(false)
	local withdrawManas = math.max(MaxMana - Self.ItemCount(ManaID), 0)*ManaPrice
	local withdrawHealths = math.max(MaxHealth - Self.ItemCount(HealthID), 0)*HealthPrice
	local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
	local TravelMoney = 2000
	local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawSoftboots + TravelMoney)
	local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
	Walker.Stop()
	Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
	if (totalmoneyneeded > 0) then
		Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
	end  
	wait(2000)
	setWalkerEnabled(true)
end

function Potions()
	setWalkerEnabled(false)
	delayWalker(7000) 
	Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes",
	"yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
	sleep(math.random(1200, 1700))
	if (Self.ItemCount(ManaID) < MaxMana) then
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
	end
	MoveYourShit(ManaID, manaBP)
	wait(1000)
	if (Self.ItemCount(ManaID) < MaxMana) then
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
		BuyItems(ManaID, MaxMana)
		wait(500)
		BuyItems(ManaID, MaxMana)
		wait(1500)
	end
	MoveYourShit(ManaID, manaBP)
	wait(1000)
	if (Self.ItemCount(HealthID) < MaxHealth) then
		BuyItems(HealthID, MaxHealth)
		wait(500)
	end
	wait(200, 500)	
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
	wait(3000,4000)
	Self.SayToNpc({"hi", "venore", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function ToSvargrond()
	setWalkerEnabled(false)
	Creature.Follow("Captain Fearless")
	wait(3000,4000)
	Self.SayToNpc({"hi", "svargrond", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function checkstamina()
	if (LogoutStamina) and (Self.Stamina() <= MinStamina) then
		gotoLabel("nostamina")
	else
		gotoLabel("havestamina")
	end
end

function checkskill()
	if Skill == 'sword' then
		Self.UseItemFromGround(32247, 31064, 6)
	elseif Skill == 'axe' then
		Self.UseItemFromGround(32249, 31064, 6)
	elseif Skill == 'club' then
		Self.UseItemFromGround(32251, 31064, 6)
	elseif Skill == 'distance' then
		Self.UseItemFromGround(32246, 31066, 6)
	elseif Skill == 'magic' then
		Self.UseItemFromGround(32252, 31066, 6)
	end
end

function ReopenBps()
	setWalkerEnabled(false)
	Container.Close(goldBP)
	wait(1000)		
	Container.GetFirst():OpenChildren(goldBP)
	wait(1000)
	Container.GetByName(goldBP):Minimize()
	setWalkerEnabled(true)
end

------------MODULES-----------------

if DropGold then
	Module.New("drop-gold", function(module)
		if (Self.ItemCount(3031) > 0) and (Self.Cap() <= 100) then
	        Self.DropItem(Self.Position().x, Self.Position().y, Self.Position().z, 3031)
	    end
	    module:Delay(1000)
	end)
end

local flasks = {283, 284, 285}
if DropFlask then
	Module.New('vial dropper', function(module)
		local vialIndex = -1
		for i = 0, #Container.GetAll() do
			local c = Container.New(i)
			for s = 0, c:ItemCount() do
				local item = c:GetItemData(s)
				if table.contains(flasks, item.id) then
					vialIndex = c:Index()
					break
				end
			end
			if vialIndex > 0 then
				break
			end
		end
		local vialBp = Container.New(vialIndex)
		if Self.Cap() < 200 or vialBp:EmptySlots() < 3 then
			for s = 0, vialBp:ItemCount() do
				local item = vialBp:GetItemData(s)
				if table.contains(flasks, item.id) then
					vialBp:MoveItemToGround(s, Self.Position().x, Self.Position().y, Self.Position().z, 100)
					return
				end
			end
		end
		module:Delay(60000)
	end)
end

Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end

Module.New('equip softs', function(module)
    if (Self.ManaPercent() <= 85) and (Self.Feet().id ~= 3549) and (Self.ItemCount(6529) > 0) and (not PZZone) then
        Self.Equip(6529, "feet")
        module:Delay(1000)
    elseif (Self.ManaPercent() >= 95) or (Self.Feet().id == 6530) and (Self.Feet().id ~= BootsID) or PZZone then
        Self.Equip(BootsID, "feet")
        module:Delay(1000)
    end
end)

Module.New('equip rings', function(module)
    local Backpack = Container.GetByName(ringBP)
    if (Self.Ring().id ~= 3100) and (Self.Ring().id ~= 3089) then
        for Spot = 0, Backpack:ItemCount() do
            local Ring = Backpack:GetItemData(Spot)
            if (Ring.id == 3098) then
                Backpack:MoveItemToEquipment(Spot, "ring")
			elseif (Ring.id == 3052) then
                Backpack:MoveItemToEquipment(Spot, "ring")
            end
        end
	end
	module:Delay(1000)
end)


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

function MoveYourShit(itemid, toBPname)
    local frombp = Container.GetFirst()
    local tobp = Container.GetByName(toBPname)
    while (frombp:CountItemsOfID(itemid) > 0) do
        for spot = 0, frombp:ItemCount() do
            local item = frombp:GetItemData(spot)
            if (item.id == itemid) then 
                frombp:MoveItemToContainer(spot, tobp:Index(), 0)
                wait(500)
                break
            end
        end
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
