--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = Container.GetFirst()                                       --~ Fixed Local Input, Not to Edit or Change
Main_BP = "Backpack of Holding"                                      --~ A1_: Main
A2_BP   = "Orange Backpack"                                          --~ A2_: Loot
A3_BP   = "Crown Backpack"                                           --~ A3_: Items
A4_BP   = "Deepling Backpack"                                        --~ A4_: Stackable
A5_BP   = "Jewelled Backpack"                                        --~ A5_: Rings
A6_BP   = "Beach Backpack"                                           --~ A6_: Supplies
A7_BP   = "Red Backpack"                                             --~ A7_: Ammunition
A8_BP   = "Camouflage bag"                                           --~ A8_: Tools

Num_BPs = 8                                                          --~ Number of Backpacks
--[[___._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
NOTE: You can disable a  input backpack by making it like a comment or delete it.
NOTE: You have to edit the below {Backpacks Configuration} Module.
NOTE: Backpacks should be all in the same kind & type, Example: Loot backpacks, should be all the same kind of.
NOTE: Put an item as a reserved spot in every cascaded loots or stackables backpack, else it will moved inside the next, if
      you are going to use the {Next Backpack Opener} script.                                                            ]]

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Backpacks Configuration   |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Module.New ('Backpacks Configuration', function(Module)
    if #Container.GetAll() < Num_BPs
        then

        Walker.Delay (1700 * Num_BPs)

        print ("Opening your Backpacks, Please wait..")
        wait (1500)

        Self.CloseContainers()
        Self.OpenMainBackpack(true):OpenChildren(
        {A2_BP, true},
        {A3_BP, true},
        {A4_BP, true},
        {A5_BP, true},
        {A6_BP, true},
        {A7_BP, true},
        {A8_BP, true})

        wait (200, 500)
    end
    Module:Delay (1000)
end)