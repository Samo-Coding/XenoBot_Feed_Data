--============================================[ B ]=================================|==================================================|
City_B_1, B_X_Axis_1, B_Y_Axis_1, B_Z_Axis_1 = "Banuta", 32679, 32777, 7            --~ { Banuta }
--=====================================================================================================================================|

--============================================[ E ]=================================|==================================================|
City_E_1, E_X_Axis_1, E_Y_Axis_1, E_Z_Axis_1 = "East", 32629, 32770, 7              --~ { Edron, Eremo, East }
--=====================================================================================================================================|

--============================================[ P ]=================================|==================================================|
City_P_1, P_X_Axis_1, P_Y_Axis_1, P_Z_Axis_1 = "Port Hope", 32954, 32022, 6         --~ { Port Hope, Peg Leg, Passage }
City_P_2, P_X_Axis_2, P_Y_Axis_2, P_Z_Axis_2 = "Port Hope", 32310, 32209, 6         --~ { Port Hope, Peg Leg, Passage }
--=====================================================================================================================================|

--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 32528, 32784, 6             --~ { Thais, Tibia, Tyrsung, Transport }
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
        end
    end
