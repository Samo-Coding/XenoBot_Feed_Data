while (true) do
    local BACKPACKNAME = "Red Backpack" -- Backpack where Rings are in
   
    local Backpack = Container.GetByName(BACKPACKNAME)
    if (Self.Ring().id ~= 3094) then
        for Spot = 0, Backpack:ItemCount() do
            local Ring = Backpack:GetItemData(Spot)
            if (Ring.id == 3049) then
                Backpack:MoveItemToEquipment(Spot, "ring")
            end
        end
    end
    wait(100)
end