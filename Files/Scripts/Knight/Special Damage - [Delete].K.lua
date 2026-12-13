--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Spells Index List       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Area_Spells_List     = {"Exori Gran", "Exori"}                       --~ Spells arranged from the strongest to the weakest
Targeted_Spells_List = {"Exori Gran Ico", "Exori Ico"}               --~ Spells arranged from the strongest to the weakest

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Ambient            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Monster_Range = 1                                                    --~ Minimun Monsters_Range for execution >=
Monster_Count = 1                                                    --~ Minimun Monsters_Count for execution >=
Mana_Percent  = 10                                                   --~ Minimun amount of mana percentage ratio to cast
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 46                                               --~ {Delete_33.Button}   {Registered.Hotkey}
Automated_Casting = false                                            --~ Automatic Operation and Execution

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Configuration     |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Monster_Count = 1,                                      --~ Number of monsters to play alarm
--____________________________________________________________|___________________________________________________________|
      Monster_Range  = 1,                                     --~ Monster_Range distance to consider monsters
--____________________________________________________________|___________________________________________________________|
      Monsters_List_1 = {"Dragon"},                           --~ Monsters_List_1 Names to Execute Special Area Damage
      Monsters_List_2 = {"Dragon Lord"}}                      --~ Monsters_List_1 Names to Execute Special Targted Damage

--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Function |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Special Area Damage', function(Module)
    local Count = 0

    for _, c in Creature.iMonsters(Configuration.Monster_Range)
        do
        if c:isAlive()
            and c:isOnScreen()
            then
            Count = Count +1
        end
    end

    for name, creature in Creature.iMonsters()
        do
        if table.contains(Configuration.Monsters_List_1, name)
            then

            if  Automated_Casting
                and Self.TargetID() ~= 0
                and #Self.GetTargets(Monster_Range) >= Monster_Count
                and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
                then           
                for spellIndex = 1, #Area_Spells_List
                    do
                    Self.Cast(Area_Spells_List[spellIndex])
                end
            end
        end
    end
    end)
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Special Targted Damage', function(Module)
    local Count = 0

    for _, c in Creature.iMonsters(Configuration.Monster_Range)
        do
        if c:isAlive()
            and c:isOnScreen()
            then
            Count = Count +1
        end
    end

    for name, creature in Creature.iMonsters()
        do
        if table.contains(Configuration.Monsters_List_2, name)
            then

            if  Automated_Casting
                and Self.TargetID() ~= 0
                and #Self.GetTargets(Monster_Range) >= Monster_Count
                and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
                then           
                for spellIndex = 1, #Targeted_Spells_List
                    do
                    Self.Cast(Targeted_Spells_List[spellIndex])
                end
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

        if Automated_Casting
            then
            print ("OFF ..  'Special Damage'")
            Automated_Casting = false
        else
            print ("ON  ..  'Special Damage'")
            Automated_Casting = true
        end
    end
end
--________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------| 





