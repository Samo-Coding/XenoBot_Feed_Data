--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Quiver              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
Minimizer = true                                                    --~ Minimize the Quiver if it is opened or not.
Quiver = "Red Quiver"                                               --~ The Quiver name.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Backpacks :------------|-~___________________________________________________|
Arrow_Backpack = "Mushroom Backpack"                                --~ Arrow_Backpack name, BP_1.
Bolt_Backpack =  "Fur Backpack"                                     --~ Bolt_Backpack name, BP_2.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Arrows_IDs :-----------|-~___________________________________________________|
Arrow_ID  = {35901}                                                 --~ Diamond Arrow.
Arrows_ID = 35901                                                   --~ Diamond Arrows, The same as Arrow_ID.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Bolts_IDs :------------|-~___________________________________________________|
Bolt_ID  = {35902}                                                  --~ Spectral Bolt.
Bolts_ID = 35902                                                    --~ Spectral Bolts., The same as Bolt_ID.
--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~| Scripts |~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|

-----------------------------------------------------| Quiver Opener       -|---------------------------------------------|
Module.New("Open_Quiver", function()
    local Quiver_BP = Container(Quiver)

    if not Quiver_BP:isOpen()
        then
            Self.UseItemFromEquipment("shield")
        end
    end)
-----------------------------------------------------| Quiver Minimizer    -|---------------------------------------------|
Module.New("Minimizer", function()
    local Quiver_BP = Container(Quiver)

    if Quiver_BP:isOpen()
        and Minimizer
        then
            Quiver_BP:Minimize()
        end
    end)
-----------------------------------------------------| Quiver Suppliments  -|---------------------------------------------|
Module.New("Quiver Suppliments", function()
    local BP_1 = Container(Arrow_Backpack)
    local BP_2 = Container(Bolt_Backpack)
    local Quiver_BP = Container(Quiver)

    for spot, item in BP_1:iItems()
    do
        if (table.contains(Arrow_ID, item.id))
            or (table.contains(Bolt_ID, item.id))
            then
                while Self.ItemCount(Arrows_ID, Quiver, false) <= 100
                    do
                        BP_1:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end

                while Self.ItemCount(Bolts_ID, Quiver, false) <= 100
                    do
                        BP_2:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end
                end
            end
        end)
--________________________________________________________________________________________________________________________|
