--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Ambients      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_Percent  = 10                                         --~ Minimun amount of mana percentage ratio to shoot runes.
-- - - - - - - - - -- ~-------------: Counts :-------------|-~______________________________________________________________|
Area_Monster_Count = 2                                     --~ Minimum amount of monsters on screen for shooting area rune.
Special_Monster_Count = 1                                  --~ Minimun amount of monster on screen for shooting special rune.
-- - - - - - - - - -- ~-------------: Ranges :-------------|-~______________________________________________________________|
Players_Range = 9                                          --~ The space range radius among your Self.Position and players.
Monster_Range = 9                                          --~ The space range radius among your Self.Position and monsters.
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=| Special Monster List |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Targets_1 = {"Blightwalker", "Betrayed Wraith", "Nightmare", "Lost Soul", "Phantasm", "Undead Dragon", "Black Sphinx Acolyte",
             "Skeleton Elite Warrior"}
-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -|
Targets_2 = {"Plaguesmith", "Dark Torturer", "Demon Outcast", "Hellhound", "Juggernaut", "Energy Elemental",
            "Defiler", "Son Of Verminor", "Sphinx", "Crypt Warden", "Cobra Vizier", "Cobra Assassin", "Cobra Scout",
            "Hellflayer", "Burning Gladiator", "Priestess Of The Wild Sun"}
--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Runes_ID      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Rune_1_ID = 3158                                           --~ Icicle Rune       --~ Special Rune.
Rune_2_ID = 3155                                           --~ Sudden Death Rune --~ Special Rune.
Rune_3_ID = 3161                                           --~ Avalanche Rune    --~ Area Rune.
--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Control       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~-------------: Settings :-----------|-~______________________________________________________________|
Hotkey_Controller = 33                                     --~ {PageUp_33.Button} - {Registered.Hotkey}.
Automaion_State = false                                    --~ Operated automatically {Performence, Action and Ecxecution}.
-- - - - - - - - - -- ~-------------: Options :------------|-~______________________________________________________________|
Multi_Floor  = false                                       --~ Involving several floor parts to considered PVP {Above/Below}.
Ignore_Party = true                                        --~ If you want to ignore players who are your in party friends.
--__________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Functions |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--__________________________________________________________________________________________________________________________|
---------------------------------------------------------| Smart Advanced Mage Shooter [1] |_Area.Rune_3.Attacking-SM.ON----|
Module.New ('Smart Advanced Mage Shooter [1]', function(Module)
    if Automaion_State                                                   --~ Hotkey:  Performence Action and Ecxecution.
        and Self.TargetID() ~= 0                                         --~ Target:  Is ON and attacking Monsters.
        and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())     --~ Mana:    Minimun Amount of Mana %.
        and Self.isAreaPvPSafe(Players_Range, Multi_Floor, Ignore_Party) --~ Mode:    Safe.Mode.PVP:OFF (Ignore Players).
        and #Self.GetTargets(Monster_Range) >= Area_Monster_Count        --~ Ambient: Range = 9 & Count >= 2.
        then
            Self.UseItemWithTarget(Rune_3_ID)                            --~ Rune: Avalanche Rune
        end
    end)
---------------------------------------------------------| Smart Advanced Mage Shooter [2] |_Special.Rune.Attacking-SM.OFF--|
Module.New ('Smart Advanced Mage Shooter [2]', function(Module)
    local c = Creature.GetByID(Self.TargetID())
    
    if Automaion_State                                                       --~ Hotkey:  Performence Action and Ecxecution.
        and Self.TargetID() ~= 0                                             --~ Target:  Is ON and attacking Monsters.
        and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())         --~ Mana:    Minimun Amount of Mana %.
        and not Self.isAreaPvPSafe(Players_Range, Multi_Floor, Ignore_Party) --~ Mode:    Safe.Mode.PVP:ON (Consider Players).
        and #Self.GetTargets(Monster_Range) >= Special_Monster_Count         --~ Ambient: Range = 9 & Count >= 1.
        then
            if table.contains(Targets_1, c:Name())
                then
                    Self.UseItemWithTarget(Rune_1_ID)
                elseif table.contains(Targets_2, c:Name())
                    then
                        Self.UseItemWithTarget(Rune_2_ID)
                    end
                end
            end)
---------------------------------------------------------| Smart Advanced Mage Shooter [3] |_Special.Rune.Attacking-Single--|
Module.New ('Smart Advanced Mage Shooter [3]', function(Module)
    local c = Creature.GetByID(Self.TargetID())
    
    if Automaion_State                                                       --~ Hotkey:  Performence Action and Ecxecution.
        and Self.TargetID() ~= 0                                             --~ Target:  Is ON and attacking Monsters.
        and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())         --~ Mana:    Minimun Amount of Mana %.
        and #Self.GetTargets(Monster_Range) == Special_Monster_Count         --~ Ambient: Range = 9 & Count == 1.
        then
            if table.contains(Targets_1, c:Name())
                then
                    Self.UseItemWithTarget(Rune_1_ID)
                elseif table.contains(Targets_2, c:Name())
                    then
                        Self.UseItemWithTarget(Rune_2_ID)
                    end
                end
            end)
--__________________________________________________________________________________________________________________________|
-----------------------------------------------| Hotkeys Register     |-----------------------------------------------------|
if not Hotkeys.Register(Hotkey_Controller)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Controller .. ") is Valid")
end
--__________________________________________________________________________________________________________________________|
-----------------------------------------------|    Press Handler     |-----------------------------------------------------|
function pressHandler(key, control, shift)
    if key == Hotkey_Controller
        then
            if Automaion_State == false
                then
                    Active_State = "ON:   S.A.M.S - Special [AVA] - [MF.F]"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  S.A.M.S - Special [AVA] - [MF.F]")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  S.A.M.S - Special [AVA] - [MF.F]"
                    HudUpdateState()
                    print("OFF:  S.A.M.S - Special [AVA] - [MF.F]")
                    Automaion_State = false
                end
            end
        end
--__________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
-----------------------------------------------|
local HUDData = {}
local data = {}
HUDData = data
local colorA = {r=0, g=255, b=0}  --~ Green Color
local colorD = {r=255, g=0, b=0}  --~ Red Color
data.Active_State   = ""
data.DeActive_State = "OFF:  S.A.M.S - Special [AVA] - [MF.F]"
----------------------------------------------------------------------------------------------------------------------------|
data.Active   = HUD.CreateTextDisplay(10, 360, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 360, data.DeActive_State, colorD.r, colorD.g, colorD.b)
----------------------------------------------------------------------------------------------------------------------------|
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
----------------------------------------------------------------------------------------------------------------------------|
