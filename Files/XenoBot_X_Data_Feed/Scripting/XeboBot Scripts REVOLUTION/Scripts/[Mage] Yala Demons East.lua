
----------- DP SETUP -----------
-- [DP 1] - Stackables
-- [DP 2] - Blue Djinn
-- [DP 3] - Green Djinn
-- [DP 4] - Rashid

----------- BP SETUP -----------
-- [BP 1] - Main
-- [BP 2] - Supplies
-- [BP 3] - Rares
-- [BP 4] - Product
-- [BP 5] - Other Items

--------- HUNT SETTINGS ---------
--- 'ice' = icicle runes --- 'sd' = sudden death runes --- 'spells' = spells ---
ChooseStyle = 'ice' --- Do you want to hunt with icicle runes, sudden death runes or spells?
Softboots = true --- Do you want to use softboots?
BootsID = 3079 --- What is the ID of your default boots?
DropGold = true --- Do you want to drop gold on the ground if below 100 capacity?
DropFlask = true --- Do you want to drop empty flasks on the ground if below 150 capacity?

-------- REFILL SETTINGS --------
--- POTIONS ---
ManaID = 238 --- What is the ID of your mana potions? (238 = great)
ManaPrice = 120 --- How much does each mana potion cost?
MinMana = 150 --- How many mana potions until you leave the hunt?
MaxMana = 600 --- How many mana potions you begin the hunt with?
--- SUDDEN DEATH RUNES ---
SDID = 3315 --- This is the ID of sudden death runes.
MinSD = 90 --- How many sudden death runes until you leave the hunt?
MaxSD = 400 --- How many sudden death runes begin the hunt with?
SDPrice = 108 --- This is the price of each sudden death rune.
--- ICICLE RUNES ---
IceID = 3158 --- This is the ID of icicle runes.
MinIce = 200 --- How many icicle runes until you leave the hunt?
MaxIce = 1000 --- How many icicle runes begin the hunt with?
IcePrice = 47 --- This is the price of each icicle rune.
--- CAPACITY SETTINES ---
MinCap = 150 --- If you have less cap than this, your character will exit the spawn.

--------- SUPPLY SETTINGS ---------
HideEquipment = true --- Do you want to minimize your equipment?
mainBP = "Beach Backpack" --- Name of Main Backpack
manaBP = "Blue Backpack" --- Name of backpack with Mana Potions
lootBP = "Golden Backpack" --- Name of Backpack for Loot
cpBP = "Fur Backpack" --- Name of Backpack for Creature Products
otherBP = "Backpack" --- Name of Backpack for Gold

--------- LOGOFF SETTINGS ---------
LogoutStamina = true --- Do you want to logout if low stamina?
MinStamina = 1800 --- How much stamina do you want to log out at? (60 = 1 hour)
Skill = 'magic' --- What skill do you want to train? (sword, club, axe, distance, magic)

--------- OTHER SETTINGS ---------
PZZone = true

Targeting.Start()
Looter.Start()

