--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Rune_ID = 3155                                                       --~ Sudden Death Rune Rune_ID.
Hotkey_Controller = 45                                               --~ {Insert_45.Button} {Registered.Hotkey}.
Automaion_State = false                                              --~ Automatic Operation and Execution.
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Function |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Sudden Death Rune', function(Module)
    if Automaion_State
    and Self.TargetID() ~= 0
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
            if Automaion_State == false
                then
                    Active_State = "ON:  Sudden Death Rune"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Sudden Death Rune")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Sudden Death Rune"
                    HudUpdateState()
                    print("OFF:  Sudden Death Rune")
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
local colorA = {r=0, g=255, b=0}     --~ Green Color
local colorD = {r=160, g=160, b=160} --~ Gray Color
data.Active_State   = ""
data.DeActive_State = "OFF:  Sudden Death Rune"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 110, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 110, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------