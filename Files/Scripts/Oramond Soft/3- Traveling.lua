--[[

Travelling Modules:
____________________||
______________________________________________[ Variable ]_____________________________________________________________________________|
Illustration:
____________|

City_Variable, Variable_X_Axis, Variable_Y_Axis, Variable_Z_Axis = "---------", 00000, 00000, 0      --~ { City Index By Letters }

--~ A City Name, (X-Point), (Y-Point), (Z-Point) of stand point belong to NPC_Ship on City_Variable ]]


--============================================[ A ]=================================|==================================================|
City_A_1, A_X_Axis_1, A_Y_Axis_1, A_Z_Axis_1 = "Ankrahmun", 00000, 00000, 0         --~ { Ankrahmun, Ab'Dendriel }
--=====================================================================================================================================|


--============================================[ C ]=================================|==================================================|
City_C_1, C_X_Axis_1, C_Y_Axis_1, C_Z_Axis_1 = "Carlin", 32312, 32208, 6            --~ { Carlin, Cormaya, Calassa, Chor, Centre }
--=====================================================================================================================================|


--============================================[ O ]=================================|==================================================|
City_O_1, O_X_Axis_1, O_Y_Axis_1, O_Z_Axis_1 = "Oramond", 32310, 32210, 6           --~ { Oramond, Okolnir }
City_O_2, O_X_Axis_2, O_Y_Axis_2, O_Z_Axis_2 = "Oramond", 32310, 32208, 6           --~ { Oramond, Okolnir }
--=====================================================================================================================================|


--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 32955, 32021, 6             --~ { Thais, Tibia, Tyrsung, Transport }
City_T_2, T_X_Axis_2, T_Y_Axis_2, T_Z_Axis_2 = "Thais", 33479, 31986, 7             --~ { Thais, Tibia, Tyrsung, Transport }
City_T_3, T_X_Axis_3, T_Y_Axis_3, T_Z_Axis_3 = "Thais", 32387, 31821, 6             --~ { Thais, Tibia, Tyrsung, Transport }
--=====================================================================================================================================|


--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 33481, 31985, 7            --~ { Venore, Vengoth, Vega }
--=====================================================================================================================================|


--============================================[ Z ]=================================|==================================================|
City_Z_3, Z_X_Axis_3, Z_Y_Axis_3, Z_Z_Axis_3 = "---------", 00000, 00000, 0         --~ An Additional City Name ( Undefined )
--=====================================================================================================================================|


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Travel to A |----------------------------|
    if Label == "Travel to A"
        then
        print ("Traveling to "..City_A_1.." City ..")

        Walker.Stop()

        Self.SayToNpc ({"hi",City_A_1, "yes"}, 300)

        gotoLabel("CH Travel to A")

        Walker.Start()

------------> F ~--------------| Travel to C |----------------------------|
        elseif Label == "Travel to C"
            then
            print ("Traveling to "..City_C_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_C_1, "yes"}, 300)

            gotoLabel("CH Travel to C")

            Walker.Start()
------------> F ~--------------| Travel to O |----------------------------|
        elseif Label == "Travel to O"
            then
            print ("Traveling to "..City_O_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_O_1, "yes"}, 300)

            gotoLabel("CH Travel to O")

            Walker.Start()
------------> F ~--------------| Travel to T |----------------------------|
        elseif Label == "Travel to T"
            then
            print ("Traveling to "..City_T_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_T_1, "yes"}, 300)

            gotoLabel("CH Travel to T")

            Walker.Start()
------------> F ~--------------| Travel to V |----------------------------|
        elseif Label == "Travel to V"
            then
            print ("Traveling to "..City_V_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_V_1, "yes"}, 300)

            gotoLabel("CH Travel to V")

            Walker.Start()

--_________________________________________________________________________--
------------> F ~--------------| Travel to O_2 |--------------------------|
        elseif Label == "Travel to O_2"
            then
            print ("Traveling to "..City_O_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_O_2, "yes"}, 300)

            gotoLabel("CH T to O_2")

            Walker.Start()
------------> F ~--------------| Travel to T_2 |--------------------------|
        elseif Label == "Travel to T_2"
            then
            print ("Traveling to "..City_T_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_T_2, "yes"}, 300)

            gotoLabel("CH T to T_2")

            Walker.Start()

