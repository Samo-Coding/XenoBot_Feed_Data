--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature   = Creature.GetByID(Self.ID())                       --~ Fixed Local Input, Not to Edit or Change
local HP_Percent = (Self.Health() / Self.MaxHealth()) * 100          --~ Fixed Local Input, Not to Edit or Change
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Special.Shield :--------|-~__________________________________________________|
Magic_Shield  = true                                                  --~ Equip Energy Ring if HP% <= {HP_Magic_Shield}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
HP_Magic_Shield = 65                                                 --~ HP% Percent to Start Magic Shield (Utamo Vita).
HP_Exana_Shield = 90                                                 --~ HP% Percent to Start Magic Shield (Exana Vita).
Time_In_milleseconds = 6000                                          --~ The Time_In_milleseconds of Anti-Lure Magic Sheild
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Hotkey Function      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Auto_Execution = true                                                --~ Automatic Hotkey Performance and Auto Execution.
Hotkey_Enabled = 35                                                  --~ {END.Button} NO.35 {Registered.Hotkey}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Without setting {HP_Magic_Shield/HP_Exana_Shield} limits numbers, BOTH modules won't be performed.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|   Ambient Configuration |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Creatures_Count = 5,                                    --~ Number of monsters to start execution.
--____________________________________________________________|___________________________________________________________|
      Radius_Range    = 9,                                    --~ Radius_Range distance to consider monsters in count.
}
--________________________________________________________________________________________________________________________|

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|
-----------------------------------------------| Magic Shield |-----------------------------------------------------------|
Module.New ('Magic Shield', function(Module)
    if Magic_Shield
        and Creature:HealthPercent() <= HP_Magic_Shield
        and Self.CanCastSpell ("Utamo Vita")
        and not Self.isManaShielded()
        then
        Self.Cast ("Utamo Vita", 50)

    elseif Magic_Shield
        and Creature:HealthPercent() >= HP_Exana_Shield
        and Self.CanCastSpell ("Exana Vita")
        and Self.isManaShielded()
        and Self.isInFight()
        and not Self.isInPz()
        then
        Self.Cast ("Exana Vita", 50)
    end
    end)
-----------------------------------------------| Anti Lure  |-------------------------------------------------------------|
Module.New ('Special Anti-Lure', function(Module)
    local Count = 0

    for _, c in Creature.iMonsters(Configuration.Radius_Range)
    do
        if c:isAlive()
        and c:isOnScreen()
        then
            Count = Count +1
        end
    end
            if  Auto_Execution
            and Count >= Configuration.Creatures_Count
            and Self.CanCastSpell ("Utamo Vita")
            and not Self.isManaShielded()
            then

                print ("Automatic Anti-Lure System Enabled\nMagic Shield for Seconds ..")

                Module.Stop ("Magic Shield")

                Self.Cast ("Utamo Vita", 50)

                wait (Time_In_milleseconds)

                Module.Start ("Magic Shield")
            end
        end)
---------------------------------------------------~ Hotkeys Register ~---------------------------------------------------|
if not Hotkeys.Register(Hotkey_Enabled)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Enabled .. ") is Valid")
end
---------------------------------------------------~ Hotkeys Register Function ~------------------------------------------|
function pressHandler(key, control, shift)
    if Auto_Execution
        then
        print ("OFF ..  Safer Magic Shield\nSpecial Anti-Lure System Disabled ..")

        Auto_Execution = false

    else
        print ("ON ..  Safer Magic Shield\nSpecial Anti-Lure System Enabled ..")

        Auto_Execution = true
    end
end
Hotkeys.AddPressHandler(pressHandler)
