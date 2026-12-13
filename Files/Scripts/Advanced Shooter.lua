--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Spells Index List      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|

Area_Spells_List       = {"Exori Gran", "Exori"}                  --~ Spell index arranged from the strongest to thr weakest
Targeted_Spells_List   = {"Exori Gran Ico", "Exori Ico"}          --~ Spell index arranged from the strongest to thr weakest
Targeted_Spells_List_2 = {"Exori Hur"}                            --~ Spell index arranged from the strongest to thr weakest
--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Ambient       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Monster_Count = 1                                          --~ Amount of monsters are shown in screen for Area_Spells_List
Players_Range = 9                                          --~ The space range radius among your Self.Position and players

--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Control       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Multi_Floor  = false                                       --~ Involving several floor parts to considered PVP {Above/Below}
-- - - - - - - - - -- ~------------: Settings :------------|-~______________________________________________________________|
Hotkey_Controller = 33                                     --~ {PageUp_33.Button}     {Registered.Hotkey} Enabled by default
Automated_Casting = true                                   --~ Operated automatically {Performence, Action and Ecxecution}


--__________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Functions |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
----------------------------------------------------------------------------------------------------------------------------|

---------------------------------------------------------| Smart Shooter [1] |----------------------------------------------|
Module.New ('Advanced_Shooter_1', function(Module)
    if  Automated_Casting                              --~ Mode: Action and Ecxecution
    and Self.Weapon().id > 0                           --~ Mode: Have Weapon
    and Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Mode: Safe.Mode PVP Disabled (No Players), Range: 9
    and #Self.GetTargets(1) >= Monster_Count           --~ Target: Monster_Range = 1 &  (Count) = Monster_Count >> (1)
    then           
        for spellIndex = 1, #Area_Spells_List
        do
            Self.Cast(Area_Spells_List[spellIndex])
        end
    end
end)
---------------------------------------------------------| Smart Shooter [2] |----------------------------------------------|
Module.New ('Advanced_Shooter_2', function(Module)
    if  Automated_Casting                                  --~ Mode: Action and Ecxecution
    and Self.Weapon().id > 0                               --~ Mode: Have Weapon
    and Self.TargetID() ~= 0                               --~ Mode: Require Targetting
    and not Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Mode: Safe.Mode PVP Enabled (Have Players), Range: 9
    and #Self.GetTargets(1) >= Monster_Count               --~ Target: Monster_Range = 1 &  (Count) = Monster_Count >= (1)
    then
        for spellIndex = 1, #Targeted_Spells_List
        do
            Self.Cast(Targeted_Spells_List[spellIndex])
        end
    end
end)
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Advanced_Shooter_3', function(Module)
    local c = Creature.GetByID(Self.TargetID())

    if  Automated_Casting                                  --~ Mode: Action and Ecxecution
    and Self.Weapon().id > 0                               --~ Mode: Have Weapon
    and Self.TargetID() ~= 0                               --~ Mode: Require Targetting
    and not Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Mode: Safe.Mode PVP Enabled (Have Players), Range: 9
    and #Self.GetTargets(5) >= Monster_Count               --~ Target: (Range) = 5  & (Count) >= 1
    then
        if c:DistanceFromSelf() > 1
            then
                for spellIndex = 1, #Targeted_Spells_List_2
                do
                    Self.Cast(Targeted_Spells_List_2[spellIndex])
                end
            end
        end
    end)
---------------------------------------------------------| Hotkeys Register         |---------------------------------------|
if not Hotkeys.Register(Hotkey_Controller)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Controller .. ") is Valid")
end
---------------------------------------------------------| Press Handler            |---------------------------------------|
function pressHandler(key, control, shift)
    if key == Hotkey_Controller
        then

        if Automated_Casting
            then
            print ("OFF ..  'Advanced Shooter'")
            Automated_Casting = false
        else
            print ("ON  ..  'Advanced Shooter'")
            Automated_Casting = true
        end
    end
end
--__________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------| 