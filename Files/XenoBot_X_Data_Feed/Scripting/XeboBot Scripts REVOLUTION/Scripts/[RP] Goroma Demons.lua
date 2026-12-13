
--------- DP SETUP ----------
-- [DP 1] -- Rashid
-- [DP 2] -- Blue Djinn
-- [DP 3] -- Green Djinn
-- [DP 4] -- Other Stuff
-- [DP 5] -- Products

--------- BP SETUP ----------
-- [BP 1] -- Main
-- [BP 2] -- Mana
-- [BP 3] -- Ammo
-- [BP 4] -- Rares
-- [BP 5] -- Products

--Item IDs--
ManaPot = 237
HealthPot = 7642
AmmoID = 15793

--Amount to Buy--
MaxMana = 1200
MaxHealth = 50
MaxAmmo = 1900

--Amount to Refill--
MinCap = 50
MinMana = 200
MinHealth = 20
MinAmmo = 200

--Price of Items--
ManaPrice = 80
HealthPrice = 190
AmmoPrice = 20

--Backpacks--
mainBP = "Demon Backpack" --- Name of Main Backpack
manaBP = "Blue Backpack" --- Name of backpack with Mana Potions
ammoBP = "Jewelled Backpack" --- Name of Backpack for Ammunition
cpBP = "Red Backpack" --- Name of Backpack for Creature Products
lootBP = "Backpack" --- Name of Backpack for Loot
goldBP = "Brocade Backpack" --- Name of Backpack for gold

--Settings--
HideEquipment = true
Softboots = true
NorthSpawn = true
SouthSpawn = false

LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 1400 --- How much stamina do you want to log out at? (60 = 1 hour)
------------- ONLY PICK ONE -------------
Skill = 'distance' --- What skill do you want to train? (sword, club, axe, distance, magic)

BootsID = 3079 --- What is the ID of your default boots?
DropGold = true --- Do you want to drop gold on the ground if below 100 capacity?
DropFlask = true --- Do you want to drop empty flasks on the ground if below 150 capacity?
PZZone = true
 
