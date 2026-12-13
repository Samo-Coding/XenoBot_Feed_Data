local AmmoBP = "Blue Backpack"
local AmmoID = 15793 -- Bolts 16141 Arrow 15793
local DefaultBoots = 3079 -- Your Boots ID, Draken Boots ID is 4033, Boots of Haste ID is 3079
local ManaToEquip = 90 -- Mana Amount to equip or unequip Soft Boots in percentage
local Cap_To_Start_Dropping_flasks = 175
local PZZone = true

    --!!!!!!!!!!!!!!!!!!!!!!!
    --!!!DO NOT EDIT BELOW!!!
    --!!!!!!!!!!!!!!!!!!!!!!!
	
function CheckZone()
	if (Self.Position().y > 31346) then
		PZZone = true
	elseif (Self.Position().y < 31346) then
		PZZone = false
	end
end
	
function equipSoftBoots()
    if (Self.ManaPercent() <= 85) and (Self.Feet().id ~= 3549) and (Self.ItemCount(6529) > 0) and (not PZZone) then
        Self.Equip(6529, "feet")
        wait(1000)
    elseif (Self.ManaPercent() >= 95) or (Self.Feet().id == 6530) and (Self.Feet().id ~= DefaultBoots) or PZZone then
        Self.Equip(DefaultBoots, "feet")
        wait(1000)
    end
end

Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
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

function DoTheAmmoDance()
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
	
while (true) do
	CheckZone()
	equipSoftBoots()
	dropItem(283,1)
   	dropItem(285,1)
   	dropItem(284,1)
	DoTheAmmoDance()
	wait(200)
end 