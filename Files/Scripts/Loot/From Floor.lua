--[[
    Free Itams
    Version 1.1.0
    Created by Mr Trala
]]
 
config = {
itemID = {16129, 3725, 3232, 3043, 8176},   -- ItemIDs to be picked up
MBP = "pannier backpack"  -- Ex. "Purple Backpack", "Backpack of holding", "Bag" etc. Should have various of the same bp.
}
 
p = Self.Position()
Module.New('Freeitams', function(mod)
    for y = -1, 1 do
        for x = -1, 1 do
            if table.contains(config.itemID, Map.GetTopUseItem(p.x + x, p.y + y, p.z).id) then
                wait(200,500)
                Map.PickupItem(p.x+x, p.y+y, p.z, Container.GetByName(config.MBP):Index(), 0)  
                mod:Delay(math.random(400, 500))
            end
        end
    end
end)