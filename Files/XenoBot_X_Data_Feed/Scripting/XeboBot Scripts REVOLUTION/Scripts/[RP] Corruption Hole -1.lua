--[[
Corruption Hole

Stusse's XENO SCRIPTS

Script Made by Stusse

Last update: 

CHANGELOG:
- v.3.00            - XenoBot 3.00 Compatible, no external libraries.
-                   -
--]]

------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------

----------------------            >>     S E T T I N G S     <<          -----------------------------------------------------------------------

------------------------------------------------------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------------------------------------------------------

------------------>>         REFILL SETTINGS            <<-------------------------
	
	local ManaPotID = 237
	local MinMana = 100 		--- How many mana potions until you leave the hunt?
	local MaxMana = 450 		--- How many mana potions you begin the hunt with?

	local MinHealth = 10 		--- How many health potions until you leave the hunt?
	local MaxHealth = 30 		--- How many health potions you begin the hunt with?

	local GoldBP = 8860		 	--- Item ID of your gold backpack.
	local MinCap = 100 			--- If less then script will exit spawn.
	local HideEquipment = true	--- Do you want to minimize your equipment?

	local AmmoID = 15793		--- What ammunition are you using?
	local MinAmmo = 200			--- How much ammunition until you leave hunt?
	local MaxAmmo = 1500		--- How much ammunition do you begin the hunt with?
	local AmmoPrice = 20		--- What is the price of your selected ammunition?
	
	
------------------>>         OTHER SETTINGS            <<-------------------------
	local SellItems = false 	--- Do you want to sell your Zao rares?
	local Shortcut = true 		--- Have you completed Mortal Kombat? (Mission 10)
	local Softboots = true 		--- Do you use softboots?
	local LogoutStamina = true 	--- Do you want to logout at 16 hours? (Inside the depot)
	local Ghastly = true		--- Do you want to go Ghastly Dragons?
	local HardcorePart = true 	--- Do you want to go hardcore area?
		

------------------------------------------------------------------------------------------------------------------------------------------------
-->>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>>
-->>>>                   END  OF SETTINGS  --
-->>>>                   DONT CHANGE BELOW --
--<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<<
------------------------------------------------------------------------------------------------------------------------------------------------

local info = [[
Script by SDS Xeno Scripts
Corruption Hole -1 RP
Made by Stusse]]
print(info) 
wait(1000)


registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

