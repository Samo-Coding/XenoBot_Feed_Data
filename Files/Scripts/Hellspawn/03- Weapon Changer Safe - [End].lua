--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Special.Weapon :--------|-~__________________________________________________|
Bow_ID = 28718                                                       --~ The Bow_ID Weapon - (Falcon Bow)
Crossbow_ID = 20087                                                  --~ The Crossow_ID Weapon - (Umbral Master Crossbow)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 35                                               --~ {End_34.Button} - {Registered.Hotkey}.
------------------------------------|          Performenance         |----------------------------------------------------
Automaion_State = true                                               --~ Automatic Operation and Execution of Module.
Multi_Floor  = true                                                  --~ Floor parts to considered PVP {Above/Below}.
------------------------------------|             Players            |----------------------------------------------------
Players_Range = 9                                                    --~ Range radius among your Self.Position and players.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         CH.Demons Respawn      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Demons_1 = true                                                      --~ Allow going to the first demon's respawn ? Center
Demons_2 = false                                                     --~ Allow going to the second demon's respawn ? East
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|   Ambient Configuration |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Creatures_Count_1 = 1,                                  --~ Number == of monsters to start execution - Crossbow
      Creatures_Count_2 = 2,                                  --~ Number >= of monsters to start execution - Bow
--____________________________________________________________|___________________________________________________________|
      Radius_Range    = 9,                                    --~ Radius_Range distance to consider monsters in count.
}
--________________________________________________________________________________________________________________________|

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|
-----------------------------------------------| Weapon Changer Safe  |--------------------------------------------------------|
Module.New ('Weapon Changer Safe', function(Module)
    local Count = 0

    for _, c in Creature.iMonsters(Configuration.Radius_Range)
    do
        if c:isAlive()
        and c:isOnScreen(false)
        and c:isReachable()
        then
            Count = Count +1
        end
    end
            if  Automaion_State
            and Count < 1
            then
                while Self.Weapon().id ~= Crossbow_ID
                    and Self.ItemCount (Crossbow_ID) > 0
                    do Self.Equip (Crossbow_ID, "weapon")
                    end

            elseif Automaion_State
                and Count >= 1
                and not Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Consider Players
                then
                    while Self.Weapon().id ~= Crossbow_ID
                        and Self.ItemCount (Crossbow_ID) > 0
                        do Self.Equip (Crossbow_ID, "weapon")
                        end

            elseif Automaion_State
                and Count == 1
                and Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Consider Players
                then
                    while Self.Weapon().id ~= Crossbow_ID
                        and Self.ItemCount (Crossbow_ID) > 0
                        do Self.Equip (Crossbow_ID, "weapon")
                        end

            elseif Automaion_State
                and Count >= 2
                and Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Consider Players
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
                    Active_State = "ON:  Weapon Changer Safe"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Weapon Changer Safe")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Weapon Changer Safe"
                    HudUpdateState()
                    print("OFF:  Weapon Changer Safe")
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
data.Active_State   = "ON:  Weapon Changer Safe"
data.DeActive_State = ""
-------------------------------------------------------------------------------------------------------------------------|
data.Active   = HUD.CreateTextDisplay(10, 320, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 320, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------|
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Registration :----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| Demons_1        |----------------------|
    if Label == "Demons_1"
        then
            if Demons_1
                then
                    Module.Stop ('Weapon Changer Safe')
                    Self.Equip (Crossbow_ID, "weapon")  
                end
------------> F ~--------------| Demons_2        |----------------------|
        elseif Label == "Demons_2"
            then
                if Demons_2
                    then
                        Module.Stop ('Weapon Changer Safe')
                        Self.Equip (Crossbow_ID, "weapon") 
                    end
------------> F ~--------------|End/Skip Demons_1|----------------------|
        elseif Label == "End Demons_1"
            or Label == "Skip Demons_1"
            then
            Module.Start ('Weapon Changer Safe')
------------> F ~--------------|End/Skip Demons_2|----------------------|
        elseif Label == "End Demons_2"
            or Label == "Skip Demons_2"
            then
            Module.Start ('Weapon Changer Safe')
        end
    end
