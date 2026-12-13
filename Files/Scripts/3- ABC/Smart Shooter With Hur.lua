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
Module.New ('Smart Shooter [1]', function(Module)
    if  Automated_Casting
    and Self.Weapon().id > 0
    and Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Mode:   Safe.Mode PVP
    and #Self.GetTargets(1) >= Monster_Count           --~ Target: (Range) = 1 &  (Count) = Monster_Count
    then           
        for spellIndex = 1, #Area_Spells_List
        do
            Self.Cast(Area_Spells_List[spellIndex])
        end
    end
end)
---------------------------------------------------------| Smart Shooter [2] |----------------------------------------------|
Module.New ('Smart Shooter [2]', function(Module)
    if  Automated_Casting
    and Self.Weapon().id > 0
    and Self.TargetID() ~= 0                               --~ Mode:   Require Targetting
    and not Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Mode:   Ignore Players
    and #Self.GetTargets(1) == 1                           --~ Target: (Range) = 1  & (Count) >= 1
    then
        for spellIndex = 1, #Targeted_Spells_List
        do
            Self.Cast(Targeted_Spells_List[spellIndex])
        end
    end
end)
---------------------------------------------------------| Smart Shooter [3] |----------------------------------------------|
Module.New ('Smart Shooter [3]', function(Module)
    if  Automated_Casting
    and Self.Weapon().id > 0
    and Self.TargetID() ~= 0                               --~ Mode:   Require Targetting
    and not Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Mode:   Ignore Players
    and #Self.GetTargets(1) > 1                            --~ Target: (Range) = 1  & (Count) >= 1
    then
        for spellIndex = 1, #Targeted_Spells_List_2
        do
            Self.Cast(Targeted_Spells_List_2[spellIndex])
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
            print ("OFF ..  'Smart Shooer'")
            Automated_Casting = false
        else
            print ("ON  ..  'Smart Shooer'")
            Automated_Casting = true
        end
    end
end
--__________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------| 