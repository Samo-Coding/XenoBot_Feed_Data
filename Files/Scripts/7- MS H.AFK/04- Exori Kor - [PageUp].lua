--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 33                                               --~ {PageUp_33.Button} - {Registered.Hotkey}.
Automaion_State = false                                              --~ Automatic Operation and Execution of Module
--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Ambients      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Spell_Name = "Exori Kor"                                   --~ The Spell_Name to be casted.
-- - - - - - - - - -- ~-------------: Counts :-------------|-~______________________________________________________________|
Monster_Count = 1                                          --~ Minimum amount of monsters on screen for casting spell.
-- - - - - - - - - -- ~-------------: Ranges :-------------|-~______________________________________________________________|
Monster_Range = 9                                          --~ The space range radius among your Self.Position and monsters.
-----------------------------------------------| Exori Kor (Sap Strength) |-----------------------------------------------------------|
Module.New ('Exori Kor (Sap Strength)', function(Module)
    if Automaion_State
        and Self.TargetID() ~= 0
        and #Self.GetTargets(Monster_Range) >= Monster_Count
        and Self.isInFight()
        and not Self.isInPz()
        then
        Self.Cast (Spell_Name, 300)
    end
    Module:Delay(6000)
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
                    Active_State = "ON:  Exori Kor (Sap Strength)"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Exori Kor (Sap Strength)")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Exori Kor (Sap Strength)"
                    HudUpdateState()
                    print("OFF:  Exori Kor (Sap Strength)")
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
data.DeActive_State = "OFF:  Exori Kor (Sap Strength)"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 360, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 360, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------
