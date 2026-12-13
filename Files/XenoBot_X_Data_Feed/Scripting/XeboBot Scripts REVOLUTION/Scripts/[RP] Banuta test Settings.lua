local ManaBP = "Blue Backpack"
local AmmoBP = "Red Backpack"
local RingBP = "Backpack"
local ManaID = 237
local AmmoID = 15793
local DefaultBoots = 3079 -- Your Boots ID, Draken Boots ID is 4033, Boots of Haste ID is 3079
local ManaToEquip = 90 -- Mana Amount to equip or unequip Soft Boots in percentage
local Cap_To_Start_Dropping_flasks = 250

     
print([[
Name: Royal Paladin Settings
Description: So we heard you like to PG.
Compiled By Xiaospike & Joshwa534
Version: 1.0.1 (updated 01/12/2012)]])
wait(5000)
     

-----------------------------------------------------
-----------------------------------------------------
---DO NOT EDIT IF YOU DON'T KNOW WHAT YOU'RE DOING---
-----------------------------------------------------
-----------------------------------------------------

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

function AmmoDance()
 	if Self.ItemCount(AmmoID) >= 1 then
				local MainBp = Container.GetFirst()
				local DestinationBp = Container.GetByName(AmmoBP)
				for spot = 0, MainBp:ItemCount() do
					local item = MainBp:GetItemData(spot) 				
						if (item.id == AmmoID) then
						MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
						wait(200)
						break					
						end
				end	
	end
end

function EquipRing()
    if (Self.Ring().id ~= 3100) and (Self.Ring().id ~= 3089) then
        for Spot = 0, RingBP:ItemCount() do
            local Ring = RingBP:GetItemData(Spot)
            if (Ring.id == 3098) then
                RingBP:MoveItemToEquipment(Spot, "ring")
			elseif (Ring.id == 3052) then
                RingBP:MoveItemToEquipment(Spot, "ring")
            end
        end
	end
end
	
while (true) do
	equipSoftBoots()
	dropItem(283,1)
   	dropItem(285,1)
   	dropItem(284,1)
	dropItem(3031,1)
	DoTheManaDance()
	AmmoDance()
	EquipRing()
	wait(200)
end