local GoldCont = "Gold Backpack"
local SmallCont = "Camouflage Backpack"
local MediumCont = "Red Backpack"
local LargeCont = "Fur Backpack"
 
Module.New('gold_finder', function(Mod)
    for x = -7, 7 do
        for y = -5, 5 do
            if (Map.GetTopMoveItem(Self.Position().x + x, Self.Position().y + y, Self.Position().z).id == 3031) then
                Map.PickupItem(Self.Position().x + x, Self.Position().y + y, Self.Position().z, Container.New(GoldCont):Index(), 0)
                Mod:Delay(2000)
            end
            if (Map.GetTopMoveItem(Self.Position().x + x, Self.Position().y + y, Self.Position().z).id == 285) then
                Map.PickupItem(Self.Position().x + x, Self.Position().y + y, Self.Position().z, Container.New(SmallCont):Index(), 0)
                Mod:Delay(2000)
            end
            if (Map.GetTopMoveItem(Self.Position().x + x, Self.Position().y + y, Self.Position().z).id == 283) then
                Map.PickupItem(Self.Position().x + x, Self.Position().y + y, Self.Position().z, Container.New(MediumCont):Index(), 0)
                Mod:Delay(2000)
            end
            if (Map.GetTopMoveItem(Self.Position().x + x, Self.Position().y + y, Self.Position().z).id == 284) then
                Map.PickupItem(Self.Position().x + x, Self.Position().y + y, Self.Position().z, Container.New(LargeCont):Index(), 0)
                Mod:Delay(2000)
            end
        end
    end
end)