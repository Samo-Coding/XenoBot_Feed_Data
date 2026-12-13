--== [Mage] Port Hope Dworcs v2.4 ==--
--== SETUP ==--
local minCap = 20	-- Minimum capacity to keep hunting.

-- If u won't break the wall using ur meele weapon, change the "Self.Weapon().id" to weapon ID.
weaponToBreak = Self.Weapon().id

local GoldBP = "Beach Backpack"	-- Gold Backpack
local LootBP = "Yellow Backpack" 	-- Loot Backpack.

local StackDP = 0	-- Slot of BP that will be Stackable Items.
local RareDP = 1	-- Slot of BP that will be Non-Stackable Items.

local mpID = 268	-- Mana Potion ID.
local minMP = 10	-- If less then script will exit spawn.
local buyMP = 50	-- Amount of MPs to buy.
local costMP = 50	-- Potion Price.

local ammoID = 3298	-- Ammo ID.
local minAMMO = 20	-- If less then script will exit spawn.
local buyAMMO = 80	-- Amount of Ammo to buy.
local costAMMO = 25	-- Ammo Price.

local FoodID = 3725
local buyFood = 100
local costFood = 10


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

function Reset()
	if (Self.ItemCount(mpID) > minMP) and (Self.Cap() > minCap) and (Self.ItemCount(ammoID) > minAMMO) then
		gotoLabel("beginHunt")
	end
end

function posCheck()
	wait(1100,1500)
	if (Self.Position().z ~= 8) then
		gotoLabel("DownHole")
	end
end
	
function AtBank()
	local cashMP = costMP*(buyMP-Self.ItemCount(mpID))
	local cashFood = costFood*(buyFood-Self.ItemCount(FoodID))
	local cashAMMO = costAMMO*(buyAMMO-Self.ItemCount(ammoID))
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "deposit all", "yes", "balance", "withdraw 500", "yes"}, 70, 5)
	wait(2000)
	if (Self.ItemCount(mpID) < buyMP) and (cashMP > 0) then
		Self.SayToNpc({"withdraw " .. cashMP, "yes"}, 70)
		wait(1000)
	end
	if (Self.ItemCount(FoodID) < buyFood) and (cashFood > 0) then
		Self.SayToNpc({"withdraw " .. cashFood, "yes"}, 70)
		wait(1000)
	end
	if (Self.ItemCount(ammoID) < buyAMMO) and (cashAMMO > 0) then
		Self.SayToNpc({"withdraw " .. cashAMMO, "yes"}, 70)
		wait(1000)
	end
	setWalkerEnabled(true)
end
	
function AtDepot()
	setWalkerEnabled(false)
	Self.ReachDepot()
	Self.DepositItems(
		{3403,RareDP}, -- Tribal Mask
		{3058,RareDP}, -- Strange Symbol
		{3002,RareDP}, -- Voodoo Doll
		{3560,RareDP}, -- Bast Skirt
		{3053,RareDP}, -- Time Ring
		{3406,RareDP}, -- Feather Headdress
		{647,StackDP}, -- Seeds
		{10301,StackDP}, -- Centipede Leg
		{10281,StackDP}, -- Tarantula Egg
		{10273,StackDP}, -- Terrorbird Beak
		{11514,StackDP} -- Colourful Feather
	)
	wait(900, 1500)
	setWalkerEnabled(true)
end

function BuyPotions()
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

function AtBoat()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "center", "yes"}, 70, 5)
	wait(1500, 3000)
	setWalkerEnabled(true)
end

function Wall1()
	setWalkerEnabled(false)
	if (Map.IsTileWalkable(32633, 32876, 8) == true) then  -- x,y,z position of wall
		setWalkerEnabled(true)
	else
		Self.UseItemWithGround(3267, 32633, 32876, 8) -- weaponId is yours weapon id that u hold in hand; x, y, z are same position as above
		wait(500, 900)
		gotoLabel("checkWall1")
	setWalkerEnabled(true)
	end
end

function Wall2()
	setWalkerEnabled(false)
	if (Map.IsTileWalkable(32632, 32877, 8) == true) then  -- x,y,z position of wall
		setWalkerEnabled(true)
	else
		Self.UseItemWithGround(3267, 32632, 32877, 8) -- weaponId is yours weapon id that u hold in hand; x, y, z are same position as above
		wait(500, 900)
		gotoLabel("checkWall2")
	setWalkerEnabled(true)
	end
end

function BpOpen()
	setWalkerEnabled(false)
	local backpack1, backpack2 = Container.GetByName(LootBP), Container.GetByName(GoldBP)
	Self.CloseContainers()
	repeat
		wait(900)
	until (Self.UseItemFromEquipment("backpack") > 0)
	wait (1000)
	Container.GetFirst():OpenChildren(Item.GetID(LootBP), Item.GetID(GoldBP))
	if (backpack1:isOpen() == false or backpack2:isOpen() == false) then
		gotoLabel("bpReOpen")
	end
	setWalkerEnabled(true)
end

function ToEdron()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "edron", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function FoodShop()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "trade"}, 70, 5)
	wait(700,1000)
	while (Self.ItemCount(FoodID) < buyFood) do
		Self.ShopBuyItemsUpTo(FoodID, buyFood)
		wait(400,900)
	end
	setWalkerEnabled(true)
end

function ToPortHope()
	setWalkerEnabled(false)
	Self.SayToNpc({"hi", "port hope", "yes"}, 70, 5)
	setWalkerEnabled(true)
end

function Pitfall()
	while (Self.Position().z == 7) do
		Self.Step(North)
		wait(400,900)
	end
end

--==## FUNCTIONS ##==--

function destroyWall(wall, x,y,z)
	local status = 0
	repeat
		status = Self.UseItemWithGround(weaponToBreak, x, y, z)
		wait(800, 1500)
	until status ~= wall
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