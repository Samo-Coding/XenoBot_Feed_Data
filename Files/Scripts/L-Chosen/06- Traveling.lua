--============================================[ C ]=================================|==================================================|
City_C_1, C_X_Axis_1, C_Y_Axis_1, C_Z_Axis_1 = "Cormaya", 33025, 31553, 10          --~ { Cormaya }
--============================================[ D ]=================================|==================================================|
City_D_1, D_X_Axis_1, D_Y_Axis_1, D_Z_Axis_1 = "Darashia", 32529, 32784, 6          --~ { Darashia }
--============================================[ E ]=================================|==================================================|
City_E_1, E_X_Axis_1, E_Y_Axis_1, E_Z_Axis_1 = "Edron", 33287, 31956, 6             --~ { Edron }
--============================================[ F ]=================================|==================================================|
City_F_1, F_X_Axis_1, F_Y_Axis_1, F_Z_Axis_1 = "Farmine", 33270, 32440, 6           --~ { Farmine }
--============================================[ P ]=================================|==================================================|
City_P_1, P_X_Axis_1, P_Y_Axis_1, P_Z_Axis_1 = "Port Hope", 32310, 32209, 6         --~ { Port Hope }
--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 33175, 31764, 6             --~ { Thais }
--=====================================================================================================================================|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Travel to C |----------------------------|
        if Label == "Travel to C"
            then
            print ("Traveling to "..City_C_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_C_1, "yes"}, 300)

            gotoLabel("CH Travel to C")

            Walker.Start()
------------> F ~--------------| Travel to D |----------------------------|
        elseif Label == "Travel to D"
            then
            print ("Traveling to "..City_D_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_D_1, "yes", "yes"}, 300)

            gotoLabel("CH Travel to D")

            Walker.Start()
------------> F ~--------------| Travel to E |----------------------------|
        elseif Label == "Travel to E"
            then
            print ("Traveling to "..City_E_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_E_1, "yes"}, 300)

            gotoLabel("CH Travel to E")

            Walker.Start()
------------> F ~--------------| Travel to F |----------------------------|
        elseif Label == "Travel to F"
            then
            print ("Traveling to "..City_F_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_F_1, "yes"}, 300)

            gotoLabel("CH Travel to F")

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
--_________________________________________________________________________--
------------> F ~--------------| CH Travel to C |-------------------------|
        elseif Label == "CH Travel to C"
            then
            print ("Checking Travel to "..City_C_1.." City ..")
            wait (500)

            if (Self.Position().x == C_X_Axis_1 and Self.Position().y == C_Y_Axis_1 and Self.Position().z == C_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_C_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to C")

            else
                print ("Travelled to "..City_C_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to D |-------------------------|
        elseif Label == "CH Travel to D"
            then
            print ("Checking Travel to "..City_D_1.." City ..")
            wait (500)

            if (Self.Position().x == D_X_Axis_1 and Self.Position().y == D_Y_Axis_1 and Self.Position().z == D_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_D_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to D")

            else
                print ("Travelled to "..City_D_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to E |-------------------------|
        elseif Label == "CH Travel to E"
            then
            print ("Checking Travel to "..City_E_1.." City ..")
            wait (500)

            if (Self.Position().x == E_X_Axis_1 and Self.Position().y == E_Y_Axis_1 and Self.Position().z == E_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_E_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to E")

            else
                print ("Travelled to "..City_E_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to F |-------------------------|
        elseif Label == "CH Travel to F"
            then
            print ("Checking Travel to "..City_F_1.." City ..")
            wait (500)

            if (Self.Position().x == F_X_Axis_1 and Self.Position().y == F_Y_Axis_1 and Self.Position().z == F_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_F_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to F")

            else
                print ("Travelled to "..City_F_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to P |-------------------------|
        elseif Label == "CH Travel to P"
            then
            print ("Checking Travel to "..City_P_1.." City ..")
            wait (500)

            if (Self.Position().x == P_X_Axis_1 and Self.Position().y == P_Y_Axis_1 and Self.Position().z == P_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_P_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to P")

            else
                print ("Travelled to "..City_P_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to T |-------------------------|
        elseif Label == "CH Travel to T"
            then
            print ("Checking Travel to "..City_T_1.." City ..")
            wait (500)

            if (Self.Position().x == T_X_Axis_1 and Self.Position().y == T_Y_Axis_1 and Self.Position().z == T_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_T_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to T")

            else
                print ("Travelled to "..City_T_1.." City Successfully")
            end

            Walker.Start()
        end
    end
