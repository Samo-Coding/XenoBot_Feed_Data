--------------------------------------
---- Roshamuul DP By Roy! ------------
------------- Version 1.0 ------------
--------------------------------------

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
ammoBP = "Zaoan Chess Box" --- Name of Backpack for Ammunition
manaBP = "Blue Backpack" --- Name of backpack with Mana Potions
lootBP = "Jewelled Backpack" --- Name of Backpack for Creature Products
cpBP = "Backpack" --- Name of Backpack for Loot
goldBP = "Golden Backpack" --- Name of Backpack for Gold

--Settings--
HideEquipment = true

LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 1400 --- How much stamina do you want to log out at? (60 = 1 hour)
------------- ONLY PICK ONE -------------
Skill = 'distance' --- What skill do you want to train? (sword, club, axe, distance, magic)

DropGold = true --- Do you want to drop gold on the ground if below 100 capacity?
DropFlask = true --- Do you want to drop empty flasks on the ground if below 150 capacity?
Hunting = false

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
function Start()
	if (HideEquipment) then
		Client.HideEquipment()
		wait(1000)
	end
	Self.CloseContainers()
	wait(200, 400)
	Self.OpenMainBackpack(true):OpenChildren({ammoBP, true}, {manaBP, true}, {lootBP, true}, {cpBP, true}, {goldBP, true})
	wait(200, 400)
	if Container.New(mainBP).isOpen()and Container.New(goldBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(ammoBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
		print("Backpacks opened successfully")
	else
		gotoLabel("Start()")
	end
end

function Check()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
        gotoLabel("Leave()")
	else
		Hunting = true
		gotoLabel("Continue()")
	end
end

function Continue()
	Targeting.Start()
	Looter.Start()
end

function CheckSupp()
    if ((Self.ItemCount(ManaPot) < MaxMana)) or ((Self.ItemCount(HealthPot) < MaxHealth)) or ((Self.ItemCount(AmmoID) < MaxAmmo)) then
        gotoLabel("Resupply")
	else
		gotoLabel("CheckStamina()")
	end
end

function CheckStamina()
	if (LogoutStamina) and (Self.Stamina() <= MinStamina) then
		gotoLabel("NoStamina")
	else
		gotoLabel("HaveStamina")
	end
end

function AdStone()
	if (Self.ItemCount(16277) > 0) then
		gotoLabel("UseStone()")
	else
		Creature.Follow("Zedrulon The Fallen")
		wait(1000)
		Self.SayToNpc({"hi", "adventurer stone", "yes"}, 65)
	end
end
	
function UseStone()
	if (Self.ItemCount(16277) > 0) then
		Self.UseItem(16277)
	else
		gotoLabel("AdStone()")
	end
end

function CheckSkill()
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

function OpenBP()
	Walker.Stop()
	Container.Close(goldBP)
	wait(1000)		
	Container.GetFirst():OpenChildren(goldBP)
	wait(1000)
	Container.GetByName(goldBP):Minimize()
	Walker.Start()	
end

function Runner()
	if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) then
		loadSettings("[RP] Roshamuul DP Runner", "Special Areas")
	else
		Hunting = false
		gotoLabel("Leave()")
	end
end

function Hunt()
	Hunting = true
end

function Leave()
	Hunting = false
end

function CheckSell()
	if (Self.ItemCount(20201) >= 1) or (Self.ItemCount(20199) >= 1) or (Self.ItemCount(20198) >= 1) or 
	(Self.ItemCount(20200) >= 1) or (Self.ItemCount(20202) >= 1) or (Self.ItemCount(20205) >= 1) or
	(Self.ItemCount(20207) >= 1) or (Self.ItemCount(20206) >= 1) then
		gotoLabel("GoSell")
	else
		gotoLabel("NoSell()")
	end
end

function NoSell()
	if (Self.ItemCount(20201) >= 1) or (Self.ItemCount(20199) >= 1) or (Self.ItemCount(20198) >= 1) or 
	(Self.ItemCount(20200) >= 1) or (Self.ItemCount(20202) >= 1) or (Self.ItemCount(20205) >= 1) or
	(Self.ItemCount(20207) >= 1) or (Self.ItemCount(20206) >= 1) then
		gotoLabel("GoSell")
	else
	end
end

function Deposit()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems({813,0},{7387,0},{7418,0},{7404,0},{812,0},{3344,0},{7386,0},{7452,0})
	wait(1000,1500)
	Self.DepositItems({7451,1},{7454,1},{3079,1},{3419,1},{8092,1},{3280,1},{3415,1})
	wait(1000,1500)
	Self.DepositItems({7407,2},{7413,2},{3428,2},{8082,2},{8084,2})
	wait(1000,1500)
	Self.DepositItems({3049,3},{10389,3},{3052,3},{3098,3},{8074,3})
	wait(1000,1500)
	Self.DepositItems({20201,4},{16120,4},{16123,4},{238,4},{16126,4},{20199,4},{5895,4},{239,4},{20198,4},{9058,4},
		{7368,4},{20200,4},{5925,4},{5880,4},{20202,4},{20205,4},{20206,4},{20207,4},{20062,4},{7643,4},{5914,4},
		{16124,4},{16121,4},{5911,4},{5913,4})
	wait(1000,1500)
	Self.DepositItems({7642,5})
	wait(1000,1500)
	setWalkerEnabled(true)
end

function Withdraw()
	if Self.ItemCount(7642) < MaxHealth then
		Self.ReachDepot()
		Self.WithdrawItems(5, {7642, 0, (MaxHealth - Self.ItemCount(7642, 0))})
	end
end

function Bank()
	Walker.Stop()
	local withdrawManas = math.max(MaxMana - Self.ItemCount(ManaPot), 0)*ManaPrice
	local withdrawHealths = math.max(MaxHealth - Self.ItemCount(HealthPot), 0)*HealthPrice
	local withdrawAmmo = math.max(MaxAmmo - Self.ItemCount(AmmoID), 0)*AmmoPrice
	local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawAmmo)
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

