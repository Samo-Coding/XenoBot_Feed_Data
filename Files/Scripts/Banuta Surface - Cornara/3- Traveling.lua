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
City_A_2, A_X_Axis_2, A_Y_Axis_2, A_Z_Axis_2 = "Ankrahmun", 00000, 00000, 0         --~ { Ankrahmun, Ab'Dendriel }
City_A_3, A_X_Axis_3, A_Y_Axis_3, A_Z_Axis_3 = "Ankrahmun", 00000, 00000, 0         --~ { Ankrahmun, Ab'Dendriel }
--=====================================================================================================================================|


--============================================[ B ]=================================|==================================================|
City_B_1, B_X_Axis_1, B_Y_Axis_1, B_Z_Axis_1 = "Banuta", 32679, 32777, 7            --~ { Banuta }
--=====================================================================================================================================|

--============================================[ E ]=================================|==================================================|
City_E_1, E_X_Axis_1, E_Y_Axis_1, E_Z_Axis_1 = "East", 32629, 32769, 7              --~ { Edron, Eremo, East }
--=====================================================================================================================================|

--============================================[ P ]=================================|==================================================|
City_P_1, P_X_Axis_1, P_Y_Axis_1, P_Z_Axis_1 = "Port Hope", 32954, 32022, 6         --~ { Port Hope, Peg Leg, Passage }
--=====================================================================================================================================|

--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 32529, 32784, 6            --~ { Venore, Vengoth, Vega }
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
------------> F ~--------------| Travel to B |----------------------------|
        elseif Label == "Travel to B"
            then
            print ("Traveling to "..City_B_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_B_1, "yes"}, 300)

            gotoLabel("CH Travel to B")

            Walker.Start()
------------> F ~--------------| Travel to E |----------------------------|
        elseif Label == "Travel to E"
            then
            print ("Traveling to "..City_E_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_E_1, "yes"}, 300)

            gotoLabel("CH Travel to E")

            Walker.Start()
------------> F ~--------------| Travel to P |----------------------------|
        elseif Label == "Travel to P"
            then
            print ("Traveling to "..City_P_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_P_1, "yes"}, 300)

            gotoLabel("CH Travel to P")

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
------------> F ~--------------| CH Travel to B |-------------------------|
        elseif Label == "CH Travel to B"
            then
            print ("Checking Travel to "..City_B_1.." City ..")
            wait (1500)

            if (Self.Position().x == B_X_Axis_1 and Self.Position().y == B_Y_Axis_1 and Self.Position().z == B_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_B_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to B")

            else
                print ("Travelled to "..City_B_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to E |-------------------------|
        elseif Label == "CH Travel to E"
            then
            print ("Checking Travel to "..City_E_1.." City ..")
            wait (1500)

            if (Self.Position().x == E_X_Axis_1 and Self.Position().y == E_Y_Axis_1 and Self.Position().z == E_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_E_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to E")

            else
                print ("Travelled to "..City_E_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to P |-------------------------|
        elseif Label == "CH Travel to P"
            then
            print ("Checking Travel to "..City_P_1.." City ..")
            wait (1500)

            if (Self.Position().x == P_X_Axis_1 and Self.Position().y == P_Y_Axis_1 and Self.Position().z == P_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_P_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to P")

            else
                print ("Travelled to "..City_P_1.." City Successfully")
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
