--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Quiver              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
Minimizer = false                                                   --~ Minimize the Quiver if it is opened or not.
Quiver = "Red Quiver"                                               --~ The Quiver name.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Backpacks :------------|-~___________________________________________________|
Arrow_Backpack_1 = "Fur Backpack"                                   --~ Arrow_Backpack name, BP_1, The First Backpack.
Arrow_Backpack_2 = "Expedition Backpack"                            --~ Arrow_Backpack name, BP_2, The Second Backpack.
Bolt_Backpack    = "Mushroom Backpack"                              --~ Bolt_Backpack name, BP_3.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Arrows_IDs :-----------|-~___________________________________________________|
Arrow_ID  = {35901}                                                 --~ Diamond Arrow.
Arrows_ID = 35901                                                   --~ Diamond Arrows, The same as Arrow_ID.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Bolts_IDs :------------|-~___________________________________________________|
Bolt_ID  = {16141}                                                  --~ Prismatic Bolt.
Bolts_ID = 16141                                                    --~ Prismatic Bolts., The same as Bolt_ID.
--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~| Scripts |~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|

-----------------------------------------------------| Quiver Opener        |---------------------------------------------|
Module.New("Quiver Opener",         function(Module)
    local Quiver_BP = Container(Quiver)

    if not Quiver_BP:isOpen()
        then
        Self.UseItemFromEquipment("shield")

        elseif Quiver_BP:isOpen()
        and Minimizer
        then
            Quiver_BP:Minimize()
        end
    end)
-----------------------------------------------------| Quiver Suppliments_1 |---------------------------------------------|
Module.New("Quiver Suppliments_1",  function(Module)
    local BP_1 = Container(Arrow_Backpack_1)
    local Quiver_BP = Container(Quiver)

    for spot, item in BP_1:iItems()
    do
        if (table.contains(Arrow_ID, item.id))
            then
                if Self.ItemCount(Arrows_ID, Quiver, false) <= 90
                    then
                        BP_1:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end
                    wait (100)
                end
            end
        end)
-----------------------------------------------------| Quiver Suppliments_2 |---------------------------------------------|
Module.New("Quiver Suppliments_2",  function(Module)
    local BP_2 = Container(Arrow_Backpack_2)
    local Quiver_BP = Container(Quiver)

    for spot, item in BP_2:iItems()
    do
        if (table.contains(Arrow_ID, item.id))
            then
                if Self.ItemCount(Arrows_ID, Quiver, false) <= 90
                    then
                        BP_2:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end
                    wait (100)
                end
            end
        end)
-----------------------------------------------------| Quiver Suppliments_3 |---------------------------------------------|
Module.New("Quiver Suppliments_3",  function(Module)
    local BP_3 = Container(Bolt_Backpack)
    local Quiver_BP = Container(Quiver)

    for spot, item in BP_3:iItems()
    do
        if (table.contains(Bolt_ID, item.id))
            then

                if Self.ItemCount(Bolts_ID, Quiver, false) <= 90
                    then
                        BP_3:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end
                    wait (100)
                end
            end
        end)