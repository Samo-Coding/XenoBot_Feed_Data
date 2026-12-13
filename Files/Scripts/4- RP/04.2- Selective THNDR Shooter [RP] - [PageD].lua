--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Spells Index List       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Rune_ID = 3202                                                       --~ The Rune_ID to shot with san damage, Thunderstorm.
Area_Spells_list     = {"Exevo Mas San"}                             --~ Spells arranged from the strongest to the weakest
Targeted_Spells_list = {"Exori Gran Con", "Exori Con"}               --~ Spells arranged from the strongest to the weakest
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Self Mana Percent       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_Percent  = 10                                                   --~ Minimun amount of mana percentage ratio to cast
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 34                                               --~ {PageDown_34.Button} - {Registered.Hotkey}
------------------------------------|          Performenance         |----------------------------------------------------
Automaion_State = false                                              --~ Automatic Operation and Execution of Module
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|   Ambient Configuration |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Creatures_Count_1 = 2,                                    --~ Number == of monsters to cast Targeted_Spells_list
      Creatures_Count_2 = 2,                                    --~ Number >= of monsters to cast Area_Spells_list
--____________________________________________________________|___________________________________________________________|
      Radius_Range    = 9,                                    --~ Radius_Range distance to consider monsters in count.
--________________________________________________________________________________________________________________________|
}
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|       Functions & Modules      |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--________________________________________________________________________________________________________________________|
------------------------------------|      Selective THNDR Shooter [RP]    |----------------------------------------------------|
Module.New ('Selective THNDR Shooter [RP]', function(Module)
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
                and Count >= Configuration.Creatures_Count_2
                and #Self.GetTargets(3) >= Configuration.Creatures_Count_2
                and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
                then
                    for spellIndex = 1, #Area_Spells_list
                    do
                        Self.Cast(Area_Spells_list[spellIndex])
                        wait (100)
                        Self.UseItemWithTarget(Rune_ID)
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
                    Active_State = "ON:  Selective THNDR Shooter [RP]"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Selective THNDR Shooter [RP]")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Selective THNDR Shooter [RP]"
                    HudUpdateState()
                    print("OFF:  Selective THNDR Shooter [RP]")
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
data.DeActive_State = "OFF:  Selective THNDR Shooter [RP]"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 110, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 110, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------