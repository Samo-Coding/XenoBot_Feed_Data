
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
MaxMana = 900
MaxHealth = 50
MaxAmmo = 1700

--Amount to Refill--
MinCap = 50
MinMana = 70
MinHealth = 20
MinAmmo = 200

--Price of Items--
ManaPrice = 80
HealthPrice = 190
AmmoPrice = 20

--Backpacks--
mainBP = "Beach Backpack"	-- Name of Main Backpack
manaBP = "Blue Backpack"	-- Name of backpack with Mana Potions
ammoBP = "Jewelled Backpack"		-- Name of Backpack for Ammunition
cpBP = "Backpack"	-- Name of Backpack for Creature Products
lootBP = "Red Backpack"	-- Name of Backpack for Loot

--Settings--
HideEquipment = true
Softboots = true
LogoutStamina = true
NorthSpawn = true
SouthSpawn = true
 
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
	Self.OpenMainBackpack(true):OpenChildren({manaBP, true}, {ammoBP, true}, {cpBP, true}, {lootBP, true})
	wait(200, 400)
	if Container.New(mainBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(ammoBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
		print("Backpacks opened successfully")
	else
		gotoLabel("Start")
	end
end

function NorthSpawn()
    if (NorthSpawn) and ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
        gotoLabel("GoNorth")
    elseif ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
		gotoLabel("Leave")
	else
		gotoLabel("SkipNorth")
	end
end

function SouthSpawn()
    if (SouthSpawn) and ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
        gotoLabel("GoSouth")
    elseif ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
		gotoLabel("Leave")
	else
		gotoLabel("SkipSouth")
	end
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

function Reset()
	if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
		gotoLabel("Hunt")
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

function Deposit()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({3366, 0}, -- magic plate armor -->
    {3414, 0}, -- mastermind shield -->
    {3386, 0}, -- dragon scale mail -->
    {7393, 3}, -- demon trophy -->
    {7382, 0}, -- demonrage sword -->
    {3364, 0}, -- golden legs -->
    {3392, 1}, -- royal helmet -->
    {3420, 0}, -- demon shield -->
    {3281, 2}, -- giant sword -->
    {7402, 0}, -- dragon slayer -->
    {7399, 3}, -- dragon lord trophy -->
    {3320, 1}, -- fire axe -->
    {3428, 2}, -- tower shield -->
    {3063, 0}, -- gold ring -->
    {3038, 3}, -- green gem -->
    {3280, 1}, -- fire sword -->
    {3284, 1}, -- ice rapier -->
    {3039, 3}, -- red gem -->
    {3356, 0}, -- devil helmet -->
    {5954, 4}, -- demon horn -->
    {3060, 1}, -- orb -->
    {3373, 2}, -- strange helmet -->
    {5882, 4}, -- red dragon scale -->
    {3034, 4}, -- talon -->
    {7643, 4}, -- ultimate health potion -->
    {3028, 4}, -- small diamond -->
    {3048, 3}, -- might ring -->
    {3032, 4}, -- small emerald -->
    {3029, 4}, -- small sapphire -->
    {3049, 3}, -- stealth ring -->
    {5948, 4}, -- red dragon leather -->
    {238, 4}, -- great mana potion -->
    {7368, 4}, -- assassin star -->
    {3306, 3}, -- golden sickle -->
    {2848, 3}, -- purple tome -->
    {3731, 4}) -- fire mushroom -->
	wait(1500,1900)
	setWalkerEnabled(true)
	if staminaLogout and (Self.Stamina() < 960) then
		print("Stamina is low, will logout in 15 minutes.")
		Walker.Stop()
	end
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

------------------------------------
----------Other Functions-----------
----------DO NOT MESS HERE----------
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

Module.New("think", function(module)
	local count = getTargetCount(targetList)
	if(count)then
		if (count >= 3) then
			if(Self.Position().y < 32599 and Self.Position().z == 14) then
				Targeting.Stop()
				Looter.Stop()
				gotoLabel("LeaveNorth")
			elseif(Self.Position().y > 32599 and Self.Position().z == 14) then
				Targeting.Stop()
				Looter.Stop()
				gotoLabel("LeaveSouth")
			end
		else
			wait(500)
		end
	end
	module:Delay(2000)
end)

function BuyItems(item, count) -- item = item id, count = how many you want to buy up to
	wait(900, 1200)
	if (Self.ItemCount(item) < count) then
	Self.ShopBuyItem(item, (count-Self.ItemCount(item)))
	wait(200, 500)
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