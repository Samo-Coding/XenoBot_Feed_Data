--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Targeting & Luring       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Auto_Luring   = true                                                 --~ Automatic Luring Monsters While Hunting
Monster_Range = 9                                                    --~ Range of Targetable Monsters which are in Screen
-- - - - - - - - - -- ~------------------: Targeting :---------------|-~__________________________________________________|
Start_Targeting_Count = 2                                            --~ Amount of Monsters to Start Targeting
Stop_Targeting_Count  = 1                                            --~ Amount of Monsters to Stop Targeting

-----------------------------------------------| Luring      |------------------------------------------------------------|
Module.New ('Luring', function(Module)
	if Auto_Luring
		and (#Self.GetTargets(Monster_Range) >= Start_Targeting_Count)
		then
		Targeting.Start()

	elseif Auto_Luring
		and (#Self.GetTargets(Monster_Range) < Stop_Targeting_Count)
		then
		Targeting.Stop()
	end
	end)

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Leaving_X |------------------------------|
    if Label == "Leaving_1"
    	or Label == "Leaving_2"
    	or Label == "Leaving_3"
        or Label == "Leaving_4"
        or Label == "Leaving_5"
    	then
    	Module.Stop ('Luring')
    	Targeting.Start()
------------> F ~--------------| Leaving_X_Func |-------------------------|
        elseif Label == "Leaving_1_Func"
        	or Label == "Leaving_2_Func"
        	or Label == "Leaving_3_Func"
            or Label == "Leaving_4_Func"
            or Label == "Leaving_5_Func"
        	then
        	Module.Stop ('Luring')
        	Targeting.Start()
------------> F ~--------------| Leave_Hunt |-----------------------------|
        elseif Label == "Leave_Hunt"
        	then
        	Module.Stop ('Luring')
        	Targeting.Start()
------------> F ~--------------| Start_Hunt |-----------------------------|
        elseif Label == "Start_Hunt"
        	then
        	Module.Start ('Luring')
        end
    end
