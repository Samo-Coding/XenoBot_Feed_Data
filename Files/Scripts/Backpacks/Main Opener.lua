--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = Container.GetFirst()                                       --~ Fixed Local Input, Not to Edit or Change
Main_BP = "Backpack of Holding"                                      --~ Main Backpack

Num_BPs = 1                                                          --~ Number of Backpacks

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Backpacks Configuration   |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Module.New ('Backpacks Configuration', function(Module)
    if #Container.GetAll() < Num_BPs
        then
        Walker.Delay (1700 * Num_BPs)

        print ("Opening your Backpacks, Please wait..")
        wait (1500)

        Self.CloseContainers()

        Self.OpenMainBackpack(true)
        
        wait (200, 500)
    end
    Module:Delay (1000)
end)
