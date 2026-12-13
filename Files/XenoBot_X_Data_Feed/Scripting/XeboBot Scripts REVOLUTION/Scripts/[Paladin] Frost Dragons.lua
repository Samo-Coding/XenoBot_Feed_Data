--== [Mage] Port Hope Dworcs v2.4 ==--
--== SETUP ==--
local minCap = 100	-- Minimum capacity to keep hunting.

-- If u won't break the wall using ur meele weapon, change the "Self.Weapon().id" to weapon ID.
weaponToBreak = Self.Weapon().id

local MainBP = "Backpack of Holding"    -- Main Backpack
local GoldBP = "Fur Backpack"	-- Gold Backpack
local LootBP = "Backpack" 	-- Loot Backpack
local AmmoBP = "Blue Backpack"   -- Ammo Backpack

local StackDP = 0	-- Slot of BP that will be Stackable Items.
local RareDP = 1	-- Slot of BP that will be Non-Stackable Items.

local mpID = 237 -- Mana Potion ID.
local minMP = 100	-- If less then script will exit spawn.
local buyMP = 600	-- Amount of MPs to buy.
local costMP = 50	-- Potion Price.

local ammoID = 16141	-- Ammo ID.
local minAMMO = 300	-- If less then script will exit spawn.
local buyAMMO = 2100	-- Amount of Ammo to buy.
local costAMMO = 50	-- Ammo Price.


--[[
Mana Potions IDs:
	Normal(268);
	Strong(237);
	Great(238).
Health Potions IDs: 
	Normal(266);
	Strong(236);
	Great(239);
	Ultimate(7643);
	Spirit(7642).
]]--

--- DO NOT CHANGE BELOW UNLESS YOU KNOW WHAT YOU'RE DOING ---

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Dworcs Made by Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  
 
--===========##[FUNCTIONS]##===========--

function Check()
	if (Self.ItemCount(mpID) > minMP) and (Self.ItemCount(ammoID) > minAMMO) and (Self.Cap() > minCap) then
	else
		gotoLabel("Leave()")
	end
end

function Reset()
	if (Self.ItemCount(mpID) > minMP) and (Self.ItemCount(ammoID) > minAMMO) and (Self.Cap() > minCap) then
		gotoLabel("Hunt()")
	else
		gotoLabel("Leave()")
	end
end

function Hunt()
	if (Self.Feet().id ~= 3079) then
		Self.Equip(6529, "feet", 1)
	elseif (Self.Feet().id ~= 6530) then
		Self.Equip(3079, "feet", 1)
	end
end

function Leave()
	if (Self.Feet().id ~= 6529) then
		Self.Equip(3079, "feet", 1)
	elseif (Self.Feet().id ~= 6530) then
		Self.Equip(3079, "feet", 1)
	end
end

function CheckSoftBoots()
	if (Self.ItemCount(6529) >= 1) then
		gotoLabel("NoSoftBoots")
	else
		gotoLabel("RefillSoft")
	end
end

function posOkolnir()
	if(Self.DistanceFromPosition(32224,31381,7) < 2)then 
		gotoLabel("Hunt") 
	else 
		gotoLabel("ToOkolnir()")
	end
end

function posSvar()
	if(Self.DistanceFromPosition(32256,31197,7) < 2)then 
		gotoLabel("Refill") 
	else 
		gotoLabel("ToSvar()")
	end
end
	
function Bank()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "deposit all", "yes", "balance", "withdraw 110000", "yes"}, 70, 5)
	wait(2000)
	setWalkerEnabled(true)
end
	
function Depositer()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems(
		{8072,RareDP}, -- Spellbook of Enlightenment
		{3373,RareDP}, -- Strange Helmet
		{3284,RareDP}, -- Ice Rapier
		{3386,RareDP}, -- Dragon Scale Mail
		{3392,RareDP}, -- Royal Helmet
		{7402,RateDP}, -- Dragon Slayer
		{3428,RareDP}, -- Tower Shield
		{7290,RareDP}, -- Shard
		{3061,StackDP}, -- Life Crystal
		{3029,StackDP} -- Small Sapphire
	)
	wait(900, 1500)
	setWalkerEnabled(true)
end

function PotionShop()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi"}, 65)
	wait(700,1000)
	while ((Self.ItemCount(283)+Self.ItemCount(284)+Self.ItemCount(285)) > 0) do
		Self.SayToNpc({"vials", "yes", "yes"}, 65, 10)
		wait(1200,1500)
	end
	Self.SayToNpc({"trade"}, 65)
	wait(1500,3000)
	while (Self.ItemCount(mpID) < buyMP) do
		Self.ShopBuyItemsUpTo(mpID, buyMP)
		wait(400, 900)
	end
	setWalkerEnabled(true)
end

function AmmoShop()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "trade"}, 65)
	wait(700,1000)
	while (Self.ItemCount(ammoID) < buyAMMO) do
		Self.ShopBuyItemsUpTo(ammoID, buyAMMO)
		wait(400, 900)
	end
	setWalkerEnabled(true)
end

function SoftShop()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "soft boots", "yes"}, 65)
	wait(700,1000)
	setWalkerEnabled(true)
end

function ReOpenBps()
	setWalkerEnabled(false)
	local backpack1, backpack2, backpack3 = Container.GetByName(AmmoBP), Container.GetByName(GoldBP), Container.GetByName(LootBP)
	Self.CloseContainers()
	repeat
		wait(900)
	until (Self.UseItemFromEquipment("backpack") > 0)
	wait (1000)
	Container.GetFirst():OpenChildren(Item.GetID(AmmoBP), Item.GetID(GoldBP), Item.GetID(LootBP))
	Container.Minimize(AmmoBP, GoldBP, LootBP)
	if (backpack1:isOpen() == false or backpack2:isOpen() == false or backpack3:isOpen() == false) then
		gotoLabel("ReOpenBps()")
	end
	setWalkerEnabled(true)
end

function ToVenore()
	Self.ReachNpc("Captain Breezelda")
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "venore", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function ToSvargrond()
	Self.ReachNpc("Captain Fearless")
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "svargrond", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function ToOkolnir()
	Self.ReachNpc("Buddel")
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "go", "okolnir", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function ToSvar()
	Self.ReachNpc("Buddel")
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "go", "svargrond", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

--==## FUNCTIONS ##==--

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

Self.ReachNpc = function(name, tries)
	local npc = Creature.GetByName(name)
	if (npc:DistanceFromSelf() > 3) then
		tries =  tries or 15
		repeat
			local npos = npc:Position()
			Self.UseItemFromGround(npos.x, npos.y, npos.z)
			wait(1500)
			tries = tries - 1
		until (npc:DistanceFromSelf() <= 3) or (tries == 0)
	end
end  