--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Spells Index List      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
Area_Spells_List     = {"Exori Gran", "Exori Gran", "Exori"}      --~ Spell index arranged from the strongest to thr weakest
Targeted_Spells_List = {"Exori Gran Ico", "Exori hur"}            --~ Spell index arranged from the strongest to thr weakest
--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Ambient       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Monster_Count = 1                                          --~ Amount of monsters are shown in screen for Area_Spells_List
Players_Range = 8                                          --~ The space range radius among your Self.Position and players
--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Control       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Multi_Floor  = false                                       --~ Involving several floor parts to considered PVP {Above/Below}
Ignore_Party = true                                        --~ If you want to ignore creatures that are your party friends.
-- - - - - - - - - -- ~------------: Settings :------------|-~______________________________________________________________|
Hotkey_Controller = 33                                     --~ {PageUp_33.Button}     {Registered.Hotkey} Enabled by default
Automaion_State = false                                    --~ Operated automatically {Performence, Action and Ecxecution}
--__________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Functions |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
----------------------------------------------------------------------------------------------------------------------------|

---------------------------------------------------------| Smart Shooter [Party] [1] |--------------------------------------|
Module.New ('Smart Shooter [1]', function(Module)
    if  Automaion_State
    and Self.Weapon().id > 0
    and Self.isAreaPvPSafe(Players_Range, Multi_Floor, Ignore_Party) --~ Mode:   Safe.Mode PVP
    and #Self.GetTargets(1) >= Monster_Count                         --~ Target: (Range) = 1 &  (Count) = Monster_Count
    then           
        for spellIndex = 1, #Area_Spells_List
        do
            Self.Cast(Area_Spells_List[spellIndex])
        end
    end
end)
---------------------------------------------------------| Smart Shooter [Party] [2] |--------------------------------------|
Module.New ('Smart Shooter [3]', function(Module)
    if  Automaion_State
    and Self.Weapon().id > 0
    and Self.TargetID() ~= 0                               --~ Mode:   Require Targetting
    and not Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Mode:   Ignore Players
    and #Self.GetTargets(1) >= 1                           --~ Target: (Range) = 1  & (Count) >= 1
    then
        for spellIndex = 1, #Targeted_Spells_List
        do
            Self.Cast(Targeted_Spells_List[spellIndex])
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
                    Active_State = "ON:   Smart Shooter [Party]"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Smart Shooter [Party]")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Smart Shooter [Party]"
                    HudUpdateState()
                    print("OFF:  Smart Shooter [Party]")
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
data.DeActive_State = "OFF:  Smart Shooter [Party]"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 300, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 300, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------