--_________________________________________________________________________--
------------> F ~--------------| Travel to T_3 |--------------------------|
        elseif Label == "Travel to T_3"
            then
            print ("Traveling to "..City_T_3.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_T_3, "yes"}, 300)

            gotoLabel("CH T to T_3")

            Walker.Start()

--_________________________________________________________________________--
------------> F ~--------------| CH Travel to C |-------------------------|
        elseif Label == "CH Travel to C"
            then
            print ("Checking Travel to "..City_C_1.." City ..")
            wait (1500)

            if (Self.Position().x == C_X_Axis_1 and Self.Position().y == C_Y_Axis_1 and Self.Position().z == C_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_C_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to C")

            else
                print ("Travelled to "..City_C_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to O |-------------------------|
        elseif Label == "CH Travel to O"
            then
            print ("Checking Travel to "..City_O_1.." City ..")
            wait (1500)

            if (Self.Position().x == O_X_Axis_1 and Self.Position().y == O_Y_Axis_1 and Self.Position().z == O_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_O_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to O")
            else
                print ("Travelled to "..City_O_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to T |-------------------------|
        elseif Label == "CH Travel to T"
            then
            print ("Checking Travel to "..City_T_1.." City ..")
            wait (1500)

            if (Self.Position().x == T_X_Axis_1 and Self.Position().y == T_Y_Axis_1 and Self.Position().z == T_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_T_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to T")

            else
                print ("Travelled to "..City_T_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to V |-------------------------|
        elseif Label == "CH Travel to V"
            then
            print ("Checking Travel to "..City_V_1.." City ..")
            wait (1500)

            if (Self.Position().x == V_X_Axis_1 and Self.Position().y == V_Y_Axis_1 and Self.Position().z == V_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_V_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to V")

            else
                print ("Travelled to "..City_V_1.." City Successfully")
            end

            Walker.Start()

--_________________________________________________________________________--
------------> F ~--------------| CH T to O_2    |-------------------------|
        elseif Label == "CH T to O_2"
            then
            print ("Checking Travel to "..City_O_2.." City ..")
            wait (1500)

            if (Self.Position().x == O_X_Axis_2 and Self.Position().y == O_Y_Axis_2 and Self.Position().z == O_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_O_2.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to O_2")

            else
                print ("Travelled to "..City_O_2.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH T to T_2    |-------------------------|
        elseif Label == "CH T to T_2"
            then
            print ("Checking Travel to "..City_T_2.." City ..")
            wait (1500)

            if (Self.Position().x == T_X_Axis_2 and Self.Position().y == T_Y_Axis_2 and Self.Position().z == T_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_T_2.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to T_2")

            else
                print ("Travelled to "..City_T_2.." City Successfully")
            end

            Walker.Start()

--_________________________________________________________________________--
------------> F ~--------------| CH T to T_3    |-------------------------|
        elseif Label == "CH T to T_3"
            then
            print ("Checking Travel to "..City_T_3.." City ..")
            wait (1500)

            if (Self.Position().x == T_X_Axis_3 and Self.Position().y == T_Y_Axis_3 and Self.Position().z == T_Z_Axis_3)
                then
                print ("Failed to Travel to "..City_T_3.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to T_3")

            else
                print ("Travelled to "..City_T_3.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH T to Z_3    |-------------------------|
        elseif Label == "CH T to Z_3"
            then
            print ("Checking Travel to "..City_Z_3.." City ..")
            wait (1500)

            if (Self.Position().x == Z_X_Axis_3 and Self.Position().y == Z_Y_Axis_3 and Self.Position().z == Z_Z_Axis_3)
                then
                print ("Failed to Travel to "..City_Z_3.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to Z_3")

            else
                print ("Travelled to "..City_Z_3.." City Successfully")
            end

            Walker.Start()
        end
    end

--[[
__________________________________________________________________________________________________________________________|

_--------------------------------------------------| Index Labels list |--------------------------------------------------|
__________________________________________________________________________________________________________________________|

Here is a list with available Labels that can be used in this LUA. :
___________________________________________________________________|

___________________
Travel to A
Travel to B
Travel to C
Travel to D
Travel to E
Travel to F
Travel to G
Travel to H
Travel to I
Travel to J
Travel to K
Travel to L
Travel to M
Travel to N
Travel to O
Travel to P
Travel to Q
Travel to R
Travel to S
Travel to T
Travel to U
Travel to V
Travel to W
Travel to X
Travel to Y
Travel to Z

___________________
Travel to A_2
Travel to B_2
Travel to C_2
Travel to D_2
Travel to E_2
Travel to F_2
Travel to G_2
Travel to H_2
Travel to I_2
Travel to J_2
Travel to K_2
Travel to L_2
Travel to M_2
Travel to N_2
Travel to O_2
Travel to P_2
Travel to Q_2
Travel to R_2
Travel to S_2
Travel to T_2
Travel to U_2
Travel to V_2
Travel to W_2
Travel to X_2
Travel to Y_2
Travel to Z_2

___________________
Travel to A_3
Travel to B_3
Travel to C_3
Travel to D_3
Travel to E_3
Travel to F_3
Travel to G_3
Travel to H_3
Travel to I_3
Travel to J_3
Travel to K_3
Travel to L_3
Travel to M_3
Travel to N_3
Travel to O_3
Travel to P_3
Travel to Q_3
Travel to R_3
Travel to S_3
Travel to T_3
Travel to U_3
Travel to V_3
Travel to W_3
Travel to X_3
Travel to Y_3
Travel to Z_3

___________________
CH Travel to A
CH Travel to B
CH Travel to C
CH Travel to D
CH Travel to E
CH Travel to F
CH Travel to G
CH Travel to H
CH Travel to I
CH Travel to J
CH Travel to K
CH Travel to L
CH Travel to M
CH Travel to N
CH Travel to O
CH Travel to P
CH Travel to Q
CH Travel to R
CH Travel to S
CH Travel to T
CH Travel to U
CH Travel to V
CH Travel to W
CH Travel to X
CH Travel to Y
CH Travel to Z

___________________
CH T to A_2
CH T to B_2
CH T to C_2
CH T to D_2
CH T to E_2
CH T to F_2
CH T to G_2
CH T to H_2
CH T to I_2
CH T to J_2
CH T to K_2
CH T to L_2
CH T to M_2
CH T to N_2
CH T to O_2
CH T to P_2
CH T to Q_2
CH T to R_2
CH T to S_2
CH T to T_2
CH T to U_2
CH T to V_2
CH T to W_2
CH T to X_2
CH T to Y_2
CH T to Z_2

___________________
CH T to A_3
CH T to B_3
CH T to C_3
CH T to D_3
CH T to E_3
CH T to F_3
CH T to G_3
CH T to H_3
CH T to I_3
CH T to J_3
CH T to K_3
CH T to L_3
CH T to M_3
CH T to N_3
CH T to O_3
CH T to P_3
CH T to Q_3
CH T to R_3
CH T to S_3
CH T to T_3
CH T to U_3
CH T to V_3
CH T to W_3
CH T to X_3
CH T to Y_3
CH T to Z_3

__________________________________________________________________________________________________________________________|

Cities & Islands Names Reference Guide & Index:
______________________________________________|


___________________
[A]
----------
Ankrahmun
Ab'Dendriel

___________________
[B]
----------
Banuta

___________________
[C]
----------
Carlin
Cormaya
Calassa
Centre
Chor

___________________
[D]
----------
Darashia
Darama

___________________
[E]
----------
Edron
Eremo
East

___________________
[F]
----------
Farmine
Fenrock
Fibula
Folda
Femur Hills

___________________
[G]
----------
Goroma
Gray Island

___________________
[H]
----------
Helheim

___________________
[I]
----------
Isle of the Kings
Island of Destiny
Issavi

___________________
[K]
----------
Krailos
Kazordoon

___________________
[L]
----------
Liberty Bay

___________________
[M]
----------
Mistrock
Meriana
Meluna

___________________
[N]
----------
Nargor
Nibelor

___________________
[O]
----------
Oramond
Okolnir

___________________
[P]
----------
Port Hope
Peg Leg
Passage

___________________
[R]
----------
Roshamuul
Raider Camp

___________________
[S]
----------
Senja
Svargrond

___________________
[T]
----------
Thais
Tibia
Tyrsung
Transport

___________________
[V]
----------
Venore
Vengoth
Vega

___________________
[W]
----------
West

___________________
[Y]
----------
Yalahar


______________________________________
Reserved Unused Index:
_____________________|

 [J] - [Q] - [U] - [X] - [Z]


______________________________________________________________|
Modification Date :
__________________|

XenoBot DataBase Scripting..

Editied on:
-----------
Sunday, November 24, 2019 8:00 AM

Version_Code: 8.1 Parallel_ADVANCED Modulation.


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
