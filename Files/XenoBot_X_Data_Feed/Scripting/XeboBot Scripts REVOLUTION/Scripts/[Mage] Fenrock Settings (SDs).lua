local DefaultBoots = 3079 -- Your Boots ID, Draken Boots ID is 4033, Boots of Haste ID is 3079
local ManaToEquip = 90 -- Mana Amount to equip or unequip Soft Boots in percentage
local ManaBP = "Blue Backpack"
local SDID = 3155
local ManaID = 238
local Cap_To_Start_Dropping_flasks = 200
local CapToStartDroppingGold = 110
local EnergyRing = true -- Do you want to equip energy rings while in danger?
local config = {
    monsterLimit = 4,
    monsterList = {"Dragon Lord"},
    EnergyRingID = 3051, --- Energy Ring
    SecondRingID = 3052, --- Used Energy Ring
    TrashRingID = 3004 --- Wedding Ring
}

    --!!!!!!!!!!!!!!!!!!!!!!!
    --!!!DO NOT EDIT BELOW!!!
    --!!!!!!!!!!!!!!!!!!!!!!!

function equipSoftBoots()
    local BOOTS1ID = 6529 -- Soft Boots ID
    local SOFTSINUSE = 3549 -- softs being in use    
    local Backpack = Container.GetFirst()
    if (Self.Feet().id == 6530) then
        for Spot = 0, Backpack:ItemCount() do
            local Boots = Backpack:GetItemData(Spot)
            if (Boots.id == DefaultBoots) then
                Backpack:MoveItemToEquipment(Spot, "feet")
            end
        end
    elseif (math.floor((Self.Mana() / Self.MaxMana()) * 100)) < ManaToEquip and (Self.Feet().id ~= SOFTSINUSE) then
        for Spot = 0, Backpack:ItemCount() do
            local Boots = Backpack:GetItemData(Spot)
            if (Boots.id == BOOTS1ID) then
                Backpack:MoveItemToEquipment(Spot, "feet")
            end
        end
    elseif (math.floor((Self.Mana() / Self.MaxMana()) * 100)) > ManaToEquip and (Self.Feet().id ~= DefaultBoots) then
        for Spot = 0, Backpack:ItemCount() do
            local Boots = Backpack:GetItemData(Spot)
            if (Boots.id == DefaultBoots) then
                Backpack:MoveItemToEquipment(Spot, "feet")
            end
        end
    end
end

function dropItem(id, cnt) 
	local cont = Container.GetFirst() 
		while (cont:isOpen()) do 
			for spot = 0, cont:ItemCount() do 
	local item = cont:GetItemData(spot) 
		if (item.id == id and item.count >= cnt and Self.Cap() < Cap_To_Start_Dropping_flasks) then 
			cont:MoveItemToGround(spot, Self.Position().x, Self.Position().y, Self.Position().z) 
			wait(1000)
			return true 
		end 
	end 
			cont = cont:GetNext() 
		end 
	return false 
end

function getMonsterCount()
    local count = 0
    for i = CREATURES_LOW, CREATURES_HIGH do
        local creature = Creature.GetFromIndex(i)
        if (creature:isValid()) and creature:ID() ~= Self.ID() then
            if (creature:isOnScreen() and creature:isVisible() and creature:isAlive()) then
                local name = creature:Name()
                if(table.find(config.monsterList, name, true))then
                    count = count + 1
                end
            end
        end
    end
    return count
end

function equipEnergyRing()
    local curRing = Self.Ring().id
    local eneRing = getActiveRingID(config.EnergyRingID)
    local secRing = getActiveRingID(config.SecondRingID)
    if (EnergyRing) and (getMonsterCount() >= config.monsterLimit and curRing ~= eneRing) then
        Self.Equip(config.EnergyRingID, "ring")
    elseif (EnergyRing) and (getMonsterCount() < config.monsterLimit) then
        if ((Self.ItemCount(config.SecondRingID) > 0 or Self.ItemCount(secRing) > 0) and curRing ~= secRing) then
            Self.Equip(config.SecondRingID, "ring")
        elseif ((Self.ItemCount(config.SecondRingID) < 1 and Self.ItemCount(secRing) < 1) and curRing ~= TrashRingID) then
            Self.Equip(config.TrashRingID, "ring")
        end
    end
    sleep(400)
end

function dropGold(id, cnt)
	local cont = Container.GetFirst()
		while (cont:isOpen()) do
			for spot = 0, cont:ItemCount() do
	local item = cont:GetItemData(spot)
		if (item.id == id and item.count >= cnt and Self.Cap() < CapToStartDroppingGold) then
			cont:MoveItemToGround(spot, Self.Position().x, Self.Position().y, Self.Position().z)
			wait(1000)
			return true
		end
	end
			cont = cont:GetNext()
		end
	return false 
end

function DoTheManaDance()
 	if Self.ItemCount(ManaID) >= 1 then
				local MainBp = Container.GetFirst()
				local DestinationBp = Container.GetByName(ManaBP)
				for spot = 0, MainBp:ItemCount() do
					local item = MainBp:GetItemData(spot) 				
						if (item.id == ManaID) then
						MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
						wait(200)
						break					
						end
				end	
	end
end

function SDDance()
 	if Self.ItemCount(SDID) >= 1 then
				local MainBp = Container.GetFirst()
				local DestinationBp = Container.GetByName(ManaBP)
				for spot = 0, MainBp:ItemCount() do
					local item = MainBp:GetItemData(spot) 				
						if (item.id == SDID) then
						MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
						wait(200)
						break					
						end
				end	
	end
end

while (true) do
	equipSoftBoots()
	equipEnergyRing()
	dropGold(3031,1)
	dropItem(283,1)
   	dropItem(285,1)
   	dropItem(284,1)
	DoTheManaDance()
	SDDance()
	wait(200)
end