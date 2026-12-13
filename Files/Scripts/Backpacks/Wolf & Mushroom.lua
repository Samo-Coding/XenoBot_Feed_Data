-- Backpack Configuration:

local MainBP       = "Wolf Backpack"       --- Main Backpack (On your Equipment Slot)
local A2_BP        = "Mushroom Backpack"       --- Loot


local NumBackpacks = 2                           --- Number of total backpacks open


Module.New('OpenContainers', function(BpMod)
    if #Container.GetAll() < NumBackpacks then
        Walker.Delay(6000)
        print("Opening Your Backpacks, Please wait..")        
        Self.CloseContainers()
        Self.OpenMainBackpack(true):OpenChildren({A2_BP, true})
        wait(200, 500)
    end
    BpMod:Delay(1000)
end)