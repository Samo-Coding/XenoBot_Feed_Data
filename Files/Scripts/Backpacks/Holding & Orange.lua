-- Backpack Configuration:

local MainBP      = "Backpack Of Holding"      --- Main Backpack (On your equipment slot)
local SuppliesBP  = "Orange Backpack"          --- Backpack for supplies

local NumBackpacks = 2                      --- Number of total backpacks open


Module.New('OpenContainers', function(BpMod)
    if #Container.GetAll() < NumBackpacks then
        Walker.Delay(6000)
        print("Opening Your Backpacks, Please wait..")        
        Self.CloseContainers()
        Self.OpenMainBackpack(true):OpenChildren({SuppliesBP, true})
        wait(200, 500)
    end
    BpMod:Delay(1000)
end)