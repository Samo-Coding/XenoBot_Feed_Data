--============================================[ A ]=================================|==================================================|
City_A_1, A_X_Axis_1, A_Y_Axis_1, A_Z_Axis_1 = "Ab'Dendriel", 33175, 31765, 6       --~ { Ankrahmun, Ab'Dendriel }
--=====================================================================================================================================|

--============================================[ E ]=================================|==================================================|
City_E_1, E_X_Axis_1, E_Y_Axis_1, E_Z_Axis_1 = "Edron", 32954, 32022, 6             --~ { Edron, Eremo, East }
City_E_2, E_X_Axis_2, E_Y_Axis_2, E_Z_Axis_2 = "Edron", 32734, 31669, 6             --~ { Edron, Eremo, East }
--=====================================================================================================================================|

--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 33175, 31764, 6            --~ { Venore, Vengoth, Vega }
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
------------> F ~--------------| Travel to E |----------------------------|
        elseif Label == "Travel to E"
            then
            print ("Traveling to "..City_E_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_E_1, "yes"}, 300)

            gotoLabel("CH Travel to E")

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
------------> F ~--------------| Travel to E_2 |--------------------------|
        elseif Label == "Travel to E_2"
            then
            print ("Traveling to "..City_E_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_E_2, "yes"}, 300)

            gotoLabel("CH T to E_2")

            Walker.Start()
--_________________________________________________________________________--
------------> F ~--------------| CH Travel to A |-------------------------|
        elseif Label == "CH Travel to A"
            then
            print ("Checking Travel to "..City_A_1.." City ..")
            wait (1500)

            if (Self.Position().x == A_X_Axis_1 and Self.Position().y == A_Y_Axis_1 and Self.Position().z == A_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_A_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to A")

            else
                print ("Travelled to "..City_A_1.." City Successfully")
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
------------> F ~--------------| CH T to E_2    |-------------------------|
        elseif Label == "CH T to E_2"
            then
            print ("Checking Travel to "..City_E_2.." City ..")
            wait (1500)

            if (Self.Position().x == E_X_Axis_2 and Self.Position().y == E_Y_Axis_2 and Self.Position().z == E_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_E_2.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to E_2")

            else
                print ("Travelled to "..City_E_2.." City Successfully")
            end

            Walker.Start()
        end
    end