----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Goroma Demons Made by Roy!")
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
	Self.OpenMainBackpack(true):OpenChildren({manaBP, true}, {ammoBP, true}, {cpBP, true}, {lootBP, true}, {goldBP, true})
	wait(200, 400)
	if Container.New(mainBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(goldBP).isOpen() and Container.New(ammoBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
		print("Backpacks opened successfully")
	else
		gotoLabel("Start")
	end
end

function NorthSpawn()
	if (NorthSpawn == false) then
		gotoLabel("Reset()")
    elseif (NorthSpawn) and ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
        gotoLabel("GoNorth")
    elseif ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
		gotoLabel("Leave()")
	else
		gotoLabel("SkipNorth")
	end
end

function SouthSpawn()
	gotoLabel("Reset()")
    --if (SouthSpawn == false) then
	--	gotoLabel("Reset()")
	--elseif (SouthSpawn) and ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
    --    gotoLabel("GoSouth")
    --elseif ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
	--	gotoLabel("Leave()")
	--else
	--	gotoLabel("SkipSouth")
	--end
end

function CheckN()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
        gotoLabel("LeaveN")
	end
end

function CheckS()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
        gotoLabel("LeaveS")
	end
end

function PreCheck()
    if ((Self.ItemCount(ManaPot) < MaxMana)) or ((Self.ItemCount(HealthPot) < MaxHealth)) or ((Self.ItemCount(AmmoID) < MaxAmmo)) then
        gotoLabel("Loop")
	end
end

function checkstamina()
	if (LogoutStamina) and (Self.Stamina() <= MinStamina) then
		gotoLabel("nostamina")
	else
		gotoLabel("havestamina")
	end
end

function adstone()
	if (Self.ItemCount(16277) > 0) then
		gotoLabel("usestone()")
	else
		Creature.Follow("Tyrias")
		wait(1000)
		Self.SayToNpc({"hi", "adventurer stone", "yes"}, 65)
	end
end
	
function usestone()
	if (Self.ItemCount(16277) > 0) then
		Self.UseItem(16277)
	else
		gotoLabel("adstone()")
	end
end

function checkskill()
	if Skill == 'sword' then
		Self.UseItemFromGround(32196, 32292, 7)
	elseif Skill == 'axe' then
		Self.UseItemFromGround(32198, 32292, 7)
	elseif Skill == 'club' then
		Self.UseItemFromGround(32200, 32292, 7)
	elseif Skill == 'distance' then
		Self.UseItemFromGround(32202, 32292, 7)
	elseif Skill == 'magic' then
		Self.UseItemFromGround(32204, 32292, 7)
	end
end

function Reset()
	if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
		gotoLabel("Hunt()")
	end
end

function SkipNorth()
	Targeting.Start()
	Looter.Start()
end

function SkipSouth()
	Targeting.Start()
	Looter.Start()
end

function RunOut()
	loadSettings("[RP] Goroma Demons Route", "Targeting")
	Targeting.Start()
	Looter.Stop()
end

function LoadHunt()
	loadSettings("[RP] Goroma Demons", "Targeting")
	Targeting.Start()
	Looter.Start()
end

function Deposit1()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({3366, 0}, -- magic plate armor -->
    {3414, 0}, -- mastermind shield -->
    {3386, 0}, -- dragon scale mail -->
    {7382, 0}, -- demonrage sword -->
    {3364, 0}, -- golden legs -->
	{3420, 0}, -- demon shield -->
	{7402, 0}, -- dragon slayer -->
	{3063, 0}, -- gold ring -->
	{3055, 0}, -- platinum amulet -->
    {3356, 0}) -- devil helmet -->
	wait(1500,1900)
	setWalkerEnabled(true)
end

function Deposit2()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({3392, 1}, -- royal helmet -->
	{3320, 1}, -- fire axe -->
	{3060, 1}, -- orb -->
	{3280, 1}, -- fire sword -->
    {3284, 1}) -- ice rapier -->
	wait(1500,1900)
	setWalkerEnabled(true)
end

function Deposit3()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({3281, 2}, -- giant sword -->
	{3373, 2}, -- strange helmet -->
	{3428, 2}) -- tower shield -->
	wait(1500,1900)
	setWalkerEnabled(true)
end

function Deposit4()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({7393, 3}, -- demon trophy -->
    {7399, 3}, -- dragon lord trophy -->
	{3306, 3}, -- golden sickle -->
    {2848, 3}, -- purple tome -->
	{3049, 3}, -- stealth ring -->
	{3048, 3}, -- might ring -->
	{3098, 3}, -- ring of healing -->
    {3038, 3}, -- green gem -->
    {3039, 3}) -- red gem -->
	wait(1500,1900)
	setWalkerEnabled(true)
end

function Deposit5()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({5954, 4}, -- demon horn -->
    {5882, 4}, -- red dragon scale -->
    {3034, 4}, -- talon -->
    {7643, 4}, -- ultimate health potion -->
    {3028, 4}, -- small diamond -->
    {3032, 4}, -- small emerald -->
    {3029, 4}, -- small sapphire -->
    {5948, 4}, -- red dragon leather -->
    {238, 4}, -- great mana potion -->
    {7368, 4}, -- assassin star -->
    {3731, 4}, -- fire mushroom -->
	{6499, 4}, -- demonic essence -->
    {3030, 4}, -- small ruby -->
    {9057, 4}, -- small topaz -->
	{3061, 4}, -- life crystal -->
	{5906, 4}, -- demon dust -->
    {3033, 4}) -- small amethyst -->
	Self.DepositItems({7642, 5}) -- great spirit potion -->
	wait(1500,1900)
	setWalkerEnabled(true)
end

function Withdraw()
	if Self.ItemCount(7642) < MaxHealth then
		Self.ReachDepot()
		Self.WithdrawItems(5, {7642, 0, (MaxHealth - Self.ItemCount(7642, 0))})
	end
end

function DRings()
	if Self.ItemCount(3097) < 3 then
		Self.ReachDepot()
		Self.WithdrawItems(6, {3097, 0, (3 - Self.ItemCount(3097, 0))})
	end
	MoveYourShit(3097, lootBP)
	wait(1000)
end

function Bank()
	Walker.Stop()
	local withdrawManas = math.max(MaxMana - Self.ItemCount(ManaPot), 0)*ManaPrice
	local withdrawHealths = math.max(MaxHealth - Self.ItemCount(HealthPot), 0)*HealthPrice
	local withdrawAmmo = math.max(MaxAmmo - Self.ItemCount(AmmoID), 0)*AmmoPrice
	local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
	local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawAmmo + withdrawSoftboots)
	local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
	Walker.Stop()
	Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
	if (totalmoneyneeded > 0) then
		Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
	end
	Self.SayToNpc({"withdraw", "3000", "yes"}, 65)
	wait(2000)
	Walker.Start()
end

function Potions()
	Walker.Stop()
	if (Self.ItemCount(ManaPot) < MaxMana) or (Self.ItemCount(HealthPot) < MaxHealth) then
		Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
		wait(2000)
		if (Self.ItemCount(ManaPot) < MaxMana) then
			BuyItems(ManaPot, MaxMana)
			wait(500)
			BuyItems(ManaPot, MaxMana)
			wait(500)
			BuyItems(ManaPot, MaxMana)
			wait(500)
			BuyItems(ManaPot, MaxMana)
			wait(500)
			BuyItems(ManaPot, MaxMana)
			wait(500)
			BuyItems(ManaPot, MaxMana)
			wait(500)
		end
		if (Self.ItemCount(HealthPot) < MaxHealth) then
			BuyItems(HealthPot, MaxHealth)
			wait(500)
		end
		wait(200, 500)
	end
	Walker.Start()
end

function DistanceShop()
	Walker.Stop()
	Self.SayToNpc({"hi", "trade"}, 65)
	wait(1000)
	if (Self.ItemCount(AmmoID) < (MaxAmmo)) then
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
	end
	Walker.Start()
end

function CheckSofts()
	if (Softboots == true) and (Self.ItemCount(6530) > 0) then
		gotoLabel("RefillSB")
	else
		gotoLabel("NoSofts")
	end	
end

function Hunt()
	PZZone = false
end

function Leave()
	PZZone = true
end

function golure()
	if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
		local count = getTargetCount(targetList)
		if(count)then
			if (count >= 1) then
				gotoLabel("safespot")
			elseif (count <= 0) then
			end
		end
	else
		gotoLabel("LeaveSouth")
	end
end

function allsafe()
	Targeting.Start()
	Looter.Start()
end

function OpenBps()
	setWalkerEnabled(false)
	Container.Close(goldBP)
	wait(1000)		
	Container.GetFirst():OpenChildren(goldBP)
	wait(1000)
	Container.GetByName(goldBP):Minimize()
	setWalkerEnabled(true)
end

------------------------------------
----------Other Functions-----------
----------DO NOT MESS HERE----------
------------------------------------

Module.New('think', function(module)
	local count = getTargetCount(targetList)
	if(count)then
		if (count == 2) and (count <= 3) then
			if(Self.Position().x > 32056 and Self.Position().y > 32599 and Self.Position().z == 14) or (Self.Position().y > 32607 and Self.Position().z == 14) then
				Targeting.Stop()
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("safespot")
			end
		elseif (count >= 3) or (Self.ManaPercent() <= 30) then
			if(Self.Position().y < 32599 and Self.Position().z == 14) then
				Targeting.Stop()
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("LeaveNorth")
			elseif(Self.Position().y > 32599 and Self.Position().z == 14) then
				Targeting.Stop()
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("LeaveSouth")
			end
		else
			wait(500)
		end
	end
end)

Module.New('DemonDust', function(module)
    if (Self.ItemCount(5942) >= 1 and Self.TargetID() == 0) then 
        for x = -7, 7, 1 do 
                for y = -5, 5, 1 do 
                local item = Map.GetTopUseItem(Self.Position().x + x, Self.Position().y + y,  

Self.Position().z) 
                if (item.id == 4097) then 
                    delayWalker(1000) 
                    Self.UseItemWithGround(5942, Self.Position().x + x, Self.Position().y + y,  

Self.Position().z) 
                    wait(300,1000) 
                end 
            end 
        end 
    end
    wait(400) 
end)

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
    local Backpack = Container.GetByName(lootBP)
	if (Self.Ring().id ~= 3099) and PZZone then
		for Spot = 0, Backpack:ItemCount() do
            local Ring = Backpack:GetItemData(Spot)
            if (Ring.id == 3097) then
                Backpack:MoveItemToEquipment(Spot, "ring")
            end
        end
    elseif (Self.Ring().id == 3099) or (Self.Ring().id ~= 3100) and (Self.Ring().id ~= 3089) and (not PZZone) then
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

function getTargetCount(targetList)
	local n = 0
	targetList = targetList or {"Demon", "Dragon Lord"}
	for i = CREATURES_LOW, CREATURES_HIGH do
		local cid = Creature.GetFromIndex(i)
		if(cid:isValid() and cid:ID() ~= Self.ID())then
			if(cid:isOnScreen() and cid:isVisible() and cid:isAlive() and not cid:isPlayer())then
				if(table.find(targetList, cid:Name(), false) or (#targetList<1))then
					n = n + 1
				end
			end
		end
	end
	return n
end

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