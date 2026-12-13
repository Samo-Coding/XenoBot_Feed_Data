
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
MaxAmmo = 1500

--Amount to Refill--
MinCap = 50
MinMana = 100
MinHealth = 30
MinAmmo = 200

--Price of Items--
ManaPrice = 80
HealthPrice = 190
AmmoPrice = 20

--Backpacks--
mainBP = "Beach Backpack" --- Name of Main Backpack
manaBP = "Blue Backpack" --- Name of backpack with Mana Potions
ammoBP = "Jewelled Backpack" --- Name of Backpack for Ammunition
cpBP = "Backpack" --- Name of Backpack for Creature Products
lootBP = "Red Backpack" --- Name of Backpack for Loot
goldBP = "Golden Backpack" --- Name of Backpack for Gold

--Settings--
HideEquipment = true
Softboots = true

LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 1400 --- How much stamina do you want to log out at? (60 = 1 hour)
------------- ONLY PICK ONE -------------
Sword = false --- Do you want to train sword fighting?
Axe = false --- Do you want to train axe fighting?
Club = false --- Do you want to train club fighting?
Distance = true --- Do you want to train distance fighting?
Magic = false --- Do you want to train Magic level?
 
----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Roshamuul West Made by Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  
 
--===========##[FUNCTIONS]##===========--
function start()
	if (HideEquipment) then
		Client.HideEquipment()
		wait(1000)
	end
	Self.CloseContainers()
	wait(200, 400)
	Self.OpenMainBackpack(true):OpenChildren({manaBP, true}, {ammoBP, true}, {cpBP, true}, {lootBP, true}, {goldBP, true})
	wait(200, 400)
	if Container.New(mainBP).isOpen()and Container.New(goldBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(ammoBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
		print("Backpacks opened successfully")
	else
		gotoLabel("start()")
	end
end

function check()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
        gotoLabel("leave")
	end
end

function checkleave()
    if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
		gotoLabel("checksupp()")
	end
end

function checksupp()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
		gotoLabel("yesleave")
	end
end

function precheck()
    if ((Self.ItemCount(ManaPot) < MaxMana)) or ((Self.ItemCount(HealthPot) < MaxHealth)) or ((Self.ItemCount(AmmoID) < MaxAmmo)) then
        gotoLabel("resupp")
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
	if (Sword) then
		Self.UseItemFromGround(32196, 32292, 7)
	elseif (Axe) then
		Self.UseItemFromGround(32198, 32292, 7)
	elseif (Club) then
		Self.UseItemFromGround(32200, 32292, 7)
	elseif (Distance) then
		Self.UseItemFromGround(32202, 32292, 7)
	elseif (Magic) then
		Self.UseItemFromGround(32204, 32292, 7)
	end
end

function openbp()
	Walker.Stop()
	Container.Close(goldBP)
	wait(1000)		
	Container.GetFirst():OpenChildren(goldBP)
	wait(1000)
	Container.GetByName(goldBP):Minimize()
	Walker.Start()	
end

function golure()
	Targeting.Stop()
	Looter.Stop()
end

function allsafe()
	Targeting.Start()
	Looter.Start()
end

function hunt()
	Targeting.Start()
	Looter.Start()
end

function lure()
	local count = getTargetCount(targetList)
	if(count)then
		if (count >= 1) then
			Targeting.Stop()
			Self.StopAttack()
			Looter.Stop()
			gotoLabel("safespot")
		end
	end
end

function luremore()
	if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
		gotoLabel("golure()")
	else
		gotoLabel("leave")
	end
end

function deposit()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({7407, 2},
		{813, 0},
		{7387, 0},
		{7418, 0},
		{7451, 1},
		{20201, 4},
		{16120, 4},
		{16123, 4},
		{238, 4},
		{16126, 4},
		{20199, 4},
		{5895, 4},
		{239, 4},
		{20198, 4},
		{9058, 4},
		{7368, 4},
		{20200, 4},
		{5925, 4},
		{5880, 4},
		{3049, 3},
		{7404, 0},
		{10389, 3},
		{20062, 3},
		{7454, 1},
		{7413, 2},
		{812, 0},
		{3079, 1})
	wait(1500,1900)
	setWalkerEnabled(true)
end

function bank()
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

function potions()
	Walker.Stop()
	if (Self.ItemCount(ManaPot) < MaxMana) or (Self.ItemCount(HealthPot) < MaxHealth) then
		Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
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

function ammo()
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

function checksb()
	if (Softboots == true) and (Self.ItemCount(6530) > 0) then
		gotoLabel("tovenore()")
	else
		gotoLabel("nosb")
	end	
end

function toedron1()
	setWalkerEnabled(false)
	Creature.Follow("Captain Fearless")
	wait(700,1000)
	Self.SayToNpc({"hi", "edron", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function tothais2()
	setWalkerEnabled(false)
	Creature.Follow("Captain Seahorse")
	wait(700,1000)
	Self.SayToNpc({"hi", "thais", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function tothais3()
	setWalkerEnabled(false)
	Creature.Follow("Captain Chelop")
	wait(700,1000)
	Self.SayToNpc({"hi", "thais", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function toedron2()
	setWalkerEnabled(false)
	Creature.Follow("Captain Bluebear")
	wait(700,1000)
	Self.SayToNpc({"hi", "edron", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function toroshamuul()
	setWalkerEnabled(false)
	Creature.Follow("Captain Bluebear")
	wait(700,1000)
	Self.SayToNpc({"hi", "roshamuul", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function tovenore()
	setWalkerEnabled(false)
	Creature.Follow("Captain Seahorse")
	wait(700,1000)
	Self.SayToNpc({"hi", "venore", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

------------------------------------
----------Other Functions-----------
----------DO NOT MESS HERE----------
------------------------------------
function getTargetCount(targetList)
	local n = 0
	targetList = targetList or {"Frazzlemaw", "Silencer"}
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