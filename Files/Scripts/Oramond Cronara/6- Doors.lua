--[[

Doors Modules:
____________________||
______________________________________________[ Variables ]____________________________________________________________________________|
Illustration:
____________|

Door_#_X_Axis, Door_#_Y_Axis, Door_#_Z_Axis = 00000, 00000, 00000      --~ { Doors Index By Numbers }

--~ A City Name, (X-Point), (Y-Point), (Z-Point) of stand point belong to the door spot ]]


--============================================[ Door 1 ]============================|==================================================|
Door_1_X_Axis, Door_1_Y_Axis, Door_1_Z_Axis = 32360, 32218, 7                       --~ { Door_1 (X, Y, Z) Axis }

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
    		print ("Opening Door ..")

    		Self.UseItemFromGround(Door_1_X_Axis, Door_1_Y_Axis, Door_1_Z_Axis)
        end
------------> F ~--------------| Door 10 |--------------------------------|
        elseif Label == "Door 10"
            then

            if not Map.IsTileWalkable(Door_10_X_Axis, Door_10_Y_Axis, Door_10_Z_Axis)
                then
                print ("Opening Door ..")

                Self.UseItemFromGround(Door_10_X_Axis, Door_10_Y_Axis, Door_10_Z_Axis)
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
Tuesday, April 14, 2020 4:00 PM

Version_Code: 8.7 Parallel_ADVANCED Modulation.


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