function Supplies()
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
	Walker.Start()
end

function Products()
	Walker.Stop()
	Self.SayToNpc({"Hi", "Trade"}, 65)
	wait(1500)
	Self.ShopSellAllItems(20201)
	wait(1000)
	Self.ShopSellAllItems(20199)
	wait(1000)
	Self.ShopSellAllItems(20198)
	wait(1000)
	Self.ShopSellAllItems(20200)
	wait(1000)
	Self.ShopSellAllItems(20202)
	wait(1000)
	Self.ShopSellAllItems(20205)
	wait(1000)
	Self.ShopSellAllItems(20207)
	wait(1000)
	Self.ShopSellAllItems(20206)
	wait(1000)
	Self.ShopSellAllItems(284)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Self.ShopSellAllItems(283)
	wait(1000)
	Walker.Start()
end

------------MODULES-----------------

Module.New('barrier', function(module)
	local count = getTargetCount(targetList)
	if(count) then
		if (count <= 2) then
			if Hunting and (Self.Position().y < 32398) then
			loadSettings("[RP] Roshamuul DP", "Special Areas")
			gotoLabel("Continue()")
			module:Delay(6000)
			end
		end
	end
end)

Module.New('think', function(module)
	local count = getTargetCount(targetList)
	if(count)then
		if (count >= 3) or (Self.ManaPercent() <= 30) then
			Hunting = false
			Targeting.Stop()
			Self.StopAttack()
			Looter.Stop()
			gotoLabel("safespot")
			module:Delay(6000)
		else
			wait(500)
		end
	end
end)

Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end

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

Module.New('equip rings', function(module)
    local Backpack = Container.GetByName(lootBP)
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

Module.New('ManaDance', function(module)
 	if Self.ItemCount(ManaPot) >= 1 then
		local MainBp = Container.GetFirst()
		local DestinationBp = Container.GetByName(manaBP)
		for spot = 0, MainBp:ItemCount() do
			local item = MainBp:GetItemData(spot) 				
			if (item.id == ManaPot) then
				MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
				wait(200)
				break					
			end
		end	
	end
	module:Delay(1000)
end)

Module.New('AmmoDance', function(module)
 	if Self.ItemCount(AmmoID) >= 1 then
		local MainBp = Container.GetFirst()
		local DestinationBp = Container.GetByName(ammoBP)
		for spot = 0, MainBp:ItemCount() do
			local item = MainBp:GetItemData(spot) 				
			if (item.id == AmmoID) then
				MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
				wait(200)
				break					
			end
		end	
	end
	module:Delay(1000)
end)

------------------------------------
----------Other Functions-----------
----------DO NOT MESS HERE----------
------------------------------------

function SellItems(item) -- item = item ID
 wait(300, 1700)
 Self.ShopSellItem(item, Self.ShopGetItemSaleCount(item))
 wait(900, 1200)
end

function getTargetCount(targetList)
	local n = 0
	targetList = targetList or {"Choking Fear", "Retching Horror", "Frazzlemaw", "Silencer"}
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