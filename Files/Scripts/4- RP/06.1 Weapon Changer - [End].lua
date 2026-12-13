--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Special.Shield :--------|-~__________________________________________________|
Bow_ID = 28718                                                       --~ The Bow_ID Weapon     - (Falcon Bow)
Crossbow_ID = 20087                                                  --~ The Crossow_ID Weapon - (Umbral Master Crossbow)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Hotkey Function      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Automaion_State = false                                              --~ Automatic Hotkey Performance and Auto Execution.
Hotkey_Controller = 35                                               --~ {END.Button} NO.35 {Registered.Hotkey}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|   Ambient Configuration |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Creatures_Count_1 = 1,                                    --~ Number == of monsters to start execution - Crossbow
      Creatures_Count_2 = 2,                                    --~ Number >= of monsters to start execution - Bow
--____________________________________________________________|___________________________________________________________|
      Radius_Range    = 9,                                    --~ Radius_Range distance to consider monsters in count.
}
--________________________________________________________________________________________________________________________|

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|
-----------------------------------------------| Weapon Changer  |--------------------------------------------------------|
Module.New ('Weapon Changer', function(Module)
    local Count = 0

    for _, c in Creature.iMonsters(Configuration.Radius_Range)
    do
        if c:isAlive()
        and c:isOnScreen()
        then
            Count = Count +1
        end
    end
            if  Automaion_State
            and Count <= Configuration.Creatures_Count_1
            then
                while Self.Weapon().id ~= Crossbow_ID
                    and Self.ItemCount (Crossbow_ID) > 0
                    do Self.Equip (Crossbow_ID, "weapon")
                    end

                elseif Automaion_State
                    and Count >= Configuration.Creatures_Count_2
                    then
                        while Self.Weapon().id ~= Bow_ID
                            and Self.ItemCount (Bow_ID) > 0
                            do Self.Equip (Bow_ID, "weapon")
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
                    Active_State = "ON:  Weapon Changer"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Weapon Changer")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Weapon Changer"
                    HudUpdateState()
                    print("OFF:  Weapon Changer")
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
data.DeActive_State = "OFF:  Weapon Changer"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 150, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 150, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------