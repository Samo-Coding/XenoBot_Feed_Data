--============================================[ D ]=================================|==================================================|
City_D_1, D_X_Axis_1, D_Y_Axis_1, D_Z_Axis_1 = "Darashia", 32954, 32022, 6          --~ { Darashia, Darama }
City_D_2, D_X_Axis_2, D_Y_Axis_2, D_Z_Axis_2 = "Darashia", 32955, 32022, 6          --~ { Darashia, Darama }
--============================================[ F ]=================================|==================================================|
City_F_1, F_X_Axis_1, F_Y_Axis_1, F_Z_Axis_1 = "Farmine", 33270, 32440, 6           --~ { Farmine, Fenrock, Fibula, Folda, Femur Hills }
--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 33290, 32481, 6            --~ { Venore, Vengoth, Vega }
City_V_2, V_X_Axis_2, V_Y_Axis_2, V_Z_Axis_2 = "Venore", 32310, 32209, 6            --~ { Venore, Vengoth, Vega }
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Travel to D |----------------------------|
        if Label == "Travel to D"
            then
            print ("Traveling to "..City_D_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_D_1, "yes", "yes"}, 300)

            gotoLabel("CH Travel to D")

            Walker.Start()
------------> F ~--------------| Travel to F |----------------------------|
        elseif Label == "Travel to F"
            then
            print ("Traveling to "..City_F_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_F_1, "yes"}, 300)

            gotoLabel("CH Travel to F")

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
------------> F ~--------------| Travel to D_2 |--------------------------|
        elseif Label == "Travel to D_2"
            then
            print ("Traveling to "..City_D_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_D_2, "yes", "yes"}, 300)

            gotoLabel("CH T to D_2")

            Walker.Start()
------------> F ~--------------| Travel to V_2 |--------------------------|
        elseif Label == "Travel to V_2"
            then
            print ("Traveling to "..City_V_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_V_2, "yes"}, 300)

            gotoLabel("CH T to V_2")

            Walker.Start()
--_________________________________________________________________________--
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
------------> F ~--------------| CH Travel to V |-------------------------|
        elseif Label == "CH Travel to V"
            then
            print ("Checking Travel to "..City_V_1.." City ..")
            wait (500)

            if (Self.Position().x == V_X_Axis_1 and Self.Position().y == V_Y_Axis_1 and Self.Position().z == V_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_V_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to V")

            else
                print ("Travelled to "..City_V_1.." City Successfully")
            end

            Walker.Start()
--_________________________________________________________________________--
------------> F ~--------------| CH T to D_2    |-------------------------|
        elseif Label == "CH T to D_2"
            then
            print ("Checking Travel to "..City_D_2.." City ..")
            wait (500)

            if (Self.Position().x == D_X_Axis_2 and Self.Position().y == D_Y_Axis_2 and Self.Position().z == D_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_D_2.." City ..")
                wait (500)
                
                gotoLabel ("Travel to D_2")

            else
                print ("Travelled to "..City_D_2.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH T to V_2    |-------------------------|
        elseif Label == "CH T to V_2"
            then
            print ("Checking Travel to "..City_V_2.." City ..")
            wait (500)

            if (Self.Position().x == V_X_Axis_2 and Self.Position().y == V_Y_Axis_2 and Self.Position().z == V_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_V_2.." City ..")
                wait (500)
                
                gotoLabel ("Travel to V_2")

            else
                print ("Travelled to "..City_V_2.." City Successfully")
            end

            Walker.Start()
        end
    end
    