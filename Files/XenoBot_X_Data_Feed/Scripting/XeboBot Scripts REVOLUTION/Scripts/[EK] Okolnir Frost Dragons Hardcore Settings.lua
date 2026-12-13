local ManaID = 268
local ManaBP = "Blue Backpack" --- Backpack in which your mana potions go.
local DefaultBoots = 4033 --- Item ID of your regular boots.
local ManaToEquip = 100 --- Mana percentage to equip softboots.
local CapToDropFlasks = 200 --- Cap in which you will start dropping empty flasks.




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
		if (item.id == id and item.count >= cnt and Self.Cap() < CapToDropFlasks) then 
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
						wait(350)
						break					
						end
				end	
	end
end


while (true) do
	equipSoftBoots()
	dropItem(283,1)
   	dropItem(285,1)
   	dropItem(284,1)
	DoTheManaDance()
	wait(500)
end