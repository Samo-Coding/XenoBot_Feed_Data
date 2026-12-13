--[[

Travelling Modules:
____________________||
______________________________________________[ Variable ]_____________________________________________________________________________|
Illustration:
____________|

City_Variable, Variable_X_Axis, Variable_Y_Axis, Variable_Z_Axis = "---------", 00000, 00000, 0      --~ { City Index By Letters }

--~ A City Name, (X-Point), (Y-Point), (Z-Point) of stand point belong to NPC_Ship on City_Variable ]]


--============================================[ B ]=================================|==================================================|
City_B_1, B_X_Axis_1, B_Y_Axis_1, B_Z_Axis_1 = "Banuta", 32679, 32777, 7            --~ { Banuta }
--=====================================================================================================================================|

--============================================[ C ]=================================|==================================================|
City_C_1, C_X_Axis_1, C_Y_Axis_1, C_Z_Axis_1 = "Carlin", 32309, 32209, 6            --~ { Carlin, Cormaya, Calassa, Chor, Centre }
--=====================================================================================================================================|

--============================================[ E ]=================================|==================================================|
City_E_1, E_X_Axis_1, E_Y_Axis_1, E_Z_Axis_1 = "East", 32629, 32769, 7              --~ { Edron, Eremo, East }
--=====================================================================================================================================|

--============================================[ P ]=================================|==================================================|
City_P_1, P_X_Axis_1, P_Y_Axis_1, P_Z_Axis_1 = "Port Hope", 32954, 32022, 6         --~ { Port Hope, Peg Leg, Passage }
City_P_2, P_X_Axis_2, P_Y_Axis_2, P_Z_Axis_2 = "Port Hope", 32311, 32211, 6         --~ { Port Hope, Peg Leg, Passage }
--=====================================================================================================================================|

--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 32529, 32784, 6             --~ { Thais, Tibia, Tyrsung, Transport }
City_T_2, T_X_Axis_2, T_Y_Axis_2, T_Z_Axis_2 = "Thais", 32388, 31821, 6             --~ { Thais, Tibia, Tyrsung, Transport }
--=====================================================================================================================================|

--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 32529, 32784, 6            --~ { Venore, Vengoth, Vega }
--=====================================================================================================================================|

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Travel to B |----------------------------|
        if Label == "Travel to B"
            then
            print ("Traveling to "..City_B_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_B_1, "yes"}, 300)

            gotoLabel("CH Travel to B")

            Walker.Start()
------------> F ~--------------| Travel to C |----------------------------|
        elseif Label == "Travel to C"
            then
            print ("Traveling to "..City_C_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_C_1, "yes"}, 300)

            gotoLabel("CH Travel to C")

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
------------> F ~--------------| Travel to P_2 |--------------------------|
        elseif Label == "Travel to P_2"
            then
            print ("Traveling to "..City_P_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_P_2, "yes"}, 300)

            gotoLabel("CH T to P_2")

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
------------> F ~--------------| CH T to P_2    |-------------------------|
        elseif Label == "CH T to P_2"
            then
            print ("Checking Travel to "..City_P_2.." City ..")
            wait (1500)

            if (Self.Position().x == P_X_Axis_2 and Self.Position().y == P_Y_Axis_2 and Self.Position().z == P_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_P_2.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to P_2")

            else
                print ("Travelled to "..City_P_2.." City Successfully")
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
        end
    end