Item_ID = 39230
Main_Backpack = "Lilypad Backpack"

Module.New('Ground Looting', function(mod)
    for y = -1, 1
    do
        for x = -1, 1
        do
            if Map.GetTopUseItem(Self.Position().x + x, Self.Position().y + y, Self.Position().z).id == Item_ID
                then
                Map.PickupItem(Self.Position().x+x, Self.Position().y+y, Self.Position().z, Container.GetByName(Main_Backpack):Index(), 0, 1)  
            end
        end
    end
end)