displayInformationMessage("Yalahar Demons East Made by Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  

function Start()
	if (HideEquipment) then
		Client.HideEquipment()
		wait(1000)
	end
	Self.CloseContainers()
	wait(200, 400)
	Self.OpenMainBackpack(true):OpenChildren({manaBP, true}, {lootBP, true}, {cpBP, true}, {otherBP, true})
	wait(200, 400)
	if Container.New(mainBP).isOpen() and Container.New(otherBP).isOpen() and Container.New(lootBP).isOpen() and Container.New(manaBP).isOpen() and Container.New(cpBP).isOpen() then
	else
		gotoLabel("start")
	end
end
	
function Checker()
	Walker.ConditionalGoto((Self.ItemCount(238) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(3155) <= MinSD) or (Self.ItemCount(3202) <= MinTS) or ((LogoutStamina) and (Self.Stamina() < MinStamina)), "Leave", "KeepHunting")
end

function CheckSupply()
	if (Self.ItemCount(238) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(3155) <= MinSD) or (Self.ItemCount(3202) <= MinTS) or ((LogoutStamina) and (Self.Stamina() < MinStamina)) then 
		Walker.Goto("Leave")
	end	
end

function CheckFrost()
	Walker.ConditionalGoto((Frost) and (Self.ItemCount(238) > MinMana) and (Self.Cap() > MinCap) and (Self.ItemCount(3155) > MinSD) and (Self.ItemCount(3202) > MinTS), "Frost", "NoFrost")
end

function CheckAFrost()
	Walker.ConditionalGoto((AfterFrost) and (Self.ItemCount(238) > MinMana) and (Self.Cap() > MinCap) and (Self.ItemCount(3155) > MinSD) and (Self.ItemCount(3202) > MinTS), "AfterFrost", "NoAFrost")		
end

function CheckStuff()
	local ESTMana = (MaxMana - 20)
	Walker.ConditionalGoto((Self.ItemCount(238) < ESTMana) or (Self.ItemCount(3155) < MaxSD) or (Self.ItemCount(3202) < MinTS), "Resupply", "ToHunt")
end
		
function Deposit()
	Walker.Stop()
	if (HideEquipment) then
		Client.HideEquipment()
		wait(1000)
	end
	Self.ReachDepot()
	Self.DepositItems({5925, 0}, {9632, 0}, {10408, 0}, {5880, 0}, {10310, 0}, {10309, 0}, {7643, 0}, {3032, 0}, {9694, 0}, {3029, 0}, {10282, 0}, {10313, 0}, {5879, 0}, {5893, 0}, {11680, 0}, {11681, 0}, {11447, 0}, {3033, 0}, {7368, 0}, {7642, 0}, {237, 0}, {3732, 0})
	Self.DepositItems({3392, 1}, {3081, 1}, {3381, 1}, {4839, 1}, {10244, 1}, {3407, 1}, {10390, 1}, {10406, 1}, {8074, 1}, {8896, 1}, {3038, 1}, {11679, 1}, {5884, 1}, {3073, 1})
	Self.DepositItems({3428, 2}, {3098, 2}, {3371, 2}, {3052, 2}, {3369, 2}, {7419, 2}, {3370, 2}, {7413, 2}, {3281, 2}, {3069, 2}, {3053, 2})
	Self.DepositItems({3436, 3}, {814, 3}, {811, 3}, {9302, 3}, {7452, 3}, {3315, 3}, {812, 3}, {7386, 3}, {8052, 3}, {828, 3}, {7456, 3}, {3554, 3}, {7396, 3}, {3342, 3}, {3055, 3}, {5930, 3}, {6299, 3})
end

function Bank()
	local withdrawManas = math.max(MaxMana - Self.ItemCount(238), 0)*120
	local withdrawSDs = math.max(MaxSD - Self.ItemCount(3155), 0)*108
	local withdrawTSs = math.max(MaxTS - Self.ItemCount(3202), 0)*37
	local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
	local TravelMoney = 2000
	local totalmoneyneeded = (withdrawManas + withdrawSDs + withdrawTSs + withdrawSoftboots + TravelMoney)
	local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
	Walker.Stop()
	Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
	if (totalmoneyneeded > 0) then
		Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
	end  
	wait(2000)
	Walker.Start()		
end

function SwordBreaker()
	loadSettings("[Mage] Banuta Anti-Stuck", "Targeting")
	Targeting.Start()
	setLooterEnabled(false)
	Self.Cast("Utani Gran Hur")
	print([[
	Operation Sword Breaker
	!!! DO NOT SAVE YOUR SETTINGS AT THIS POINT IN TIME !!!!]])	
end

function Firestorm()
	loadSettings("[Mage] Banuta -1", "Targeting")
	Targeting.Start()
	Looter.Start()
	print([[
	Targeting Enabled...
	Looter Enabled...
	It is safe to save your settings now.]])
end
	
function Potions()
	Walker.Stop()
	if (Self.ItemCount(238) < MaxMana) or (Self.ItemCount(3155) < MaxSD) then
		Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
		wait(2000)
		if (Self.ItemCount(238) < MaxMana) then
			BuyItems(238, MaxMana)
			wait(250)
			BuyItems(238, MaxMana)
			wait(250)
			BuyItems(238, MaxMana)
			wait(250)
			BuyItems(238, MaxMana)
			wait(250)
			BuyItems(238, MaxMana)
			wait(250)
		end
		MoveYourShit(238, manaBP)
		wait(1000)
		if (Self.ItemCount(3155) < MaxSD) then
			BuyItems(3155, MaxSD)
			wait(250)
		end
		MoveYourShit(3155, manaBP)
		wait(1000)
	end
	Walker.Start()
end
	
function Runes()
	Walker.Stop()
	if (Self.ItemCount(3202) < MaxTS) then
		Self.SayToNpc({"hi", "trade"}, 65)
		wait(2000)
		if (Self.ItemCount(3202) < MaxTS) then
			BuyItems(3202, MaxTS)
			wait(250)
			BuyItems(3202, MaxTS)
			wait(250)
			BuyItems(3202, MaxTS)
			wait(250)
			BuyItems(3202, MaxTS)
			wait(250)
			BuyItems(3202, MaxTS)
			wait(250)
			BuyItems(3202, MaxTS)
			wait(250)
			BuyItems(3202, MaxTS)
			wait(250)
		end
		MoveYourShit(3202, SupplyBP)
		wait(1000)
	end
	Walker.Start()
end
		
function CheckSofts()
	Walker.Stop()
	if (Softboots == true) and (Self.ItemCount(6530) > 0) then
		gotoLabel("RefillSofts")
	else
		gotoLabel("NoSofts")
	end
	Walker.Start()
end

function KeepHunting()
	PZZone = false
end
	
function Leave()
	PZZone = true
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
		Self.UseItemFromGround(32782, 31251, 5)
	elseif Skill == 'axe' then
		Self.UseItemFromGround(32784, 31251, 5)
	elseif Skill == 'club' then
		Self.UseItemFromGround(32786, 31251, 5)
	elseif Skill == 'distance' then
		Self.UseItemFromGround(32788, 31251, 5)
	elseif Skill == 'magic' then
		Self.UseItemFromGround(32790, 31251, 5)
	end
end

----------------------- Modules ----------------------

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

----------------------- Functions ----------------------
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