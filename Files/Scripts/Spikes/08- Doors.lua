--============================================[ Door 1 ]============================|==================================================|
Door_1_X_Axis, Door_1_Y_Axis, Door_1_Z_Axis = 32358, 32172, 7                       --~ { Door_1 (X, Y, Z) Axis }
--=====================================================================================================================================|
Door_2_X_Axis, Door_2_Y_Axis, Door_2_Z_Axis = 32356, 32182, 9                       --~ { Door_2 (X, Y, Z) Axis }
--=====================================================================================================================================|
Door_3_X_Axis, Door_3_Y_Axis, Door_3_Z_Axis = 32360, 32218, 7                       --~ { Door_3 (X, Y, Z) Axis }
--=====================================================================================================================================|
Door_4_X_Axis, Door_4_Y_Axis, Door_4_Z_Axis = 32359, 32229, 6                       --~ { Door_4 (X, Y, Z) Axis }
--=====================================================================================================================================|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Door 1  |--------------------------------|
    if Label == "Door 1"
    	then

    	if not Map.IsTileWalkable(Door_1_X_Axis, Door_1_Y_Axis, Door_1_Z_Axis)
    		then
    		print ("Opening Door  [ 1 ] ..")

    		Self.UseItemFromGround(Door_1_X_Axis, Door_1_Y_Axis, Door_1_Z_Axis)
        else
            print ("The Door [ 1 ] is Already Opened Successfully")
        end
------------> F ~--------------| Door 2  |--------------------------------|
        elseif Label == "Door 2"
            then

            if not Map.IsTileWalkable(Door_2_X_Axis, Door_2_Y_Axis, Door_2_Z_Axis)
                then
                print ("Opening Door  [ 2 ] ..")

                Self.UseItemFromGround(Door_2_X_Axis, Door_2_Y_Axis, Door_2_Z_Axis)
            else
                print ("The Door [ 2 ] is Already Opened Successfully")
            end
------------> F ~--------------| Door 3  |--------------------------------|
        elseif Label == "Door 3"
            then

            if not Map.IsTileWalkable(Door_3_X_Axis, Door_3_Y_Axis, Door_3_Z_Axis)
                then
                print ("Opening Door  [ 3 ] ..")

                Self.UseItemFromGround(Door_3_X_Axis, Door_3_Y_Axis, Door_3_Z_Axis)
            else
                print ("The Door [ 3 ] is Already Opened Successfully")
            end
------------> F ~--------------| Door 4  |--------------------------------|
        elseif Label == "Door 4"
            then

            if not Map.IsTileWalkable(Door_4_X_Axis, Door_4_Y_Axis, Door_4_Z_Axis)
                then
                print ("Opening Door  [ 4 ] ..")

                Self.UseItemFromGround(Door_4_X_Axis, Door_4_Y_Axis, Door_4_Z_Axis)
            else
                print ("The Door [ 4 ] is Already Opened Successfully")
            end
        end
    end
