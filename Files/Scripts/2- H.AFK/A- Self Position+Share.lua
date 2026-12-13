--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature = Creature.GetByID(Self.ID())                         --~ Fixed Local Input, Not to Edit or Change
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 46                                               --~ {Delete_46.Button} {Registered.Hotkey}
Self_Position = true                                                 --~ Automatic Operation and Execution
X_Axis, Y_Axis, Z_Axis = 33566, 32380, 10
--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~| Scripts |~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|

--________________________________________________________________________________________________________________________|
----------------------------------------------| Self Position        |----------------------------------------------------|
Module.New ('Self Position', function(Module)
    if Self_Position
    and not (Self.Position().x == X_Axis and Self.Position().y == Y_Axis and Self.Position().z == Z_Axis)
    or not Creature:isPartyMember()
    or not Creature:isSharingExp()
    then
        print ("WARNING!\nTrolling Player Detected or Left Party")
        Self.StopAttack()
        Self.UseLever(X_Axis, Y_Axis, Z_Axis)
        alert()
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

        if Self_Position
            then
            print ("OFF ..  'Self Position'")
            Self_Position = false
        else
            print ("ON  ..  'Self Position'")
            Self_Position = true
        end
    end
end
--________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------| 