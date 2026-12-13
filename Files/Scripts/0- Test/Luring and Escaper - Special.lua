--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|        Escaping System        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Escaper = true                                                       --~ Automatic Performance {Escaping} System.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Targeting & Luring       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Auto_Luring   = true                                                 --~ Automatic Luring Monsters While Hunting.
-- - - - - - - - - -- ~--------------------: Ambient :---------------|-~__________________________________________________|
Monster_Range = 9                                                    --~ Range of Targetable Monsters which are in Screen.
-- - - - - - - - - -- ~------------------: Targeting :---------------|-~__________________________________________________|
Start_Targeting_Count = 4                                            --~ Amount of Monsters to Start The Targeting.
Stop_Targeting_Count  = 1                                            --~ Amount of Monsters to Stop The Targeting.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Haster, Runner & Speller    |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Runner = true                                                        --~ Do {Runner_Spell} on Leave Hunting.
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
Runner_Spell = "Utani Hur"                                           --~ {Runner_Spell} to Cast, Haste.
-- - - - - - - - - -- ~--------------------: Spells' Manas :---------|-~__________________________________________________|
Runner_Mana = 60                                                     --~ The Amount of {Runner_Mana} Needed to Cast.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           AreaPvPSafe          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
radius = 9                                                           --~ The Radius Area is Safe From players, false if not.
multifloor = false                                                   --~ True if Consider Creatures from all floors.
ignoreparty = false                                                  --~ The Minimum Distance Range To Count Monsters.
-- - - - - - - - - -- ~--------------------: Spells' Manas :---------|-~__________________________________________________|
distance = 9                                                         --~ The Amount of {Runner_Mana} Needed to Cast.
--________________________________________________________________________________________________________________________|
-----------------------------------------------| Escaper     |------------------------------------------------------------|
Module.New ('Escaper', function(Module)
    if Escaper
        and not Self.isAreaPvPSafe(radius, multifloor, ignoreparty)
            then
                Self.StopAttack()
                Module.Stop ('Luring')
                Module.Start ('Runner')
                Targeting.Stop()
                Looter.Stop()
            end

    if Escaper
        and Self.isAreaPvPSafe(radius, multifloor, ignoreparty)
            then
                Module.Start ('Luring')
                Module.Stop ('Runner')
                Looter.Start()
            end
        end, false)
-----------------------------------------------| Luring      |------------------------------------------------------------|
Module.New ('Luring', function(Module)
    if Auto_Luring
        and (#Self.GetTargets(Monster_Range) >= Start_Targeting_Count)
        then
        Targeting.Start()

    elseif Auto_Luring
        and (#Self.GetTargets(Monster_Range) < Stop_Targeting_Count)
        then
        Targeting.Stop()
    end
    end, false)
-----------------------------------------------| Runner      |------------------------------------------------------------|
Module.New ('Runner', function(Module)
    if Runner
        and not Self.isInPz()
        and not Self.isHasted() 
        and Self.CanCastSpell (Runner_Spell)
        then
        Self.Cast (Runner_Spell, Runner_Mana)
    end
    end, false)
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Leaving_X |------------------------------|
    if     Label == "Leaving_1"
        or Label == "Leaving_2"
        or Label == "Leaving_3"
        or Label == "Leaving_4"
        or Label == "Leaving_5"
        or Label == "Leaving_6"
        or Label == "Leaving_7"
        or Label == "Leaving_8"
        then
        Module.Stop ('Escaper')
        Module.Stop ('Luring')
        Module.Stop ('Runner')
------------> F ~--------------| Leave_Hunt |-----------------------------|
        elseif Label == "Leave_Hunt"
            then
            Module.Stop ('Escaper')
            Module.Stop ('Luring')
            Module.Stop ('Runner')
------------> F ~--------------| Start_Hunt |-----------------------------|
        elseif Label == "Start_Hunt"
            or Label == "Start_Reverse"
            then
            Module.Start ('Escaper')
            Module.Start ('Luring')
            Module.Stop ('Runner')
        end
    end

