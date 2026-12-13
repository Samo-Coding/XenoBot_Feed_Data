--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Exeta Loot          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Exeta_Loot = true                                                    --~ Auto cast Exeta Loot Spell for Looting..
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
-----------------------------------------------| Exeta Loot  |------------------------------------------------------------|
Module.New ('Exeta Loot', function(Module)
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
        end)
--________________________________________________________________________________________________________________________|
