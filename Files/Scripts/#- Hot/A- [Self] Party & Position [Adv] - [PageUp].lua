--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature = Creature.GetByID(Self.ID())                         --~ Fixed Local Input, Not to Edit or Change.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 33                                               --~ {PageUp_33.Button} - {Registered.Hotkey}.
Automaion_State = true                                               --~ Automatic Operation and Execution.
X_Axis, Y_Axis, Z_Axis = 33861, 31443, 9
--________________________________________________________________________________________________________________________|
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~| Scripts |~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| [Self] Party & Position [1] |---------------------------------- [1]|
Module.New ('[Self] Party & Position [1]', function(Module)
    if Automaion_State
    and not (Self.Position().x == X_Axis and Self.Position().y == Y_Axis and Self.Position().z == Z_Axis)
    then
        print ("WARNING!\nTrolling Player Detected or Left Party")
        Self.StopAttack()
        Self.UseLever(X_Axis, Y_Axis, Z_Axis)
        alert()
    end
end)
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| [Self] Party & Position [2] |---------------------------------- [2]|
Module.New ('[Self] Party & Position [2]', function(Module)
    if Automaion_State
    and not Creature:isPartyMember()
    then
        print ("WARNING!\nTrolling Player Detected or Left Party")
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
            if Automaion_State == false
                then
                    Active_State = "ON:  [Self] Party & Position [Adv]"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  [Self] Party & Position\n[Advanced]")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  [Self] Party & Position [Adv]"
                    HudUpdateState()
                    print("OFF:  [Self] Party & Position\n[Advanced]")
                    Automaion_State = false
                end
            end
        end
--________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------|
local HUDData = {}
local data = {}
HUDData = data
local colorA = {r=0, g=255, b=0}  --~ Green Color.
local colorD = {r=255, g=0, b=0}  --~ Red Color.
data.Active_State   = "ON:  [Self] Party & Position [Adv]"
data.DeActive_State = ""
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 360, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 360, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------
