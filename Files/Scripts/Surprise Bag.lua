--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Stamina Refiller       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_Backpack = "crystal backpack"                                   --~ The Main_Backpack name that you are wearing it.
Same_Window = true                                                   --~ true opens in the same window, false opens in a new window.
Surprise_Bag_ID_1 = 6570                                             --~ The Surprise Bag Item ID_1 to be used.
Surprise_Bag_ID_2 = 6571                                             --~ The Surprise Bag Item ID_2 to be used.
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
-----------------------------------------------| Stamina Refiller      |--------------------------------------------------|
Module.New ('Surprise Bag', function(Module)
    -- local BP_1 = Container(Main_Backpack)

    if Self.ItemCount (Surprise_Bag_ID_1) >= (1)
        or Self.ItemCount (Surprise_Bag_ID_2) >= (1)
        then
            alert()
            -- Container:UseItem(2, Same_Window)
        end
    end)
