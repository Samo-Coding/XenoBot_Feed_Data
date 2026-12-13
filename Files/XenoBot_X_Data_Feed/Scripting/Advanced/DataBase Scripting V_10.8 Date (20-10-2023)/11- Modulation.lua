--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Exeta Loot          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Exeta_Loot = true                                                    --~ Auto cast Exeta Loot Spell for Looting..
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Anti White Skull      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_White_Skull = true                                              --~ Auto cast Exeta Loot Spell for Looting..
--________________________________________________________________________________________________________________________|
-----------------------------------------------| Exeta Loot  |------------------------------------------------------------|
Module.New ('Looting', function(Module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i) 

        if (creature:isValid() and creature:ID() ~= Self.ID())
            and Exeta_Loot
            then
            if (creature:isOnScreen() and creature:isVisible() and not creature:isAlive() and not creature:isPlayer())
                then 
                    local name = creature:Name()
                    if (creature:DistanceFromSelf() <= 1) then
                        Self.Cast ("Exeta Loot", 20)
                        end
                    end
                end
            end
        end, false)
-----------------------------------------------| Exeta Loot  |------------------------------------------------------------|
Module.New ('Anti White Skull', function(Module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i) 

        if (creature:isValid() and creature:ID() == Self.ID())
            and Anti_White_Skull
            then

                if (creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isWhiteSkull())
                    then 
                        local name = creature:Name()
                        os.exit()
                    end
                end
            end
        end)
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Leaving_X |------------------------------|
    if Label == "Leaving_1"
    	then
    	Module.Stop ('Looting')
------------> F ~--------------| Start_Hunt |-----------------------------|
        elseif Label == "Start_Hunt"
            or Label == "Start_Reverse"
        	then
        	Module.Start ('Looting')
        end
    end