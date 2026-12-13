--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 35                                               --~ {End_35.Button} - {Registered.Hotkey}
Automaion_State = false                                              --~ Automatic Operation and Execution of Module

-------------------------------------|           Executor            |----------------------------------------------------|
Module.New ('Executor', function(Module)
    if Automaion_State
        and Self.isInFight()
        and not Self.isBuffed()
        then
            Module.Stop ('Exetas')
            Module.Start ('Utamo Tempo')

        elseif Automaion_State
            and Self.isInFight()
            and Self.isBuffed()
            and not Self.isInPz()
            then
                Module.Stop ('Utamo Tempo')
                Module.Start ('Exetas')
            end
        end)
-------------------------------------|           Utamo Tempo         |----------------------------------------------------|
Module.New ('Utamo Tempo', function(Module)
    if Automaion_State
        and Self.CanCastSpell ("Utamo Tempo")
        then
            Self.Cast ("Utamo Tempo", 200)
        end
    end, false)
-------------------------------------|              Exetas           |----------------------------------------------------|
Module.New('Exetas', function(Module)
    if Automaion_State
        then
            Self.Say ({"Exeta Res", "Exeta Loot", "Exeta Res"}, 40)
        end
    end, false)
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
                    Active_State = "ON:  Utamo Tempo + Res + Loot"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Utamo Tempo + Res + Loot")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Utamo Tempo + Res + Loot"
                    HudUpdateState()
                    print("OFF:  Utamo Tempo + Res + Loot")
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
data.DeActive_State = "OFF:  Utamo Tempo + Res + Loot"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 130, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 130, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------

