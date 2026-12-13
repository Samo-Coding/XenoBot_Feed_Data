--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Rune_ID = 3202                                                       --~ Thunderstorm Rune
Hotkey_Controller = 45                                               --~ {Insert_45.Button}   {Registered.Hotkey}
Automated_Casting = false                                            --~ Automatic Operation and Execution
Mana_Percent  = 10                                                   --~ Minimun Amount of Mana Percentage Ratio to Shot SD
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Function |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Targeted Rune', function(Module)
    local c = Creature.GetByID(Self.TargetID())

	if Automated_Casting
	and Self.TargetID() ~= 0
    and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
    then
        Self.UseItemWithTarget(Rune_ID)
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
            print ("OFF ..  'Targeted Rune'")
            Automated_Casting = false
        else
            print ("ON  ..  'Targeted Rune'")
            Automated_Casting = true
        end
    end
end
--________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------|
