--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature   = Creature.GetByID(Self.ID())                       --~ Fixed Local Input, Not to Edit or Change
local HP_Percent = (Self.Health() / Self.MaxHealth()) * 100          --~ Fixed Local Input, Not to Edit or Change
--________________________________________________________________________________________________________________________|
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
HP_Magic_Shield = 65                                                 --~ HP% Percent to Cast M.Shield (Utamo Vita)
HP_Exana_Shield = 95                                                 --~ HP% Percent to Cast Cancel M.Shield (Exana Vita)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 46                                               --~ {Delete_46.Button} {Registered.Hotkey}
Automaion_State = true                                               --~ Automatic Operation and Execution of Module
-----------------------------------------------| Safer Magic Shield |-----------------------------------------------------|
Module.New ('Safer Magic Shield', function(Module)
    if Automaion_State
        and Creature:HealthPercent() <= HP_Magic_Shield
        and Self.CanCastSpell ("Utamo Vita")
        and not Self.isManaShielded()
        then
        Self.Cast ("Utamo Vita", 50)

    elseif Automaion_State
        and Creature:HealthPercent() >= HP_Exana_Shield
        and Self.CanCastSpell ("Exana Vita")
        and Self.isManaShielded()
        and Self.isInFight()
        and not Self.isInPz()
        then
        Self.Cast ("Exana Vita", 50)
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
                    Active_State = "ON:  Safer Magic Shield"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Safer Magic Shield")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Safer Magic Shield"
                    HudUpdateState()
                    print("OFF:  Safer Magic Shield")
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
data.Active_State   = "ON:  Safer Magic Shield"
data.DeActive_State = ""
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 300, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 300, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------
