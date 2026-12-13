--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Alarm Sound          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Auto_Alarm     = true                                                --~ Auto Open Next Backpack ?
Hotkey_Enabled = 46                                                  --~ {DELETE.Button} NO.46 {Registered.Hotkey}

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
        print ("OFF ..  'Auto Alarm'")

        Auto_Alarm = false

    else
        print ("ON ..  'Auto Alarm'")

        Auto_Alarm = true
    end
end
Hotkeys.AddPressHandler(pressHandler)


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Configuration      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Creatures_Count = 1,                                    --~ Number of monsters to play alarm
--____________________________________________________________|___________________________________________________________|
      Radius_Range    = 9,                                    --~ Radius_Range distance to consider monsters
--____________________________________________________________|___________________________________________________________|
      Monsters_List = {"Grand Commander Soeren", "Preceptor Lazare", "Grand Chaplain Gaunder", "Grand Canon Dominus"}
      --~ Names of Monsters_List to play sound alarm
}
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

Module.New ('Monster Alarm', function(Module)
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
            and not Self.isInPz()
            then
                alert()
            end
        end
    end
end)