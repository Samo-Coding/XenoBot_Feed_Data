---Made By Rekius! :) 
---HaveFun.

MainBp = "backpack of holding"
AmmoBp = "buggy backpack"
Ammo2Bp = "dragon backpack"
PotionsBp = "blue backpack"
AmmoID = 16141
ManaPotID = 237
SPotID = 23374

---------------------VVV DONT CHANGE ANYTHING HERE VVV------------------------

Module.New("Sort Supplies", function(module)
local items = {AmmoID}
    local bp1 = Container(MainBp)
    for spot, item in bp1:iItems() do
        if (table.contains(items, item.id)) then
            bp1:MoveItemToContainer(spot, Container.New(AmmoBp):Index())
            break
        end
    end
wait(200)
end)

Module.New("Sort Supplies2", function(module)
local items = {AmmoID}
    local bp1 = Container(MainBp)
    for spot, item in bp1:iItems() do
        if (table.contains(items, item.id)) then
            bp1:MoveItemToContainer(spot, Container.New(Ammo2Bp):Index())
            break
        end
    end
wait(200)
end)

Module.New("Sort Supplies3", function(module)
local items = {ManaPotID, SPotID}
    local bp1 = Container(MainBp)
    for spot, item in bp1:iItems() do
        if (table.contains(items, item.id)) then
            bp1:MoveItemToContainer(spot, Container.New(PotionsBp):Index())
            break
        end
    end
wait(200)
end)