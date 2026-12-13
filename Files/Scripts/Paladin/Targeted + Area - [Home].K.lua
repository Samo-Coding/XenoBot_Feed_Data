--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Spells Index List       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Spells_List = {"Exori Gran Con", "Exevo Mas San", "Exori Con"}       --~ Spells arranged from the strongest to the weakest

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Ambient            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Monster_Range = 10                                                   --~ Minimun Monsters_Range for execution >=
Monster_Count = 1                                                    --~ Minimun Monsters_Count for execution >=
Mana_Percent  = 10                                                   --~ Minimun amount of mana percentage ratio to cast
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 36                                               --~ {Home_36.Button}     {Registered.Hotkey}
Automated_Casting = false                                            --~ Automatic Operation and Execution


--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Function |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Area Damage', function(Module)
	if  Automated_Casting
	and Self.TargetID() ~= 0
    and #Self.GetTargets(Monster_Range) >= Monster_Count
    and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
    then           
        for spellIndex = 1, #Spells_List
        do
            Self.Cast(Spells_List[spellIndex])
        end
    end
end)
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| Hotkeys Register     |---------------------------------------------|
if not Hotkeys.Register(Hotkey_Controller)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Controller .. ") is Valid")
end
--________________________________________________________________________________________________________________________|
-----------------------------------------------------|    Press Handler     |---------------------------------------------|
function pressHandler(key, control, shift)
    if key == Hotkey_Controller
        then

        if Automated_Casting
            then
            print ("OFF ..  'Targeted - Area'")
            Automated_Casting = false
        else
            print ("ON  ..  'Targeted - Area'")
            Automated_Casting = true
        end
    end
end
--________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------| 