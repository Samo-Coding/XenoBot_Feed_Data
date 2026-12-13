--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature   = Creature.GetByID(Self.ID())                       --~ Fixed Local Input, Not to Edit or Change
local HP_Percent = (Self.Health() / Self.MaxHealth()) * 100          --~ Fixed Local Input, Not to Edit or Change

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Alarm Sound          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Automated_Casting = true                                             --~ Auto Play Alarm Sound
Hotkey_Enabled    = 35                                               --~ {END.Button} NO.35 {Registered.Hotkey}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|              Rings             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Normal_R_ID = 25698                                                  --~ Butterfly Ring
-- - - - - - - - - -- ~--------------------: Special.Rings :---------|-~__________________________________________________|
Energy_Ring  = true                                                  --~ Equip Energy Ring if HP% <= {HP_Equip}

--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
---------------------------------------------------~ Hotkeys Register ~---------------------------------------------------|
if not Hotkeys.Register(Hotkey_Enabled)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Enabled .. ") is Valid")
end
---------------------------------------------------~ Hotkeys Register Function ~------------------------------------------|
function pressHandler(key, control, shift)
    if Automated_Casting
        then
        print ("OFF ..  Auto Alarm & Energy Ring\nSpecial Anti Lure System")

        Automated_Casting = false

    else
        print ("ON ..  Auto Alarm & Energy Ring\nSpecial Anti Lure System")

        Automated_Casting = true
    end
end
Hotkeys.AddPressHandler(pressHandler)


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Configuration      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Players_Count = 5,                                      --~ Number of players on screen to execute
}


--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|

-----------------------------------------------| Special Energy Ring  |---------------------------------------------------|
Module.New ('Special Energy Ring', function(Module)
    local Count = 0

    for _, c in Creature.iPlayers(9)
    do
        if c:isAlive()
        and c:isOnScreen()
        then
            Count = Count +1
        end
    end

        if  Automated_Casting
        	and Count >= Configuration.Players_Count
        	then
        		print ("Anti Lure ( WARNING! ) Death Alert\nEquipping Energy Ring for 1 Second ..")

        		alert()

        		if Self.ItemCount (3051) > 0 --~ Energy Ring
        		and Self.Ring().id ~= 3088 --~ Equiped Energy Ring
        		then
        			Module.Stop ("Normal Ring")
        			Self.Equip (3051, "ring") --~ Energy Ring
        		end
        		wait (10000)  --~ Wait 1 Second
        		Module.Start ("Normal Ring")
        	end
        end)
-----------------------------------------------| Normal Ring Equipper |---------------------------------------------------|
Module.New ('Normal Ring', function(Module)
	if Self.ItemCount (Normal_R_ID) > 0 --~ Energy Ring
	and Self.Ring().id ~= Normal_R_ID --~ Equiped Energy Ring
	then
		Self.Equip (Normal_R_ID, "ring") --~ Butterfly Ring
	end
end)

--Self.Equip (Normal_R_ID, "ring") --~ Butterfly Ring