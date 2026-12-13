--[[

Doors Modules:
____________________||
______________________________________________[ Variables ]____________________________________________________________________________|
Illustration:
____________|

Door_#_X_Axis, Door_#_Y_Axis, Door_#_Z_Axis = 00000, 00000, 00000      --~ { Doors Index By Numbers } ]]


--============================================[ Door 1 ]============================|==================================================|
Door_1_X_Axis, Door_1_Y_Axis, Door_1_Z_Axis = 00000, 00000, 0                       --~ { Door_1 (X, Y, Z) Axis }

--=====================================================================================================================================|

--============================================[ Door 2 ]============================|==================================================|
Door_2_X_Axis, Door_2_Y_Axis, Door_2_Z_Axis = 00000, 00000, 0                       --~ { Door_2 (X, Y, Z) Axis }
--=====================================================================================================================================|

--============================================[ Door 3 ]============================|==================================================|
Door_3_X_Axis, Door_3_Y_Axis, Door_3_Z_Axis = 00000, 00000, 0                       --~ { Door_3 (X, Y, Z) Axis }
--=====================================================================================================================================|

--============================================[ Door 4 ]============================|==================================================|
Door_4_X_Axis, Door_4_Y_Axis, Door_4_Z_Axis = 00000, 00000, 0                       --~ { Door_4 (X, Y, Z) Axis }
--=====================================================================================================================================|

--============================================[ Door 5 ]============================|==================================================|
Door_5_X_Axis, Door_5_Y_Axis, Door_5_Z_Axis = 00000, 00000, 0                       --~ { Door_5 (X, Y, Z) Axis }
--=====================================================================================================================================|

--============================================[ Door 6 ]============================|==================================================|
Door_6_X_Axis, Door_6_Y_Axis, Door_6_Z_Axis = 00000, 00000, 0                       --~ { Door_6 (X, Y, Z) Axis }
--=====================================================================================================================================|

--============================================[ Door 7 ]============================|==================================================|
Door_7_X_Axis, Door_7_Y_Axis, Door_7_Z_Axis = 00000, 00000, 0                       --~ { Door_7 (X, Y, Z) Axis }
--=====================================================================================================================================|

--============================================[ Door 8 ]============================|==================================================|
Door_8_X_Axis, Door_8_Y_Axis, Door_8_Z_Axis = 00000, 00000, 0                       --~ { Door_8 (X, Y, Z) Axis }
--=====================================================================================================================================|

--============================================[ Door 9 ]============================|==================================================|
Door_9_X_Axis, Door_9_Y_Axis, Door_9_Z_Axis = 00000, 00000, 0                       --~ { Door_9 (X, Y, Z) Axis }
--=====================================================================================================================================|

--============================================[ Door 10 ]===========================|==================================================|
Door_10_X_Axis, Door_10_Y_Axis, Door_10_Z_Axis = 00000, 00000, 0                    --~ { Door_10 (X, Y, Z) Axis }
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
------------> F ~--------------| Door 5  |--------------------------------|
        elseif Label == "Door 5"
            then

            if not Map.IsTileWalkable(Door_5_X_Axis, Door_5_Y_Axis, Door_5_Z_Axis)
                then
                print ("Opening Door  [ 5 ] ..")

                Self.UseItemFromGround(Door_5_X_Axis, Door_5_Y_Axis, Door_5_Z_Axis)
            else
                print ("The Door [ 5 ] is Already Opened Successfully")
            end
------------> F ~--------------| Door 6  |--------------------------------|
        elseif Label == "Door 6"
            then

            if not Map.IsTileWalkable(Door_6_X_Axis, Door_6_Y_Axis, Door_6_Z_Axis)
                then
                print ("Opening Door  [ 6 ] ..")

                Self.UseItemFromGround(Door_6_X_Axis, Door_6_Y_Axis, Door_6_Z_Axis)
            else
                print ("The Door [ 6 ] is Already Opened Successfully")
            end
------------> F ~--------------| Door 7  |--------------------------------|
        elseif Label == "Door 7"
            then

            if not Map.IsTileWalkable(Door_7_X_Axis, Door_7_Y_Axis, Door_7_Z_Axis)
                then
                print ("Opening Door  [ 7 ] ..")

                Self.UseItemFromGround(Door_7_X_Axis, Door_7_Y_Axis, Door_7_Z_Axis)
            else
                print ("The Door [ 7 ] is Already Opened Successfully")
            end
------------> F ~--------------| Door 8  |--------------------------------|
        elseif Label == "Door 8"
            then

            if not Map.IsTileWalkable(Door_8_X_Axis, Door_8_Y_Axis, Door_8_Z_Axis)
                then
                print ("Opening Door  [ 8 ] ..")

                Self.UseItemFromGround(Door_8_X_Axis, Door_8_Y_Axis, Door_8_Z_Axis)
            else
                print ("The Door [ 8 ] is Already Opened Successfully")
            end
------------> F ~--------------| Door 9  |--------------------------------|
        elseif Label == "Door 9"
            then

            if not Map.IsTileWalkable(Door_9_X_Axis, Door_9_Y_Axis, Door_9_Z_Axis)
                then
                print ("Opening Door  [ 9 ] ..")

                Self.UseItemFromGround(Door_9_X_Axis, Door_9_Y_Axis, Door_9_Z_Axis)
            else
                print ("The Door [ 9 ] is Already Opened Successfully")
            end
------------> F ~--------------| Door 10 |--------------------------------|
        elseif Label == "Door 10"
            then

            if not Map.IsTileWalkable(Door_10_X_Axis, Door_10_Y_Axis, Door_10_Z_Axis)
                then
                print ("Opening Door  [ 10 ] ..")

                Self.UseItemFromGround(Door_10_X_Axis, Door_10_Y_Axis, Door_10_Z_Axis)
            else
                print ("The Door [ 10 ] is Already Opened Successfully")
            end
        end
    end



--[[
--________________________________________________________________________________________________________________________|

_--------------------------------------------------| Index Labels list |--------------------------------------------------|
__________________________________________________________________________________________________________________________|

Here is a list with available Labels that can be used in this LUA. :
___________________________________________________________________|



___________________
Door 1
Door 2
Door 3
Door 4
Door 5
Door 6
Door 7
Door 8
Door 9
Door 10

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
