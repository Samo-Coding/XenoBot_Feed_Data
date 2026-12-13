--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Alarm Sound          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Auto_Alarm     = true                                                --~ Auto Play Alarm Sound
Hotkey_Enabled = 35                                                  --~ {END.Button} NO.35 {Registered.Hotkey}

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

---------------------------------------------------~ Hotkeys Register ~---------------------------------------------------|
if not Hotkeys.Register(Hotkey_Enabled)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Enabled .. ") is Valid")
end
---------------------------------------------------~ Hotkeys Register Function ~------------------------------------------|
function pressHandler(key, control, shift)
    if Auto_Alarm
        then
        print ("OFF ..  Auto Alarm & Escaper\nAnti Lure System")

        Auto_Alarm = false

    else
        print ("ON ..  Auto Alarm & Escaper\nAnti Lure System")

        Auto_Alarm = true
    end
end
Hotkeys.AddPressHandler(pressHandler)


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Configuration      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Creatures_Count = 10,                                   --~ Number of monsters to play alarm
--____________________________________________________________|___________________________________________________________|
      Radius_Range    = 9,                                    --~ Radius_Range distance to consider monsters
--____________________________________________________________|___________________________________________________________|
      Monsters_List = {"Juggernaut"}                          --~ Names of Monsters_List to play sound alarm
}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~~==~=|    Runner    |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Runner = true                                                        --~ Do {Runner_Spell} on Leave Hunting
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
Runner_Spell = "Utani Tempo Hur"                                     --~ Charge
-- - - - - - - - - -- ~--------------------: Spells' Manas :---------|-~__________________________________________________|
Runner_Mana = 100                                                    --~ 100

--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|

-----------------------------------------------| Runner      |------------------------------------------------------------|
Module.New ('Runner', function(Module)
    if Runner
        and not Self.isInPz()
        and not Self.isHasted() 
        and Self.CanCastSpell (Runner_Spell)
        then
        Self.Cast (Runner_Spell, Runner_Mana)
    end
    end, false)
-----------------------------------------------| Anti Lure  |-------------------------------------------------------------|
Module.New ('Anti Lure', function(Module)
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

            if  Auto_Alarm
            and creature:isValid()
            and creature:isAlive()
            and Count >= Configuration.Creatures_Count
            then
            print ("Anti Lure ( WARNING! ) Death Alert\nRunning Away for 10 Seconds ..")

            alert()

            Module.Start ("Runner")
            Targeting.Stop()
            Walker.Start()
            Looter.Stop()

            wait(10000)  --~ Waiting for 10 Seconds

            Module.Stop ("Runner")
            Targeting.Start()
            Walker.Start()
            Looter.Start()
            end
        end
    end
end)