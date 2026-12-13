--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = Container.GetFirst()                                       --~ Fixed Local Input, Not to Edit or Change
Main_BP = "Crystal Backpack"                                      --~ A1_: Main
A2_BP   = "Expedition Backpack"                                          --~ A2_: Loot
A3_BP   = "Camouflage Backpack"                                      --~ A3_: Stackables
A4_BP   = "Beach Backpack"                                           --~ A4_: Potions

Num_BPs = 4                                                          --~ Number of Backpacks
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
        Self.CloseContainers()
        Self.OpenMainBackpack(true):OpenChildren(
        {A2_BP, true},
        {A3_BP, true},
        {A4_BP, true})

        wait (200, 500)
    end
    Module:Delay (1000)
end)
