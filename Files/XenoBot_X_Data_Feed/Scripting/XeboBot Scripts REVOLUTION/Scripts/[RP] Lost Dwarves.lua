--------------------------------------
---- Lost Dwarves By Roy! ----
------------- Version 1.0 ------------
--------------------------------------

--------- DP SETUP ----------
-- [DP 1] -- Green Djinn
-- [DP 2] -- Rashid
-- [DP 3] -- Blue Djinn
-- [DP 4] -- Other Stuff
-- [DP 5] -- Products

--------- BP SETUP ----------
-- [BP 1] -- Main
-- [BP 2] -- Mana
-- [BP 3] -- Ammo
-- [BP 4] -- Rares
-- [BP 5] -- Products
-- [BP 6] -- Products
-- [BP 7] -- Gold

--Item IDs--
ManaPot = 237
HealthPot = 7642
AmmoID = 15793

--Amount to Buy--
MaxMana = 900
MaxHealth = 50
MaxAmmo = 2400

--Amount to Refill--
MinCap = 50
MinMana = 150
MinHealth = 20
MinAmmo = 400

--Price of Items--
ManaPrice = 80
HealthPrice = 190
AmmoPrice = 20

--Backpacks--
mainBP = "Beach Backpack" --- Name of Main Backpack
ammoBP = "Zaoan Chess Box" --- Name of Backpack for Ammunition
manaBP = "Blue Backpack" --- Name of backpack with Mana Potions
cpBP = "Jewelled Backpack" --- Name of Backpack for Creature Products
otherBP = "Brocade Backpack" --- Name of Backpack for Other Stuff
lootBP1 = "Backpack" --- Name of Backpack for more Loot
lootBP2 = "Red Backpack" --- Name of Backpack for Loot
goldBP = "Golden Backpack" --- Name of Backpack for Gold

--Settings--
Spawn = 'west' --- Choose 'east' 'west' or 'both'
HideEquipment = true
Softboots = true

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
     
displayInformationMessage("Lost Dwarves By Roy!")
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
	Self.OpenMainBackpack(true):OpenChildren({ammoBP, true}, {manaBP, true}, {cpBP, true}, {otherBP, true}, {lootBP1, true}, {lootBP2, true}, {goldBP, true})
	wait(200, 400)
	if Container.New(mainBP).isOpen() and Container.New(lootBP1).isOpen() and Container.New(lootBP2).isOpen() and Container.New(goldBP).isOpen() and Container.New(otherBP).isOpen() and Container.New(ammoBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
		print("Backpacks opened successfully")
	else
		gotoLabel("Start()")
	end
end

function CheckSupplies()
	if (Self.ItemCount(ManaPot) < MaxMana - 50) or (Self.ItemCount(HealthPot) < MaxHealth - 10) or (Self.ItemCount(AmmoID) < MaxAmmo - 100) then
        gotoLabel("Resupply")
	else
		gotoLabel("ToHunt")
	end
end

function CheckSell()
	if (Self.ItemCount(3029) >= 1) or (Self.ItemCount(16123) >= 1) or (Self.ItemCount(16122) >= 1) or (Self.ItemCount(16124) >= 1) or 
	(Self.ItemCount(16133) >= 1) or (Self.ItemCount(16126) >= 1) or (Self.ItemCount(16121) >= 1) or (Self.ItemCount(9057) >= 1) or 
	(Self.ItemCount(3033) >= 1) or (Self.ItemCount(3032) >= 1) or (Self.ItemCount(17856) >= 1) or (Self.ItemCount(17857) >= 1) or 
	(Self.ItemCount(17831) >= 1) or (Self.ItemCount(17850) >= 1) or (Self.ItemCount(17848) >= 1) or (Self.ItemCount(17855) >= 1) or 
	(Self.ItemCount(17849) >= 1) or (Self.ItemCount(17847) >= 1) or (Self.ItemCount(17827) >= 1) or (Self.ItemCount(17826) >= 1) or 
	(Self.ItemCount(17851) >= 1) or (Self.ItemCount(17853) >= 1) or (Self.ItemCount(17854) >= 1) then
		gotoLabel("GoSell")
	else
		gotoLabel("NoSell()")
	end
end

function NoSell()
	if (Self.ItemCount(3029) >= 1) or (Self.ItemCount(16123) >= 1) or (Self.ItemCount(16122) >= 1) or (Self.ItemCount(16124) >= 1) or 
	(Self.ItemCount(16133) >= 1) or (Self.ItemCount(16126) >= 1) or (Self.ItemCount(16121) >= 1) or (Self.ItemCount(9057) >= 1) or 
	(Self.ItemCount(3033) >= 1) or (Self.ItemCount(3032) >= 1) or (Self.ItemCount(17856) >= 1) or (Self.ItemCount(17857) >= 1) or 
	(Self.ItemCount(17831) >= 1) or (Self.ItemCount(17850) >= 1) or (Self.ItemCount(17848) >= 1) or (Self.ItemCount(17855) >= 1) or 
	(Self.ItemCount(17849) >= 1) or (Self.ItemCount(17847) >= 1) or (Self.ItemCount(17827) >= 1) or (Self.ItemCount(17826) >= 1) or 
	(Self.ItemCount(17851) >= 1) or (Self.ItemCount(17853) >= 1) or (Self.ItemCount(17854) >= 1) then
		gotoLabel("GoSell")
	else
	end
end

function HuntEast()
	PZZone = false
end

function HuntWest()
	PZZone = false
end

function Leave()
	PZZone = true
end

function Loop()
	gotoLabel("Resupply")
end

function EastWest()
	if Spawn == 'both' or Spawn == 'east' then
	elseif Spawn == 'west' then
		gotoLabel("HuntWest()")
	end
end

function MoreWest()
	if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) and (Spawn == 'both') then
		gotoLabel("HuntWest()")
	end
