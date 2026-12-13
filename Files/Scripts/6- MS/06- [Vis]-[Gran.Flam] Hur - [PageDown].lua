--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Spells Index List       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Spells_List = {"Exevo Vis Hur", "Exevo Gran Flam Hur"}               --~ Spells arranged from the strongest to the weakest
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Ambient            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_Percent  = 10                                                   --~ Minimun Amount of Mana Percentage Ratio to Cast
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 34                                               --~ {PageDown.Button} - {Registered.Hotkey}
------------------------------------|          Performenance         |----------------------------------------------------
Automaion_State = false                                              --~ Automatic Operation and Execution of Module
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|       Functions & Modules      |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('[Vis]-[Gran.Flam] Hur', function(Module)
    if  Automaion_State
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
            if Automaion_State == false
                then
                    Active_State = "ON:  [Vis]-[Gran.Flam] Hur"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  [Vis]-[Gran.Flam] Hur")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  [Vis]-[Gran.Flam] Hur"
                    HudUpdateState()
                    print("OFF:  [Vis]-[Gran.Flam] Hur")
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
data.DeActive_State = "OFF:  [Vis]-[Gran.Flam] Hur"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 170, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 170, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------