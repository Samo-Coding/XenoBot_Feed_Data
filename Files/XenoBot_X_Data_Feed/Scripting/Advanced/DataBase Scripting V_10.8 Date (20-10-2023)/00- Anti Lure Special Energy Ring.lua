--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature   = Creature.GetByID(Self.ID())                       --~ Fixed Local Input, Not to Edit or Change
local HP_Percent = (Self.Health() / Self.MaxHealth()) * 100          --~ Fixed Local Input, Not to Edit or Change

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Alarm Sound          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Auto_Alarm     = true                                                --~ Auto Play Alarm Sound
Hotkey_Enabled = 35                                                  --~ {END.Button} NO.35 {Registered.Hotkey}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|              Rings             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Normal_R_ID = 25698                                                  --~ Butterfly Ring
-- - - - - - - - - -- ~--------------------: Special.Rings :---------|-~__________________________________________________|
Energy_Ring  = true                                                  --~ Equip Energy Ring if HP% <= {HP_Equip}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
HP_Equip  = 55                                                       --~ HP% Percent to Equip Energy Ring
HP_Dequip = 75                                                       --~ HP% Percent to Unequip Energy Ring
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Without setting {Energy_Ring_HP [Safer, Dequiper]} limits numbers, BOTH {Special_Rings} module won't be performed.
--NOTE: Even if you won't use {Energy_Ring}, you'll also have to set the HP {Percent_Edge} of rings, for {Dwarven_Ring}.
--NOTE: Don't let any those above IDs are empty, you if you don't have a specific item, just put NINEs -> 99999 (Infinity).
--NOTE: Remove its module if you won't use rings.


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
        print ("OFF ..  Auto Alarm & Energy Ring\nSpecial Anti Lure System")

        Auto_Alarm = false

    else
        print ("ON ..  Auto Alarm & Energy Ring\nSpecial Anti Lure System")

        Auto_Alarm = true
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
      Monsters_List = {"Monster Name_1", "Monster Name_2"}    --~ Names of Monsters_List to play sound alarm
}


--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|

-----------------------------------------------| Runner      |------------------------------------------------------------|
Module.New ('Safer Energy Ring',    function(Module)
    if Energy_Ring
        and Creature:HealthPercent() <= HP_Equip
        and Self.ItemCount (3051) > 0 --~ Energy Ring
        and Self.Ring().id ~= 3088    --~ Equiped Energy Ring
        then
        print ("Safer { Energy Ring } Enabled ..")

        Self.Equip (3051, "ring")     --~ Energy Ring

    elseif Energy_Ring
        and Creature:HealthPercent() >= HP_Dequip
        and Self.ItemCount (Normal_R_ID) > 0
        and Self.Ring().id ~= Normal_R_ID
        then
        Self.Equip (Normal_R_ID, "ring")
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

            if  Auto_Alarm
            and creature:isValid()
            and creature:isAlive()
            and Count >= Configuration.Creatures_Count
            then
            print ("Anti Lure ( WARNING! ) Death Alert\nEquipping Energy Ring for 1 Second ..")

            alert()

            Module.Stop ("Safer Energy Ring")

            if Self.ItemCount (3051) > 0   --~ Energy Ring
                and Self.Ring().id ~= 3088 --~ Equiped Energy Ring
                then
                print ("Safer { Energy Ring } Enabled ..")

                Self.Equip (3051, "ring")  --~ Energy Ring
            end

            wait (1000)  --~ Wait 1 Second

            Module.Start ("Safer Energy Ring")
            end
        end
    end
end)

--[[
______________________________________________________________|
Modification Date :
__________________|

XenoBot DataBase Scripting..

Editied on:
-----------
Sunday, April 4, 2021 6:30 PM

Version_Code: 10.5 Parallel_ADVANCED Modulation.


______________________________________________________________|
Personal Contacts :
__________________|

Facebook : /Hassan.El3tar
Twitter  : /HassanEl3tar
Instagram: /Hassan.El3tar
Google+  : +HassanEl3tar
Linkedin : /in/HassanEl3tar

WhatsApp : +2001092072254

Yahoo    : Hassan.El3tar@yahoo.com
Gmail    : Hassan.Al3tar@Gmail.com
OutLook  : Hassan.El3tar@OutLook.com


__________________________________________________________________________________________________________________________|
Created.By :  Samoxx
_____________________:\>

© 2016-2018 Hassan El3tar (Samoxx), ALL RIGHTS RESERVED,
            FOR PERSONAL USE ONLY, NO OTHER PERMISSIONS GRANTED.

--]]
