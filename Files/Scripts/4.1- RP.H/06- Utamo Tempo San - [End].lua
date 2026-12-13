--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 35                                               --~ {End_35.Button}     {Registered.Hotkey}
Automaion_State = false                                              --~ Automatic Operation and Execution of Module

-------------------------------------|           Utamo Tempo San         |----------------------------------------------------|
Module.New ('Utamo Tempo San', function(Module)
    if Automaion_State
        and Self.CanCastSpell ("Utamo Tempo San")
        and not Self.isHasted()
        then
            Self.Cast ("Utamo Tempo San", 400)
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
                    Active_State = "ON:  Utamo Tempo San"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Utamo Tempo San")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Utamo Tempo San"
                    HudUpdateState()
                    print("OFF:  Utamo Tempo San")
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
local colorA = {r=0, g=255, b=0}  --~ Green Color
local colorD = {r=255, g=0, b=0}  --~ Red Color
data.Active_State   = ""
data.DeActive_State = "OFF:  Utamo Tempo San"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 150, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 150, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------