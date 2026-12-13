SSA_BP = "Pirate Backpack"
MR_BP  = "Jewelled Backpack"

-----------------------------------------------------| Inside.SSA BP Opener |---------------------------------------------|
Module.New ('Inside.SSA BP Opener', function(Module)
    local SSA_Backpack = Container.New(SSA_BP)

    if Self.ItemCount(3081) < 1 --~ Stone Skin Amulet ID.
        then
        print("SSA were not found to Equip,\nOpening the next backpack inside ..")
        
        SSA_Backpack:UseItem(SSA_Backpack:ItemCount()-1, true)
    end
    end)
-----------------------------------------------------| Inside.R BP Opener   |---------------------------------------------|
Module.New ('Inside.R BP Opener',   function(Module)
    local Rings_Backpack = Container.New(MR_BP)

    if Self.ItemCount(3048) < 1 --~ Might Ring ID
        then
        print("Might Rings were not found to Equip,\nOpening the next backpack inside ..")
        
        Rings_Backpack:UseItem(Rings_Backpack:ItemCount()-1, true)
    end
    end)
