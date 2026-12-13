---------------------------------------------
----------------- CONFIG --------------------
---------------------------------------------

local function fileExists(name)
	local f = io.open(name)
	if not f then
		return false
	end
	f:close()
	return true
end


local configText = [[
-- Do you want to measure exp and profit per stamina hour or per real hour?
measurePerStamina = false

-- Accurate market prices are necessary for correct profits calculations.
-- Some examples have been provided to demonstrate the format, but you should probably edit them to fit your world.
MarketPrices = {
	["sword ring"] = 100,
	["great health potion"] = 80,
	["life ring"] = 500,
    ["spider silk"] = 1500,
	["medicine pouch"] = 200
}]]
local configName = "../Configs/CONFIG - ZayatHUD.ini"

local MarketPrices = {
	["sword ring"] = 100,
	["great health potion"] = 80,
	["life ring"] = 500,
    ["spider silk"] = 2000,
	["medicine pouch"] = 200,
	["cluster of solace"] = 20000,
	["broken dream"] = 5000,
	["crystal coin"] = 0,
	["gold coin"] = 0,
	["vexclaw talon"] = 250000,
	["some grimeleech wings"] = 500000
}

if not fileExists(configName) then
	local f = io.open(configName, "w+")
	if f then
		f:write(configText)
		f:close()
		local noConfigMsg = "This is the first time you're using this HUD. A config file has been created for you, use it to change market prices of items that you won't sell to npcs."
		print(noConfigMsg)
	end

end

dofile(configName)

---------------------------------------------
-------------- END OF CONFIG ----------------
---------------------------------------------

do -- Item data
	WornSoftID = 6530
	ActiveSoftID = 3549
	SoftID = 6529
	
	Durations = {
		[Item.GetID("Sword Ring")] = 30 * 60,
		[Item.GetID("Club Ring")] = 30 * 60,
		[Item.GetID("Axe Ring")] = 30 * 60,
		[Item.GetID("Energy Ring")] = 10 * 60,
		[Item.GetID("Stealth Ring")] = 10 * 60,
		[Item.GetID("Life Ring")] = 20 * 60,
		[Item.GetID("Ring of Healing")] = 7.5 * 60,
		[Item.GetID("Prismatic Ring")] = 60 * 60,
		[Item.GetID("Time Ring")] = 10 * 60,
	}

	-- If we loot one of these items something fishy is going on, so invalidate the whole count.
	InvalidationItems = {
		Item.GetID("shovel"),
		Item.GetID("light shovel"),
		Item.GetID("rope"),
		Item.GetID("elvenhair rope"),
		Item.GetID("fishing rod"),
		SoftID,
	}

	Supplies = {
		-- Arrows
		[Item.GetID("arrow")] = true,
		[Item.GetID("burst arrow")] = true,
		[Item.GetID("crystalline arrow")] = true,
		[Item.GetID("earth arrow")] = true,
		[Item.GetID("envenomed arrow")] = true,
		[Item.GetID("flaming arrow")] = true,
		[Item.GetID("flash arrow")] = true,
		[Item.GetID("onyx arrow")] = true,
		[Item.GetID("poison arrow")] = true,
		[Item.GetID("shiver arrow")] = true,
		[Item.GetID("simple arrow")] = true,
		[Item.GetID("sniper arrow")] = true,
		[Item.GetID("tarsal arrow")] = true,

		-- Bolts
		[Item.GetID("bolt")] = true,
		[Item.GetID("drill bolt")] = true,
		[Item.GetID("infernal bolt")] = true,
		[Item.GetID("piercing bolt")] = true,
		[Item.GetID("power bolt")] = true,
		[Item.GetID("prismatic bolt")] = true,
		[Item.GetID("vortex bolt")] = true,

		-- Throwing weapons
		[Item.GetID("enchanted spear")] = true,
		[Item.GetID("glooth spear")] = true,
		[Item.GetID("hunting spear")] = true,
		[Item.GetID("mean paladin spear")] = true,
		[Item.GetID("royal spear")] = true,
		[Item.GetID("spear")] = true,
		[Item.GetID("assassin star")] = true,
		[Item.GetID("snowball")] = true,
		[Item.GetID("small stone")] = true,
		[Item.GetID("throwing knife")] = true,
		[Item.GetID("throwing star")] = true,
		[Item.GetID("viper star")] = true,

		-- Amulets
		[Item.GetID("gill necklace")] = true,
		[Item.GetID("prismatic necklace")] = true,
		[Item.GetID("protection amulet")] = true,

		-- Misc
		[Item.GetID("scarab coin")] = true,
	}

	PassiveID = {[ActiveSoftID] = SoftID, [WornSoftID] = SoftID}
	for passive, _ in pairs(Durations) do
		PassiveID[Item.GetRingActiveID(passive)] = passive
	end
	
	function IsRing(item)
		return Durations[item]
	end
	
	function IsSupply(item)
		local name = Item.GetName(item):lower()
		return Supplies[item] or name:match("rune") or name:match("mana") or name:match("health") or name:match("spirit potion")
	end

	function GetCost(id)
		return Item.GetCost(id)
	end
	
	function GetValue(id)
		return MarketPrices[Item.GetName(id)] or (IsSupply(id) and Item.GetCost(id)) or Item.GetValue(id)
	end
