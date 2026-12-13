function equipStealthRing()
    local BACKPACKNAME = 'Brocade Backpack' -- Backpack where Rings are in

    --!!!!!!!!!!!!!!!!!!!!!!!
    --!!!DO NOT EDIT BELOW!!!
    --!!!!!!!!!!!!!!!!!!!!!!!
    
    local Backpack = Container.GetByName(BACKPACKNAME)
    if (Self.Ring().id ~= 3086) then
        for Spot = 0, Backpack:ItemCount() do
            local Ring = Backpack:GetItemData(Spot)
            if (Ring.id == 3049) then
                Backpack:MoveItemToEquipment(Spot, "ring")
            end
        end
    end
end

while (true) do
    equipStealthRing()
    wait(1000,1500)
end  