end

function MoreEast()
	if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) or (Spawn == 'both') then
	else
		gotoLabel("ContinueWest")
	end
end

function All()
	if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(HealthPot) > MinHealth)) and ((Self.ItemCount(AmmoID) > MinAmmo)) and (Spawn == 'both') then
		gotoLabel("HuntEast()")
	end
end

function CheckEast()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) or ((Self.ItemCount(HealthPot) <= MinHealth)) or ((Self.ItemCount(AmmoID) <= MinAmmo)) then
        gotoLabel("Leave()")
	else
		gotoLabel("HuntEast()")
	end
end

-----------------Shops and Town------------------

function CheckSofts()
	if (Softboots == true) and (Self.ItemCount(6530) > 0) then
		gotoLabel("RefillSB")
	else
		gotoLabel("NoSofts")
	end	
end

function GoDown()
	if ((Softboots == true) and (Self.ItemCount(6530) > 0)) or ((LogoutStamina) and (Self.Stamina() <= MinStamina)) then
		gotoLabel("Down")
	else
		gotoLabel("NoDown")
	end
end

function Deposit()
	Walker.Stop()
	Self.ReachDepot()
	Self.DepositItems({3371,0},{3429,0},{3432,0},{3318,0},{3428,0},{7413,0},{3324,0})
	wait(1000,2000)
	Self.ReachDepot()
	Self.DepositItems({7452,1},{17852,1},{17829,1},{813,1},{17828,1},{7427,1},{7437,1},{812,1},{3342,1})
	wait(1000,2000)
	Self.ReachDepot()
	Self.DepositItems({3279,2},{7454,2},{3415,2},{3320,2})
	wait(1000,2000)
	Self.ReachDepot()
	Self.DepositItems({3097,3},{2995,3},{10422,3})
	wait(1000,2000)
	Self.ReachDepot()
	Self.DepositItems({3029,4},{16135,4},{16123,4},{12600,4},{16122,4},{16124,4},{16133,4},{5880,4},{10310,4},
	{17830,4},{7643,4},{239,4},{238,4},{17850,4},{16126,4},{17854,4},{17849,4},{17853,4},{17848,4},{17827,4},
	{17855,4},{17847,4},{17826,4},{17831,4},{17856,4},{17851,4},{16121,4})
	wait(1000,2000)
	Walker.Start()
end