end

do -- Actual HUD
	local Hudx = 50
	local HudY = 30

	local function Hudy(inc)
		local t = HudY
		if inc then
			HudY = HudY + 15
		end
		return t
	end

	local headerColor = {r=240, g=240, b=240}
	local descColor   = {r=200, g=200, b=200}
	local textColor   = {r=150, g=150, b=150}
	
	local StartTime = os.time()
	local StartExp = Self.Experience()
	local ElapsedTime = 0
	local OldStamina = Self.Stamina()
	local ElapsedStamina = 0
	local TimeStep = 1
	local Balance = "?"
	local Wasted = 0
	local Looted = 0
		
	local function FixTime(TotalSeconds)
		local seconds = math.floor(TotalSeconds % 60)
		local minutes = math.floor(TotalSeconds/60 % 60)
		local hours = math.floor(TotalSeconds/3600)
		return string.format("%02.f", hours)..":"..string.format("%02.f", minutes)..":"..string.format("%02.f", seconds)
	end

	----------------------------------------------
	
	local function UpdatePing()
		Ping:SetText(Self.Ping() .. " ms")
	end
	
	----------------------------------------------
	
	local function UpdateLevel()
		Level:SetText(tostring(Self.Level()))
	end

	----------------------------------------------
	
	local function UpdateStamina()
		local stamina = Self.Stamina()
		local diff = OldStamina - stamina
		OldStamina = stamina
		ElapsedStamina = ElapsedStamina + diff
		local staminaH = math.floor(stamina/60)
		local staminaM = stamina % 60
		Stamina:SetText(staminaH..":".. string.format("%02.f", staminaM))
	end

	----------------------------------------------
	
	local function UpdateSessionLength()
		local OldTime = ElapsedTime
		ElapsedTime = os.difftime(os.time(), StartTime)
		TimeStep = ElapsedTime - OldTime
		SessionLen:SetText(FixTime(ElapsedTime))
	end

	----------------------------------------------
	local function getTimeMeasure()
		if measurePerStamina then
			return " k/sh", math.max(ElapsedStamina, 1) *60
		else
			return " k/h", math.max(ElapsedTime, 1)
		end
	end
	
	----------------------------------------------
	local function expForLevel(x)
		return 50/3*(x*x*x - 6*x*x + 17*x - 12)
	end

	local function UpdateExp()
		local suffix, elapsed = getTimeMeasure()
		SExp:SetText(math.floor((Self.Experience() - StartExp)/elapsed * 36)/10 .. suffix)
	end

	----------------------------------------------

	local function UpdateTimeToLevel()
		local nextLevelExp = expForLevel(Self.Level() + 1)
		local missingExp = nextLevelExp - Self.Experience()
		local expRate = (Self.Experience() - StartExp) / math.max(ElapsedTime, 1)
		if expRate == 0 then
			LvlTime:SetText("--")
		else
			local sToLevel = math.ceil(missingExp/expRate)
			local mToLevel = math.ceil(sToLevel/60)
			local hToLevel = math.floor(sToLevel/3600)
			LvlTime:SetText(string.format("%02.f:%02.f", hToLevel, mToLevel % 60))
		end
	end

	----------------------------------------------
	
	NpcMessageProxy.OnReceive("Gets Bank Balance", function(proxy, npcName, message)
		local balance = string.match(message, "Your account balance is (.+) gold.")
		if balance then
			Balance:SetText(balance)
		end
	end)
	
	----------------------------------------------
	
	local OldCounts = {}
	local NewCounts = {}

	local function IgnoreItem(id)
		return id == 0 or table.find({283, 284, 285}, id) or Item.isContainer(id)
	end
	
	local CorpseNames = {"the", "demonic", "dead", "slain", "dissolved", "remains", "elemental", "split"}
	local function IsCorpse(cont)
		if Item.isCorpse(cont:ID()) then return true end
		local name = cont:Name():lower()
		for _, CPartName in ipairs(CorpseNames) do
			if name:find(CPartName) then
				return true
			end
		end
		return false
	end
	
	local function CountItems()
		NewCounts = {}
		
		veryUnsafeFunctionEnterCriticalMode()
		
		-- Count equipped
		local slots = {Self.Head, Self.Armor, Self.Legs, Self.Amulet, Self.Feet, Self.Ring, Self.Weapon, Self.Shield, Self.Ammo}
        for i = 1, #slots do
            local slot = slots[i]()
			
			if not IgnoreItem(slot.id) then
				NewCounts[slot.id] = (NewCounts[slot.id] or 0) +  math.max(slot.count, 1)
			end
        end
		
		-- Count in backpacks
		for i = 0, 16 do
			local cont = Container(i)
			if cont:isOpen() and not IsCorpse(cont) and cont:Name() ~= "Browse Field" then
				for spot = 0, cont:ItemCount() - 1 do
					local item = cont:GetItemData(spot)
					if not IgnoreItem(item.id) then
						NewCounts[item.id] = (NewCounts[item.id] or 0) + item.count
					end
				end
			end
		end

		veryUnsafeFunctionExitCriticalMode()
		
		-- Handle changing ring and feet ids
		for activeID, passiveID in pairs(PassiveID) do
			NewCounts[passiveID] = (NewCounts[passiveID] or 0) + (NewCounts[activeID] or 0)
			NewCounts[activeID] = nil
		end
		-- Handle worn soft boots
		NewCounts[SoftID] = (NewCounts[SoftID] or 0) + (NewCounts[WornSoftID] or 0)
	end
	
	local function GetCountDifference()
		local diff = {}
		OldCounts = NewCounts
		CountItems()
		
		for id, count in pairs(NewCounts) do
			diff[id] = count
		end
		
		for id, count in pairs(OldCounts) do
			diff[id] = (diff[id] or 0) - count
		end
		
		for id, count in pairs(diff) do
			if diff[id] == 0 then 
				diff[id] = nil 
			end
		end
		
		return diff
	end

	local LootedHUDs = {}
	local WastedHUDs = {}
	

	local NewlyLooted = 0
	local NewlyWasted = 0
	
	local function MoveHUDs()
		if NewlyLooted > 0 then
			WastedHeader.posy = WastedHeader.posy + 15 * (NewlyLooted)
			WastedHeader.hud:SetPosition(Hudx + 80, WastedHeader.posy + 5)
			
			TotalWasted.posy = TotalWasted.posy + 15 * (NewlyLooted)
			TotalWasted.hud:SetPosition(Hudx + 80, TotalWasted.posy+15) 
			
			TotalWastedTitle.posy = TotalWasted.posy + 15 * (NewlyLooted)
			TotalWastedTitle.hud:SetPosition(Hudx, TotalWasted.posy+15)
			
			for id, hud in pairs(WastedHUDs) do
				hud.posy = hud.posy + 15 * (NewlyLooted)
				hud.name:SetPosition(Hudx, hud.posy)
				hud.img:SetPosition(Hudx-25, hud.posy-5)
				hud.hud:SetPosition(Hudx+145, hud.posy)
			end
		end
	end

	local function AddLoot(id, new)
		local newVal = new * GetValue(id)
		Looted = Looted + newVal

		local hud = LootedHUDs[id]
		if hud then
			hud.count = hud.count + new
			hud.hud:SetText(hud.count .." (".. GetValue(id) * hud.count .." gp)")
		else
			local hud = {}
			hud.count = new
			NewlyLooted = NewlyLooted + 1
			hud.posy = TotalLoot.posy
			hud.img = HUD.New(Hudx-25, hud.posy-5, id, textColor.r, textColor.g, textColor.b)
			hud.img:SetItemSize(10)
			hud.name = HUD.New(Hudx, hud.posy, Item.GetName(id), descColor.r, descColor.g, descColor.b)
			hud.hud = HUD.New(Hudx+145, hud.posy, new .." (".. newVal .." gp)", textColor.r, textColor.g, textColor.b)
			LootedHUDs[id] = hud
			
			TotalLoot.posy = TotalLoot.posy + 15
			TotalLoot.hud:SetPosition(Hudx + 80, TotalLoot.posy + 15)
			TotalLootTitle.hud:SetPosition(Hudx, TotalLoot.posy + 15)
		end
	end

	local function AddWaste(id, new)
		local newCost = new * GetCost(id)
		Wasted = Wasted + newCost
		
		local hud = WastedHUDs[id]
		if hud then
			hud.count = hud.count + new
			hud.hud:SetText(hud.count .." (".. GetCost(id) * hud.count .." gp)")
		else
			local hud = {}
			hud.count = new
			NewlyWasted = NewlyWasted + 1
			hud.posy = TotalWasted.posy
			hud.img = HUD.New(Hudx-25, hud.posy-5, id, textColor.r, textColor.g, textColor.b)
			hud.img:SetItemSize(10)
			hud.name = HUD.New(Hudx, hud.posy, Item.GetName(id), descColor.r, descColor.g, descColor.b)
			hud.hud = HUD.New(Hudx+145, hud.posy, new .." (".. newCost .." gp)", textColor.r, textColor.g, textColor.b)
			WastedHUDs[id] = hud
			
			TotalWasted.posy = TotalWasted.posy + 15
			TotalWasted.hud:SetPosition(Hudx + 80, TotalWasted.posy + 20)
			TotalWastedTitle.hud:SetPosition(Hudx, TotalWasted.posy + 20)
		end
	end
	
	local function IdOnScreen(ids)
		local myPos = Self.Position()
		for dx = -7, 7 do
			for dy = -5, 5 do
				local pos = {x = myPos.x + dx, y = myPos.y + dy, z = myPos.z}
				if table.find(ids, Map.GetTopUseItem(pos.x, pos.y, pos.z).id) then
					return true
				end
			end
		end
		return false
	end	
	
	local function TrainerOnScreen()
		return IdOnScreen({16201, 16198, 16202, 16199, 16200})
	end
	
	local function DepotOnScreen()
		return IdOnScreen({3497, 3498, 3499, 3500})
	end
	
	local function HasCloseNPC()
		for _, c in Creature.iNpcs() do
			if c:isOnScreen() then
				return true
			end
		end
		return false
	end
	
	local lastTalkedToNPC = 0
	NpcMessageProxy:OnReceive("Spoke With NPC Detector", function(_)
		lastTalkedToNPC = os.time()
	end)

	local LastResetTime = 0
	Signal.OnReceive("Reset", function(_, _)
	   LastResetTime = os.time()
	end)


	local function IsResetting()
		return os.difftime(os.time(), LastResetTime) < 10
	end
	
	local function IsRefilling()
		return (XenoBot.IsInRealTibia() and HasCloseNPC()) or os.difftime(os.time(), lastTalkedToNPC) < 10 or DepotOnScreen() or TrainerOnScreen() or IsResetting()
	end	
	
	local function UpdateRing()
		local PassiveRing = PassiveID[Self.Ring().id]
		if PassiveRing then
			local id = PassiveRing
			local hud = WastedHUDs[id]
			
			if not hud then
				NewlyWasted = NewlyWasted + 1
				hud = {}
				hud.time = 0
				hud.posy = TotalWasted.posy
				hud.img = HUD.New(Hudx-25, hud.posy-5, id, textColor.r, textColor.g, textColor.b)
				hud.img:SetItemSize(10)
				hud.name = HUD.New(Hudx, hud.posy, Item.GetName(id), descColor.r, descColor.g, descColor.b)
				hud.hud = HUD.New(Hudx+145, hud.posy, "00:00:00" .." (".. 0 .." gp)", textColor.r, textColor.g, textColor.b)
				WastedHUDs[id] = hud
				TotalWasted.posy = TotalWasted.posy + 15
				TotalWasted.hud:SetPosition(Hudx + 80, TotalWasted.posy + 20)
				TotalWastedTitle.hud:SetPosition(Hudx, TotalWasted.posy + 20)		
			end
			hud.time = hud.time + TimeStep
			local factor = GetValue(id) / Durations[id]
			local cost = math.floor(hud.time * factor)
			Wasted = Wasted + TimeStep * factor
			hud.hud:SetText(FixTime(hud.time).." (".. cost .." gp)")
		end
	end
	
	local function UpdateSoftBoots()
		if Self.Feet().id == ActiveSoftID then
			local SoftHUD = WastedHUDs[ActiveSoftID]
			
			if not SoftHUD then
				NewlyWasted = NewlyWasted + 1
				SoftHUD = {}
				SoftHUD.time = 0
				SoftHUD.posy = TotalWasted.posy
				SoftHUD.img = HUD.New(Hudx-25, SoftHUD.posy-5, ActiveSoftID, textColor.r, textColor.g, textColor.b)
				SoftHUD.img:SetItemSize(10)
				SoftHUD.name = HUD.New(Hudx, SoftHUD.posy, "Soft Boots", descColor.r, descColor.g, descColor.b)
				SoftHUD.hud = HUD.New(Hudx+145, SoftHUD.posy, "00:00:00" .." (".. 0 .." gp)", textColor.r, textColor.g, textColor.b)
				WastedHUDs[ActiveSoftID] = SoftHUD
				TotalWasted.posy = TotalWasted.posy + 15
				TotalWasted.hud:SetPosition(Hudx + 80, TotalWasted.posy + 20)
				TotalWastedTitle.hud:SetPosition(Hudx, TotalWasted.posy + 20)
			end
			
			SoftHUD.time = SoftHUD.time + TimeStep
			local cost = math.floor(SoftHUD.time * 0.694444)
			Wasted = Wasted + TimeStep * 0.694444
			SoftHUD.hud:SetText(FixTime(SoftHUD.time).." (".. cost .." gp)")			
		end
	end
	
	local function ChangeIsWithinLimits(id, change)
		if id == Item.GetID("gold coin") then
			return change < 300
		elseif Item.isStackable(id) then
			return change < 10
		else
			return change < 3
		end
	end
	
	local totalNewItemLimit = (Self.Level() < 100 and 5 or (Self.Level() < 200 and 7 or 9))
	local function ValidateDiff(diff, new)
		local totalNewCount = 0
		-- If we discovered too many of any one item we invalidate the diff
		for id, count in pairs(diff) do
			if (count > 0 and not ChangeIsWithinLimits(id, count)) or 
			   (count < 0 and IsSupply(id) and not ChangeIsWithinLimits(id, -1*count)) or 
			   (count < 0 and not IsSupply(id) and new[id] and not ChangeIsWithinLimits(id, new[id])) then
				return false
			end
			if count > 0 then
				totalNewCount = totalNewCount + (Item.isStackable(id) and 1 or count)
			elseif count < 0 and not IsSupply(id) then
				totalNewCount = totalNewCount + (Item.isStackable(id) and 1 or new[id] or 0)
			end
		end
		-- If we discovered too many new items in total we invalidate the diff
		if totalNewCount > totalNewItemLimit then
			return false
		end
		-- If we discovered a new tool we invalidate the diff
		for _, id in ipairs(InvalidationItems) do
			local change = diff[id]
			if change and change ~= 0 then
				return false
			end
		end
		return true
	end
	
	local function UpdateProfit()
		NewlyLooted = 0
		NewlyWasted = 0
		local diff = GetCountDifference()
		
		if not IsRefilling() and ValidateDiff(diff, NewCounts) then
			for id, count in pairs(diff) do
				if count > 0 then
					AddLoot(id, count)
				elseif count < 0 and IsSupply(id) then
					AddWaste(id, 0-count)
				elseif count < 0 and NewCounts[id] and NewCounts[id] > 0 and not IsRing(id) then
					AddLoot(id, NewCounts[id])
				end
			end
			
			TotalLoot.hud:SetText(Looted .. " gp")
			TotalWasted.hud:SetText(math.floor(Wasted) .. " gp")

			local suffix, elapsed = getTimeMeasure()
			SProfit:SetText(math.floor((Looted - Wasted)/elapsed * 36)/10 .. suffix)
		end
		
		UpdateSoftBoots()
		UpdateRing()
		MoveHUDs()
	end
	
	----------------------------------------------
	
	local function UpdateHUD()
		UpdatePing()
		UpdateLevel()
		UpdateStamina()
		UpdateSessionLength()
		UpdateExp()
		UpdateTimeToLevel()
		UpdateProfit()
	end
	
	----------------------------------------------

	function InitHUD()
		
		-- Header
		HUD.New(Hudx + 60, Hudy(true), "ZayatHUD", headerColor.r, headerColor.g, headerColor.b)
		
		-- Ping
		HUD.New(Hudx, Hudy(false), "Ping: ", descColor.r, descColor.g, descColor.b)
		Ping = HUD.New(Hudx + 145, Hudy(true), "", textColor.r, textColor.g, textColor.b)
		
		-- Level
		HUD.New(Hudx, Hudy(false), "Level: ", descColor.r, descColor.g, descColor.b)
		Level = HUD.New(Hudx + 145, Hudy(true), "", textColor.r, textColor.g, textColor.b)
		
		-- Stamina
		HUD.New(Hudx, Hudy(false), "Stamina: ", descColor.r, descColor.g, descColor.b)
		Stamina = HUD.New(Hudx + 145, Hudy(true), "", textColor.r, textColor.g, textColor.b)
		
		-- SessionLength
		HUD.New(Hudx, Hudy(false), "Session Length: ", descColor.r, descColor.g, descColor.b)
		SessionLen = HUD.New(Hudx + 145, Hudy(true), "", textColor.r, textColor.g, textColor.b)
		
		-- Balance
		HUD.New(Hudx, Hudy(false), "Balance: ", descColor.r, descColor.g, descColor.b)
		Balance = HUD.New(Hudx + 145, Hudy(true), "?", textColor.r, textColor.g, textColor.b)
		Hudy(true)
		
		-- Exp/h	
		HUD.New(Hudx, Hudy(false), "Exp: ", descColor.r, descColor.g, descColor.b)
		SExp = HUD.New(Hudx + 145, Hudy(true), "", textColor.r, textColor.g, textColor.b)

		-- Time to level
		HUD.New(Hudx, Hudy(false), "Time to level: ", descColor.r, descColor.g, descColor.b)
		LvlTime = HUD.New(Hudx + 145, Hudy(true), "", textColor.r, textColor.g, textColor.b)

		-- Profit
		HUD.New(Hudx, Hudy(false), "Profit: ", descColor.r, descColor.g, descColor.b)
		SProfit = HUD.New(Hudx + 145, Hudy(true), "0 k/sh", textColor.r, textColor.g, textColor.b)
		
		-- Counts
		Hudy(true)
		LootHeader = {hud = HUD.New(Hudx+80, Hudy(false) + 5, "LOOT ",headerColor.r, headerColor.g, headerColor.b), posy =  Hudy(false)}
		Hudy(true)
		
		Hudy(true)
		TotalLootTitle = {hud = HUD.New(Hudx, Hudy(false), "Looted: ", descColor.r, descColor.g, descColor.b), posy =  Hudy(false)}
		TotalLoot =      {hud = HUD.New(Hudx+80, Hudy(false), "0 gp", descColor.r, descColor.g, descColor.b), posy =  Hudy(false)}
		Hudy(true)
		
		Hudy(true)
		WastedHeader = {hud = HUD.New(Hudx+80, Hudy(false) + 5, "WASTE ",headerColor.r, headerColor.g, headerColor.b), posy =  Hudy(false)}
		Hudy(true)
		
		Hudy(true)
		TotalWastedTitle = {hud = HUD.New(Hudx, Hudy(false), "Wasted: ", descColor.r, descColor.g, descColor.b), posy =  Hudy(false)}
		TotalWasted =      {hud = HUD.New(Hudx+80, Hudy(false), "0 gp", descColor.r, descColor.g, descColor.b), posy =  Hudy(false)}
		Hudy(true)
		
		CountItems()
	end

	InitHUD()
	Module("HUD", function(update)
		UpdateHUD()
		update:Delay(990)
	end)
end
