--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Spells Index List       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Spells_List = {"Exori Gran Ico", "Exori Ico"}                        --~ Spells arranged from the strongest to the weakest
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Ambient            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Monster_Range = 1                                                    --~ Minimun Monsters_Range for execution >=
Monster_Count = 1                                                    --~ Minimun Monsters_Count for execution >=
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Smart.Rune.Shooter      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_Percent  = 10                                                   --~ Minimun amount of mana percentage ratio to cast
Targets_1 = {"Blightwalker", "Betrayed Wraith", "Nightmare", "Lost Soul"}                --~ Creatures' Targets_1 for shooting Rune_1_ID
Targets_2 = {"Plaguesmith", "Dark Torturer", "Demon Outcast", "Hellhound", "Juggernaut", "Energy Elemental"} --~ Creatures' Targets_2 for shooting Rune_2_ID
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Runes              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Rune_1_ID = 3158                                                     --~ Icicle Rune
Rune_2_ID = 3155                                                     --~ Sudden Death Rune
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 45                                               --~ {Insert_45.Button}   {Registered.Hotkey}
Automaion_State = false                                              --~ Automatic Operation and Execution
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Function |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('T.Damage & [SD, Iceicle]', function(Module)
    local c = Creature.GetByID(Self.TargetID())

    if  Automaion_State
    and Self.TargetID() ~= 0
    and #Self.GetTargets(Monster_Range) >= Monster_Count
    and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
    then           
        for spellIndex = 1, #Spells_List
        do
            Self.Cast(Spells_List[spellIndex])
        end
    elseif
        Automaion_State
        and Self.TargetID() ~= 0
        then
            if c:DistanceFromSelf() > 1
                then
                    if table.contains(Targets_1, c:Name())
                        then
                            Self.UseItemWithTarget(Rune_1_ID)

                        elseif table.contains(Targets_2, c:Name())
                            then
                                Self.UseItemWithTarget(Rune_2_ID)
                            end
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
                    Active_State = "ON:   T.Damage & [SD, Iceicle]"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  T.Damage & [SD, Iceicle]")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  T.Damage & [SD, Iceicle]"
                    HudUpdateState()
                    print("OFF:  T.Damage & [SD, Iceicle]")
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
data.DeActive_State = "OFF:  T.Damage & [SD, Iceicle]"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 320, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 320, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------