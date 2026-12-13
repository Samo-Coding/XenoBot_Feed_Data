--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Spells Index List       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Rune_ID = 3161                                                       --~ The Rune_ID to shot with san damage, Avalanche.
Targeted_Spells_list = {"Exori Gran Con", "Exori Con"}               --~ Spells arranged from the strongest to the weakest.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 34                                               --~ {PageDown_34.Button} - {Registered.Hotkey}.
------------------------------------|          Performenance         |----------------------------------------------------
Automaion_State = true                                               --~ Automatic Operation and Execution of Module.
Multi_Floor  = true                                                  --~ Floor parts to considered PVP {Above/Below}.
------------------------------------|             Ambient            |----------------------------------------------------
Players_Range = 9                                                    --~ Range radius among your Self.Position and players.
Monster_Count_1 = 1                                                  --~ Amount of monsters are shown in screen for Area_Spells_List
Monster_Count_2 = 1                                                  --~ Amount of monsters are shown in screen for Area_Spells_List
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Self Mana Percent       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_Percent  = 10                                                   --~ Minimun amount of mana percentage ratio to cast.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         CH.Demons Respawn      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Demons_1 = true                                                      --~ Allow going to the first demon's respawn ? Center
Demons_2 = false                                                     --~ Allow going to the second demon's respawn ? East
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|   Ambient Configuration |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Creatures_Count_1 = 2,                                    --~ Number == of monsters to cast Targeted_Spells_list.
      Creatures_Count_2 = 2,                                    --~ Number >= of monsters to cast Area_Spells_list.
--____________________________________________________________|___________________________________________________________|
      Radius_Range    = 9,                                    --~ Radius_Range distance to consider monsters in count.
--________________________________________________________________________________________________________________________|
}
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|       Functions & Modules      |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--________________________________________________________________________________________________________________________|
------------------------------------|      Selective Ava Shooter Safe [RP]    |----------------------------------------------------|
Module.New ('Selective Ava Shooter Safe [RP]', function(Module)
    local Count = 0

    for _, c in Creature.iMonsters(Configuration.Radius_Range)
    do
        if c:isAlive()
        and c:isOnScreen(false)
        and c:isReachable()
        and c:isVisible()
        and c:isValid()
        then
            Count = Count +1
        end
    end
            if  Automaion_State
            and Self.TargetID() ~= 0
            and Count < Configuration.Creatures_Count_1
            and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
            then
                for spellIndex = 1, #Targeted_Spells_list
                do
                    Self.Cast(Targeted_Spells_list[spellIndex])
                end

            elseif Automaion_State
                and Self.TargetID() ~= 0
                and Count >= Configuration.Creatures_Count_1
                and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
                and not Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Consider Players
                then
                    for spellIndex = 1, #Targeted_Spells_list
                    do
                        Self.Cast(Targeted_Spells_list[spellIndex])
                    end

            elseif Automaion_State
                and Self.TargetID() ~= 0
                and Count >= Configuration.Creatures_Count_2
                and #Self.GetTargets(3) >= Configuration.Creatures_Count_2
                and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
                and Self.isAreaPvPSafe(Players_Range, Multi_Floor) --~ Consider Players
                then
                    Self.Cast("Exevo Mas San", 160)
                    Self.UseItemWithTarget(Rune_ID)
                end
            end)
--________________________________________________________________________________________________________________________|
Module.New ('Targted Damage [RP]', function(Module)
    if  Automaion_State
    and Self.TargetID() ~= 0
    and #Self.GetTargets(9) >= 1
    and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
    then           
        for spellIndex = 1, #Targeted_Spells_list
        do
            Self.Cast(Targeted_Spells_list[spellIndex])
        end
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
                    Active_State = "ON:  Selective Ava Shooter Safe [RP]"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Selective Ava Shooter Safe [RP]")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Selective Ava Shooter Safe [RP]"
                    HudUpdateState()
                    print("OFF:  Selective Ava Shooter Safe [RP]")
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
data.Active_State   = "ON:  Selective Ava Shooter Safe [RP]"
data.DeActive_State = ""
-------------------------------------------------------------------------------------------------------------------------|
data.Active   = HUD.CreateTextDisplay(10, 300, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 300, data.DeActive_State, colorD.r, colorD.g, colorD.b)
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
                    Module.Stop ('Selective Ava Shooter Safe [RP]')
                    Module.Start ('Targted Damage [RP]')
                end
------------> F ~--------------| Demons_2        |----------------------|
        elseif Label == "Demons_2"
            then
                if Demons_2
                    then
                        Module.Stop ('Selective Ava Shooter Safe [RP]')
                        Module.Start ('Targted Damage [RP]')
                    end
------------> F ~--------------|End/Skip Demons_1|----------------------|
        elseif Label == "End Demons_1"
            or Label == "Skip Demons_1"
            then
                Module.Stop ('Targted Damage [RP]')
                Module.Start ('Selective Ava Shooter Safe [RP]')
------------> F ~--------------|End/Skip Demons_2|----------------------|
        elseif Label == "End Demons_2"
            or Label == "Skip Demons_2"
            then
                Module.Stop ('Targted Damage [RP]')
                Module.Start ('Selective Ava Shooter Safe [RP]')
            end
        end