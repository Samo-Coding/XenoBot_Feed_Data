--------------------------------
-------- Banuta Suface ---------
------------ By Roy ------------
------------Enjoy!!!------------
--------------------------------

----------- DP SETUP -----------
-- [DP 1] - Stackables
-- [DP 2] - Blue Djinn
-- [DP 3] - Green Djinn
-- [DP 4] - Rashid

----------- BP SETUP -----------
-- [BP 1] - Main
-- [BP 2] - Manas
-- [BP 3] - Ammunition
-- [BP 4] - Rares
-- [BP 5] - Product
-- [BP 6] - Gold

-------- REFILL SETTINGS --------
MinMana = 280 --- How many mana potions until you leave the hunt?
MaxMana = 850 --- How many mana potions do you begin the hunt with?
ManaID = 237 --- What is the item ID of the mana potions you are using?
ManaPrice = 80 --- How much does each mana potion cost?
MinHealth = 25 --- How many health potions until you leave the hunt?
MaxHealth = 50 --- How many health potions do you begin the hunt with?
HealthID = 7642 --- What is the item ID of the health potion you are using?
HealthPrice = 190 --- How much does each healt potion cost?
MinAmmo = 400 --- How much ammo until you leave hunt?
MaxAmmo = 1300 --- How much ammo do you begin the hunt with?
AmmoID = 15793 --- What ammo are you using? (15793 crystalline arrows, 16141 prismatic bolts)
AmmoPrice = 20 --- What is the price of your ammo?
------- BACKPACK SETTINGS -------
mainBP = "Demon Backpack" --- Name of Main Backpack
manaBP = "Blue Backpack" --- Name of backpack with Mana Potions
ammoBP = "Red Backpack" --- Name of Backpack for Ammunition
lootBP = "Backpack" --- Name of Backpack for Loot
cpBP = "Purple Backpack" --- Name of Backpack for Creature Products
goldBP = "Brocade Backpack" --- Name of Backpack for Gold
--------- HUNT SETTINGS ---------
HuntHydraRoom = false
MinCap = 90 --- How much capacity when you leave the spawn?
-------- EXTRA SETTINGS ---------
HideEquipment = true --- Do you want to minimize your equipment?
DropGold = true --- Do you want to drop gold on the ground if below 100 capacity?
DropFlask = true --- Do you want to drop empty flasks on the ground if below 150 capacity?
Softboots = true --- Do you want to use softboots?
BootsID = 3079 --- What is the ID of your default boots?
LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 1800 --- How much stamina do you want to log out at? (60 = 1 hour)
Skill = 'distance' --- What skill do you want to train? (sword, club, axe, distance, magic)
PZZone = true

Targeting.Start()
Looter.Start()

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