function Withdraw()
	Walker.Stop()
	if Self.ItemCount(3097) < 3 then
		Self.ReachDepot()
		Self.WithdrawItems(3, {3097, 0, (3 - Self.ItemCount(3097, 0))})
	end
	
	Walker.Start()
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
	Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
	sleep(math.random(1200, 1700))
	if (Self.ItemCount(ManaPot) < MaxMana) then
		BuyItems(ManaPot, MaxMana)
		wait(500)
		BuyItems(ManaPot, MaxMana)
		wait(1500)
		BuyItems(ManaPot, MaxMana)
		wait(500)
		BuyItems(ManaPot, MaxMana)
		wait(1500)
		BuyItems(ManaPot, MaxMana)
		wait(500)
		BuyItems(ManaPot, MaxMana)
		wait(1500)
		BuyItems(ManaPot, MaxMana)
		wait(500)
		BuyItems(ManaPot, MaxMana)
		wait(1500)
		BuyItems(ManaPot, MaxMana)
		wait(500)
		BuyItems(ManaPot, MaxMana)
		wait(1500)
	end
	if (Self.ItemCount(HealthPot) < MaxHealth) then
		BuyItems(HealthPot, MaxHealth)
		wait(500)
	end
	wait(200, 500)
	Walker.Start()	
end

function Ammo()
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

function Jewels()
	Walker.Stop()
	Self.SayToNpc({"Hi", "Trade"}, 65)
	wait(1500)
	Self.ShopSellAllItems(3029)
	wait(1000)
	Self.ShopSellAllItems(16123)
	wait(1000)
	Self.ShopSellAllItems(16122)
	wait(1000)
	Self.ShopSellAllItems(16124)
	wait(1000)
	Self.ShopSellAllItems(16133)
	wait(1000)
	Self.ShopSellAllItems(16126)
	wait(1000)
	Self.ShopSellAllItems(16121)
	wait(1000)
	Self.ShopSellAllItems(9057)
	wait(1000)
	Self.ShopSellAllItems(3033)
	wait(1000)
	Self.ShopSellAllItems(3032)
	wait(1000)
	Self.ShopSellAllItems(16119)
	wait(1000)
	Walker.Start()
end

function Products()
	Walker.Stop()
	Self.SayToNpc({"Hi", "Trade"}, 65)
	wait(1500)
	Self.ShopSellAllItems(17856)
	wait(1000)
	Self.ShopSellAllItems(17857)
	wait(1000)
	Self.ShopSellAllItems(17831)
	wait(1000)
	Self.ShopSellAllItems(17850)
	wait(1000)
	Self.ShopSellAllItems(17848)
	wait(1000)
	Self.ShopSellAllItems(17855)
	wait(1000)
	Self.ShopSellAllItems(17849)
	wait(1000)
	Self.ShopSellAllItems(17847)
	wait(1000)
	Self.ShopSellAllItems(17827)
	wait(1000)
	Self.ShopSellAllItems(17826)
	wait(1000)
	Self.ShopSellAllItems(17851)
	wait(1000)
	Self.ShopSellAllItems(17853)
	wait(1000)
	Self.ShopSellAllItems(17854)
	wait(1000)
	Walker.Start()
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
		Self.UseItemFromGround(33178, 31787, 7)
	elseif Skill == 'axe' then
		Self.UseItemFromGround(33181, 31787, 7)
	elseif Skill == 'club' then
		Self.UseItemFromGround(33176, 31790, 7)
	elseif Skill == 'distance' then
		Self.UseItemFromGround(33178, 31793, 7)
	elseif Skill == 'magic' then
		Self.UseItemFromGround(33181, 31793, 7)
	end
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
    local Backpack = Container.GetByName(otherBP)
    if (Self.Ring().id ~= 3099) and (not PZZone) then
        for Spot = 0, Backpack:ItemCount() do
            local Ring = Backpack:GetItemData(Spot)
            if (Ring.id == 3097) then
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

Module.New('MoveRings', function(module)
 	if Self.ItemCount(3097) >= 1 then
		local MainBp = Container.GetFirst()
		local DestinationBp = Container.GetByName(otherBP)
		for spot = 0, MainBp:ItemCount() do
			local item = MainBp:GetItemData(spot) 				
			if (item.id == 3097) then
				MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
				wait(200)
				break					
			end
		end	
	end
	module:Delay(1000)
end)

Module.New('PiggyBank', function(module)
	if Self.ItemCount(2995) >= 1 then
		Self.UseItem(2995)
	elseif Self.ItemCount(2996) >= 1 then
		Self.DropItem(Self.Position().x, Self.Position().y, Self.Position().z, 2996, 1)
	end
	module:Delay(3000,9000)
end)	

--------------Functions-----------------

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