function onWalkerSelectLabel(labelName)
    if (labelName == "Checker") then
		if (Self.Cap() < MinCap) or (Self.ItemCount(ManaPotID) < MinMana) or (Self.ItemCount(AmmoID) < MinAmmo) then
			Walker.Goto("Leave")
		else
			Walker.Goto("KeepHunting")
		end	
		
	elseif (labelName == "CheckGhastly") then
		if (Ghastly) then
			Walker.Goto("GoGhastly")
			print("Going Ghastlys")
		else
			Walker.Goto("NoGhastly")
			print("Skipping Ghastlys")
		end
		
	elseif (labelName == "CheckHardcore") then
		if (HardcorePart) then
			Walker.Goto("GoHardcore")
		else
			Walker.Goto("NoHardcore")
		end	
		
	elseif (labelName == "LoadExtra") then
		Walker.Stop()
		wait(100,200)
		loadSettings("[RP] Corruption Hole -1 Extra", "Targeting")
		wait(400,700)
		Walker.Start()
		
	elseif (labelName == "LoadNormal") then
		Walker.Stop()
		wait(100,200)
		loadSettings("[RP] Corruption Hole -1", "Targeting")
		wait(400,700)
		Walker.Start()
		
	elseif (labelName == "CheckSupplies") then
		if ((Self.ItemCount(ManaPotID)) < (WantedMPS/2)) or ((Self.ItemCount(BoltID) < (Wantedbolts/2))) then
				Cavebot.Stop()
			end			
			
	elseif (labelName == "deposit") then
		Walker.Stop()
		Self.ReachDepot()
        Self.DepositItems(6499, 10449, 10409, 11673, 10310, 5881, 10410, 7643, 3028, 3032, 10450, 239, 5876, 238, 10408, 5944)
        Self.DepositItems({10385, 1}, {10323, 1}, {10390, 1}, {10387, 1}, {10384, 1}, {10438, 1}, {10388, 1}, {10451, 1}, {10392, 1}, {10386, 1})
		Self.DepositItems({812, 2}, {3428, 2}, {813, 2})
		if (LogoutStamina) and (Self.Stamina() < 960) then
			Walker.Stop()
		else
			Walker.Start()
		end
		
	elseif (labelName == "checker") then
		Walker.ConditionalGoto((Self.ItemCount(237) <= MinMana) or (Self.Cap() < MinCap) or (Self.ItemCount(AmmoID) <= MinAmmo) or (Self.ItemCount(7642) <= MinHealth) or ((LogoutStamina) and (Self.Stamina() < 840)), "Leave", "KeepHunting")
		
	elseif (labelName == "checkshortcut") then
		Walker.ConditionalGoto((Shortcut), "shortcut", "noshortcut")
	
	elseif (labelName == "CheckVillage") then
		Walker.ConditionalGoto((Village) and (Self.ItemCount(237) > MinMana) and (Self.Cap() > MinCap) and (Self.ItemCount(7642) > MinHealth) and (Self.ItemCount(AmmoID) > MinAmmo), "Village", "NoVillage")
			
	elseif (labelName == "CheckSB")then
		if (Softboots == true) and (Self.ItemCount(6530) > 0) then
			gotoLabel("RefillSB")
		else
			gotoLabel("NoSofts")
		end	
		
	elseif (labelName == "checkstuff") then
		local ESTMana = (MaxMana - 20)
		local ESTAmmo = (MaxAmmo - 100)
		Walker.ConditionalGoto((Self.ItemCount(237) < ESTMana) or (Self.ItemCount(7642) < MaxHealth) or (Self.ItemCount(AmmoID) < ESTAmmo), "Resupply", "ToHunt")
		
	elseif (labelName == "bank") then
		local withdrawManas = math.max(MaxMana - Self.ItemCount(237), 0)*80
		local withdrawHealths = math.max(MaxHealth - Self.ItemCount(7642), 0)*190
		local withdrawAmmo = math.max(MaxAmmo - Self.ItemCount(AmmoID), 0)*AmmoPrice
		local withdrawSoftboots = math.max(Self.ItemCount(6530), 0)*11000
		local totalmoneyneeded = (withdrawManas + withdrawHealths + withdrawAmmo + withdrawSoftboots)
		local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
		Walker.Stop()
		Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
		if (totalmoneyneeded > 0) then
			Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
		end  
		wait(2000)
		Walker.Start()
		
	elseif (labelName == "potions") then
		Walker.Stop()
		if (Self.ItemCount(237) < MaxMana) or (Self.ItemCount(7642) < MaxHealth) then
			Self.SayToNpc({"hi", "flasks", "yes", "yes", "yes", "yes", "yes", "yes", "trade"}, 65)
			wait(2000)
			if (Self.ItemCount(237) < MaxMana) then
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
				BuyItems(237, MaxMana)
				wait(500)
			end
			if (Self.ItemCount(7642) < MaxHealth) then
				BuyItems(7642, MaxHealth)
				wait(500)
			end
			wait(200, 500)
		end
		Walker.Start()

	elseif (labelName == "buyammo") then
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
		
	elseif (labelName == "NoSofts") then
		print([[Back to PG]])
		
	elseif (labelName == "LootingOff") then
		Looter.Stop()
		
	elseif (labelName == "LootingOn") then
		Looter.Start()
		
	elseif (labelName == "CheckSell") then
		if (SellItems == true) then
			gotoLabel("Selldoor")
		else
			gotoLabel("NoSell")
		end
		
	elseif (labelName == "SellItems") then
		if (SellItems) then
			Walker.Stop()
			Self.SayToNpc({"Hi", "Trade"}, 65)
			wait(1500)
			Self.ShopSellAllItems(10385)
			wait(1000)
			Self.ShopSellAllItems(10323)
			wait(1000)
			Self.ShopSellAllItems(10390)
			wait(1000)
			Self.ShopSellAllItems(10387)
			wait(1000)
			Self.ShopSellAllItems(10384)
			wait(1000)
			Self.ShopSellAllItems(10388)
			wait(1000)
			Self.ShopSellAllItems(10386)
			wait(1000)
			Walker.Start()
		end	

	elseif (labelName == "resetbp") then
		Walker.Stop()
		Container.Close(GoldBP)
		wait(1000)		
		Container.GetFirst():OpenChildren(GoldBP)
		wait(1000)
		Container.GetByName(GoldBP):Minimize()
		if (HideEquipment) then
			Client.HideEquipment()
			wait(1000)
		end
		Walker.Start()	
	end
end	

-----------------------------------------------------------------------------------------------------------------------------------------------

--------------------------------------------------------F U N C T I O N S----------------------------------------------------------------------

-----------------------------------------------------------------------------------------------------------------------------------------------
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