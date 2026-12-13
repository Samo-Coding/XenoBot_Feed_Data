--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Spells Index List       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Spells_List = {"Exevo Mas San"}                                      --~ Spells arranged from the strongest to the weakest
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Ambient            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Monster_Range = 9                                                    --~ Minimun Monsters_Range for execution >= Number
Monster_Count = 1                                                    --~ Minimun Monsters_Count for execution >= Number
Mana_Percent  = 10                                                   --~ Minimun amount of mana percentage ratio to cast
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 35                                               --~ {End_35.Button} - {Registered.Hotkey}
------------------------------------|          Performenance         |----------------------------------------------------
Automaion_State = false                                              --~ Automatic Operation and Execution of Module
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|       Functions & Modules      |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Area San Damage [Hard]', function(Module)
    if  Automaion_State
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
            if Automaion_State == false
                then
                    Active_State = "ON:  Area San Damage [Hard]"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Area San Damage [Hard]")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Area San Damage [Hard]"
                    HudUpdateState()
                    print("OFF:  Area San Damage [Hard]")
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
data.DeActive_State = "OFF:  Area San Damage [Hard]"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 300, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 300, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------