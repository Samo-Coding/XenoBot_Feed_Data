------ REFILL SETTINGS ------
local LeaveMana = 50 --- How many mana potions until you leave the hunt?
local BuyMana = 400 --- How many mana potions you begin the hunt with?

local LeaveAmmo = 300 --- How many ammunition until you leave the hunt?
local BuyAmmo = 2000 --- How many ammunition you begin the hunt with?

local LeaveCap = 80 --- Leaves spawn when character reaches this cap.
local HideEquipment = true --- Do you want to minimize your equipment?
local LogoutStamina = false --- Do you want to logout at 16 hours? (Inside the depot)

-- Item ID's, if you don't want to use SHP and SMP, change these:

local ManaName = "Strong Mana Potion"
local ManaCost = 80

-- Ammo ID's, if you dont't want to use Crystalline Arrow, change these:

local AmmoName = "Crystalline Arrow"
local AmmoCost = 20

-- Backpack Configuration:

local MainBP = "Moon Backpack"
local LootBP = "Jewelled Backpack"
local GoldBP = "Backpack of Holding"


-- Here I'm gonna get the item ids, leave this as it is.

local ManaID = Item.GetID(ManaName)
local AmmoID = Item.GetID(AmmoName)


-- These are the flask IDs, not worth changing since it will sell all flasks regardless of type.
local FlaskID = 283
local FlaskIDA = 284
local FlaskIDB = 285

-- local GoldBP = 3253 --- Item ID of your gold backpack.

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

function onWalkerSelectLabel(labelName)
	if (labelName == "Checker") then
		-- Check Supplies, Hunt or Leave
		Walker.ConditionalGoto((Self.ItemCount(ManaID) <= LeaveMana) or (Self.Cap() < LeaveCap) or (Self.ItemCount(AmmoID) <= LeaveAmmo), "Leave", "Hunt")

	elseif (labelName == "Start") then
		Walker.ConditionalGoto((Self.Position().z == 11), "BeginHunt", "ReachDepot")

	elseif (labelName == "DepositGold") then
		-- Deposit Gold, check balance.
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 100)

		local withdrawManas = math.max(BuyMana - Self.ItemCount(ManaID), 0)*ManaCost
		local total = math.abs(withdrawManas)

		if total >= 1 then
			Self.SayToNpc({"withdraw " .. total, "yes", "balance"}, 100)
		end

		local withdrawAmmo = math.max(BuyAmmo - Self.ItemCount(AmmoID), 0)*AmmoCost
        local total = math.abs(withdrawAmmo)

		if total >=1 then
			Self.SayToNpc({"withdraw" .. total, "yes", "balance"}, 100)

		end

		Walker.Start()

	elseif (labelName == "DepositItems") then
		-- Deposit Items
		Walker.Stop()
		Self.ReachDepot(5)
		Self.DepositItems({8061,1}, {823,1}, {7418,1}, {6499,0}, {7451,1}, {8043,1}, {5944, 0}, {10306, 0}, {10312, 0}, {3079, 1}, {3386, 1}, {7402, 1}, {3392, 1}, {821, 1}, {3030, 0}, {826, 1}, {16126, 0}, {16123, 0})

		Walker.Start()


    elseif (labelName == "BuyManas")then
		Walker.Stop()
		if (Self.ItemCount(ManaID) < BuyMana) then
			Self.SayToNpc({"hi", "flasks"}, 100)
			while (Self.ItemCount(FlaskID) >= 1) or (Self.ItemCount(FlaskIDA) >= 1) or (Self.ItemCount(FlaskIDB) >= 1) do
				Self.SayToNpc("yes", 100)
			end
			wait(2000)
			Self.SayToNpc("trade", 100)
			wait(2000)
			while (Self.ItemCount(ManaID) < BuyMana) do
				Self.ShopBuyItemsUpTo(ManaID, BuyMana)
				wait(500,800)
		end
        wait(200, 500)
		end
		Walker.Start()

elseif (labelName == "BuyAmmo") then
		-- Buy Ammo
		Walker.Stop()
		if (Self.ItemCount(AmmoID) < BuyAmmo) then
			print("Buying Ammo")
			Self.SayToNpc("hi", 100)
			wait(2000)
			Self.SayToNpc("trade", 100)
			wait(2000)
			while (Self.ItemCount(AmmoID) < BuyAmmo) do
				Self.ShopBuyItemsUpTo(AmmoID, BuyAmmo)
				wait(500,800)
			end
			wait(200, 500)
		end
		Walker.Start()

	elseif (labelName == "CheckGoneUp") then
		-- Check we're on floor 3
		Walker.ConditionalGoto((Self.Position().z == 7), "OpenSouth", "Leave")

	elseif (labelName == "CheckGoneDown") then
		-- Check we're on floor 7
		Walker.ConditionalGoto((Self.Position().z == 11), "AmDown", "EnterResp")

	elseif (labelName == "BuySpears") then
			--------------------------------- TODO -------------------------
		Walker.Stop()
		Self.SayToNpc({"hi", "trade"}, 100)
		-- Buy spears, make sure Self.ItemCount returns items in hands.
		while (Self.ItemCount(AmmoID) < BuyAmmo) do
			Self.ShopBuyItemsUpTo(AmmoID, BuyAmmo)
			wait(500,800)
		end
		Walker.Start()

	elseif (labelName == "ResetBps") then
		-- Reset Backpacks
		Walker.Stop()
		Self.CloseContainers()
		Self.OpenMainBackpack(true):OpenChildren({LootBP, true}, {GoldBP, true})
		Container.GetFirst():Minimize()
		Walker.Start()

	elseif (labelName == "OpenNorth") then
		Walker.Stop()
		Self.UseItemFromGround(Self.Position().x, Self.Position().y - 1, Self.Position().z)
		Walker.Start()

	elseif (labelName == "OpenSouth") then
		Walker.Stop()
		Self.UseItemFromGround(Self.Position().x, Self.Position().y + 1, Self.Position().z)
		Walker.Start()

	elseif (labelName == "MiddleSpawn") then
		Walker.Stop()
		Walker.ConditionalGoto(HuntMiddle, "MiddleGo", "MiddleDone")
		Walker.Start()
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
