--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature   = Creature.GetByID(Self.ID())                       --~ Fixed Local Input, Not to Edit or Change
local HP_Percent = (Self.Health() / Self.MaxHealth()) * 100          --~ Fixed Local Input, Not to Edit or Change
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Alarm Sound          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Auto_Execution = true                                                --~ Auto Execution and Performance
Hotkey_Enabled = 35                                                  --~ {END.Button} NO.35 {Registered.Hotkey}
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Special.Shield :--------|-~__________________________________________________|
Magic_Shield  = true                                                  --~ Equip Energy Ring if HP% <= {HP_Magic_Shield}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
HP_Magic_Shield = 55                                                 --~ HP% Percent to Equip Energy Ring
HP_Exana_Shield = 75                                                 --~ HP% Percent to Unequip Energy Ring
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Without setting {Magic_Shield_HP [Safer, Dequiper]} limits numbers, BOTH {Special_Rings} module won't be performed.
--NOTE: Even if you won't use {Magic_Shield}, you'll also have to set the HP {Percent_Edge}.
--NOTE: Don't let any those above IDs are empty, you if you don't have a specific item, just put NINEs -> 99999 (Infinity).
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
---------------------------------------------------~ Hotkeys Register ~---------------------------------------------------|
if not Hotkeys.Register(Hotkey_Enabled)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Enabled .. ") is Valid")
end
---------------------------------------------------~ Hotkeys Register Function ~------------------------------------------|
function pressHandler(key, control, shift)
    if Auto_Execution
        then
        print ("OFF ..  Auto Execution & Magic Shield\nSpecial Anti Lure System")

        Auto_Execution = false

    else
        print ("ON ..  Auto Execution & Magic Shield\nSpecial Anti Lure System")

        Auto_Execution = true
    end
end
Hotkeys.AddPressHandler(pressHandler)


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Configuration      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Creatures_Count = 5,                                    --~ Number of monsters to play alarm
--____________________________________________________________|___________________________________________________________|
      Radius_Range    = 9,                                    --~ Radius_Range distance to consider monsters
--____________________________________________________________|___________________________________________________________|
      Monsters_List = {"", "", "", "", ""}                    --~ Names of Monsters_List to Execute.
}


--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|

-----------------------------------------------| Magic Shield |-----------------------------------------------------------|
Module.New ('Magic Shield',      function(Module)
    if Magic_Shield
        and Creature:HealthPercent() <= HP_Magic_Shield
        and Self.CanCastSpell ("Utamo Vita")
        and not Self.isManaShielded()
        then
        print ("Safer [Magic Shield] Enabled ..")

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
Module.New ('Special Anti Lure', function(Module)
    local Count = 0

    for _, c in Creature.iMonsters(Configuration.Radius_Range)
    do
        if c:isAlive()
        and c:isOnScreen()
        then
            Count = Count +1
        end
    end

    for name, creature in Creature.iMonsters()
    do
        if table.contains(Configuration.Monsters_List, name)
        then

            if  Auto_Execution
            and creature:isValid()
            and creature:isAlive()
            and Count >= Configuration.Creatures_Count
            then
            print ("Anti Lure ( WARNING! ) Death Alert\nMagic Shield Enabled for 1 Second ..")

            Module.Stop ("Magic Shield")

            if Self.CanCastSpell ("Utamo Vita")
                and not Self.isManaShielded()
                then
                print ("Safer [Magic Shield] Enabled ..")

                Self.Cast ("Utamo Vita", 50)
            end

            wait (1000)  --~ Wait 1 Second

            Module.Start ("Magic Shield")
            end
        end
    end
end)

