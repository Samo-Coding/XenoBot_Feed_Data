function equipSoftBoots()
    local BOOTS1ID = 6529 -- Soft Boots ID
    local SoftsOnFeet = 3549 -- softs on feet got different ID, that was the problem
    local BOOTS2ID = 4033 -- Other Boots ID
    local MANATOEQUIP = 1400 -- Mana Amount to equip Soft Boots
    local MANATOUNEQUIP = 1600 -- Mana Amount to equip Other Boots
    local BACKPACKNAME = 'Brocade Backpack' -- Backpack where Boots are in

    --!!!!!!!!!!!!!!!!!!!!!!!
    --!!!DO NOT EDIT BELOW!!!
    --!!!!!!!!!!!!!!!!!!!!!!!
    
    local Backpack = Container.GetByName(BACKPACKNAME)
    if (Self.Mana() <= MANATOEQUIP) and (Self.Feet().id ~= SoftsOnFeet) then
        for Spot = 0, Backpack:ItemCount() do
            local Boots = Backpack:GetItemData(Spot)
            if (Boots.id == BOOTS1ID) then
                Backpack:MoveItemToEquipment(Spot, "feet")
            end
        end
    elseif (Self.Mana() >= MANATOUNEQUIP) and (Self.Feet().id ~= BOOTS2ID) then
        for Spot = 0, Backpack:ItemCount() do
            local Boots = Backpack:GetItemData(Spot)
            if (Boots.id == BOOTS2ID) then
                Backpack:MoveItemToEquipment(Spot, "feet")
            end
        end
    end
end

while (true) do
    equipSoftBoots()
    wait(1000,1500)
end