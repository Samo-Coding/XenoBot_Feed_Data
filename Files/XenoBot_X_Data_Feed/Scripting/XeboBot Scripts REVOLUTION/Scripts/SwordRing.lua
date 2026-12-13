function equipSwordRing()
    local BACKPACKNAME = 'Zaoan Chess Box' -- Backpack where Rings are in

    --!!!!!!!!!!!!!!!!!!!!!!!
    --!!!DO NOT EDIT BELOW!!!
    --!!!!!!!!!!!!!!!!!!!!!!!
    
    local Backpack = Container.GetByName(BACKPACKNAME)
    if (Self.Ring().id ~= 3094) then
        for Spot = 0, Backpack:ItemCount() do
            local Ring = Backpack:GetItemData(Spot)
            if (Ring.id == 3091) then
                Backpack:MoveItemToEquipment(Spot, "ring")
            end
        end
    end
end

while (true) do
    equipSwordRing()
    wait(1000,1500)
end  