function onWalkerSelectLabel(labelName)
	if (labelName == "Start") then
		if (HideEquipment) then
			Client.HideEquipment()
			wait(1000)
		end
		Self.CloseContainers()
		wait(200, 400)
		Self.OpenMainBackpack(true):OpenChildren({manaBP, true}, {ammoBP, true}, {lootBP, true}, {cpBP, true}, {goldBP, true})
		wait(200, 400)
		if Container.New(mainBP).isOpen() and Container.New(goldBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(ammoBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
			print([["Nothing to see here... Move along."]])
		else
			print([["We must have missed something, lets try this again."]])
			gotoLabel("start")
		end
		
	elseif (labelName == "Checker") then
		Walker.ConditionalGoto((Self.ItemCount(ManaID) <= MinMana) or (Self.ItemCount(AmmoID) <= MinAmmo) or (Self.Cap() < MinCap) or (Self.ItemCount(HealthID) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 1800)), "Leave", "KeepHunting")

	elseif (labelName == "CheckSupply") then
		if (Self.ItemCount(ManaID) <= MinMana) or (Self.ItemCount(AmmoID) <= MinAmmo) or (Self.Cap() < MinCap) or (Self.ItemCount(HealthID) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 1800)) then 
			Walker.Goto("Leave")
		end	

	elseif (labelName == "CheckStuff") then
		local ESTMana = (MaxMana - 20)
		local ESTAmmo = (MaxAmmo - 50)
		Walker.ConditionalGoto((Self.ItemCount(ManaID) < ESTMana) or (Self.ItemCount(AmmoID) < MinAmmo) or (Self.ItemCount(HealthID) < MaxHealth), "Resupply", "ToHunt")
		
	elseif (labelName == "Deposit") then
		Walker.Stop()
		if (HideEquipment) then
			Client.HideEquipment()
			wait(1000)
		end
		Self.ReachDepot()
		Self.DepositItems({5925, 0}, {9632, 0}, {10408, 0}, {5880, 0}, {10310, 0}, {10309, 0}, {7643, 0}, {3032, 0}, {9694, 0}, {3029, 0}, {10282, 0}, {10313, 0}, {5879, 0}, {5893, 0}, {11680, 0}, {11681, 0}, {11447, 0}, {3033, 0}, {7368, 0}, {238, 0}, {3732, 0}, {3061, 0})
		Self.DepositItems({3392, 1}, {3081, 1}, {3381, 1}, {4839, 1}, {10244, 1}, {3407, 1}, {10390, 1}, {10406, 1}, {8074, 1}, {8896, 1}, {3038, 1}, {11679, 1}, {5884, 1}, {3073, 1})
		Self.DepositItems({3428, 2}, {3098, 2}, {3371, 2}, {3052, 2}, {3369, 2}, {7419, 2}, {3370, 2}, {7413, 2}, {3281, 2}, {3069, 2}, {3053, 2})
		Self.DepositItems({3436, 3}, {814, 3}, {811, 3}, {9302, 3}, {7452, 3}, {3315, 3}, {812, 3}, {7386, 3}, {8052, 3}, {828, 3}, {7456, 3}, {3554, 3}, {7396, 3}, {3342, 3}, {3055, 3}, {5930, 3}, {6299, 3})
	
	elseif (labelName == "Bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(ManaID), 0)*ManaPrice
		local withdrawAmmo = math.max(MaxAmmo - Self.ItemCount(AmmoID), 0)*AmmoPrice
		local withdrawHealth = math.max(MaxHealth - Self.ItemCount(HealthID), 0)*HealthPrice
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local TravelMoney = 1000
		local totalmoneyneeded = (withdrawManas + withdrawAmmo + withdrawHealth + withdrawSoftboots + TravelMoney)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
		end  
		wait(2000)
		Walker.Start()		

	elseif (labelName == "JungleRunner") then
		loadSettings("[RP] Banuta Jungle", "Targeting")
		Targeting.Start()
		setLooterEnabled(false)
		Self.Cast("Utani Hur")
		print([[
		Time to run through the jungle. Saving settings would be unwise.]])	

	elseif (labelName == "SpawnHunter") then
		loadSettings("[RP] Banuta Surface", "Targeting")
		Targeting.Start()
		Looter.Start()
		print([[
		Targeting Enabled...
		Looter Enabled...
		It's killing time!  It's safe to save settings if you must.]])
	
	elseif (labelName == "Potions") then
		Walker.Stop()
		if (Self.ItemCount(ManaID) < MaxMana) or (Self.ItemCount(HealthID) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(ManaID) < MaxMana) then
				BuyItems(ManaID, MaxMana)
				wait(250)
				BuyItems(ManaID, MaxMana)
				wait(250)
				BuyItems(ManaID, MaxMana)
				wait(250)
				BuyItems(ManaID, MaxMana)
				wait(250)
				BuyItems(ManaID, MaxMana)
				wait(250)
				BuyItems(ManaID, MaxMana)
				wait(250)
				BuyItems(ManaID, MaxMana)
				wait(250)
				BuyItems(ManaID, MaxMana)
				wait(250)
				BuyItems(ManaID, MaxMana)
				wait(250)
			end
			if (Self.ItemCount(HealthID) < MaxHealth) then
				BuyItems(HealthID, MaxHealth)
				wait(250)
			end
		end
		Walker.Start()
		
	elseif (labelName == "BuyAmmo") then
		Walker.Stop()
		if (Self.ItemCount(AmmoID) < MaxAmmo) then
			Self.SayToNpc({"hi", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(AmmoID) < MaxAmmo) then
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
				BuyItems(AmmoID, MaxAmmo)
				wait(250)
			end
		end
		Walker.Start()
	
	elseif (labelName == "HydraRoom")then
		if (HuntHydraRoom == true) then
			print([["So you want to hunt the Hydra Room."]])
		else
			gotoLabel("NoHydraRoom")
			print([["Nothing to see here... Move along."]])
		end
		Walker.Start()
	
	elseif (labelName == "CheckSB")then
		Walker.Stop()
		if (Softboots == true) and (Self.ItemCount(6530) > 0) then
			gotoLabel("RefillSB")
			print([["These soft boots are worn, time to repair them."]])
		else
			gotoLabel("NoSB")
			print([["Nothing to see here... Move along."]])
		end
		Walker.Start()

	elseif (labelName == "KeepHunting") then
		PZZone = false
	
	elseif (labelName == "Leave") then
		PZZone = true
	
	elseif (labelName == "AllSafe") then
		loadSettings("[RP] Banuta Surface", "Targeting")
		Looter.Start()
	
	elseif (labelName == "GoLure") then
		loadSettings("[RP] Banuta Surface", "Targeting")
		Looter.Stop()
	
	elseif (labelName == "checkthree") then
		local count = getTargetCount(targetList)
		if(count)then
			if (count >= 1) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunThree")
			end
		end
	
	elseif (labelName == "checkfour") then
		local count = getTargetCount(targetList)
		if(count)then
			if (count >= 1) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunFour")
			end
		end
	
	elseif (labelName == "checksix") then
		local count = getTargetCount(targetList)
		if(count)then
			if (count >= 1) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("LureSix")
			end
		end
	
	elseif (labelName == "checkseven") then
		local count = getTargetCount(targetList)
		if(count)then
			if (count >= 1) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunSeven")
			end
		end
	
	elseif (labelName == "checkeight") then
		local count = getTargetCount(targetList)
		if(count)then
			if (count >= 1) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunEight")
			end
		end
	
	elseif (labelName == "checkhydra") then
		local count = getTargetCount(targetList)
		if(count)then
			if (count >= 1) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunHydra")
			end
		end
	
	elseif (labelName == "checknine") then
		local count = getTargetCount(targetList)
		if(count)then
			if (count >= 1) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunNine")
			end
		end
	
	elseif (labelName == "ResetBP") then
		Walker.Stop()
		Container.Close(goldBP)
		wait(1000)		
		Container.GetFirst():OpenChildren(goldBP)
		wait(1000)
		Container.GetByName(goldBP):Minimize()
		Walker.Start()
	
	elseif (labelName == "CheckStamina") then
		if (LogoutStamina) and (Self.Stamina() <= MinStamina) then
			gotoLabel("NoStamina")
		else
			gotoLabel("HaveStamina")
		end
	
	elseif (labelName == "CheckSkill") then
		if Skill == 'sword' then
			Self.UseItemFromGround(32641, 32793, 7)
		elseif Skill == 'axe' then
			Self.UseItemFromGround(32633, 32800, 7)
		elseif Skill == 'club' then
			Self.UseItemFromGround(32637, 32800, 7)
		elseif Skill == 'distance' then
			Self.UseItemFromGround(32633, 32793, 7)
		elseif Skill == 'magic' then
			Self.UseItemFromGround(32641, 32795, 7)
		end
	
	end
end

----------------------- Modules ----------------------

Module.New("runaway", function(module)
	local count = getTargetCount(targetList)
	if(count)then
		if (count >= 5) then
			if((Self.Position().x > 32771) and (Self.Position().x < 32843) and (Self.Position().y > 32537) and (Self.Position().y < 32569)) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunHydra")
			elseif((Self.Position().x > 32771) and (Self.Position().x < 32843) and (Self.Position().y < 32537)) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunEight")
			elseif((Self.Position().x < 32771) and (Self.Position().y < 32533)) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunSeven")
			elseif((Self.Position().x < 32771) and (Self.Position().y > 32533) and (Self.Position().y < 32580)) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunSix")
			elseif((Self.Position().x > 32751) and (Self.Position().x < 32788) and (Self.Position().y > 32570) and (Self.Position().y < 32619)) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunFive")
			elseif((Self.Position().x > 32788) and (Self.Position().x < 32824) and (Self.Position().y > 32580) and (Self.Position().y < 32647)) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunFour")
			elseif(Self.Position().y > 32636) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunThree")
			elseif((Self.Position().x > 32824) and (Self.Position().x < 32871) and (Self.Position().y > 32600) and (Self.Position().y < 32640)) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunOne")
			elseif((Self.Position().x > 32858) and (Self.Position().y > 32600)) then
				loadSettings("[RP] Banuta Jungle", "Targeting")
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("RunLeave")
			end
			wait(500)
		end
	end
	module:Delay(1000)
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
    local Backpack = Container.GetByName(cpBP)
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

----------------------- Functions ----------------------

function getTargetCount(targetList)
	local n = 0
	targetList = targetList or {"Hydra", "Serpent Spawn", "Medusa"}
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

function SellItems(item) -- item = item ID
 wait(300, 1700)
 Self.ShopSellItem(item, Self.ShopGetItemSaleCount(item))
 wait(900, 1200)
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