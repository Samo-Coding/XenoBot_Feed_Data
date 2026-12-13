--============================================[ E ]=================================|==================================================|
City_E_1, E_X_Axis_1, E_Y_Axis_1, E_Z_Axis_1 = "Edron", 32954, 32022, 6             --~ { Edron, Eremo, East }
--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 32818, 31278, 5            --~ { Venore, Vengoth, Vega }
City_V_2, V_X_Axis_2, V_Y_Axis_2, V_Z_Axis_2 = "Venore", 32817, 31278, 5            --~ { Venore, Vengoth, Vega }
City_V_3, V_X_Axis_3, V_Y_Axis_3, V_Z_Axis_3 = "Venore", 33175, 31764, 6            --~ { Venore, Vengoth, Vega }
--============================================[ Y ]=================================|==================================================|
City_Y_1, Y_X_Axis_1, Y_Y_Axis_1, Y_Z_Axis_1 = "Yalahar", 32955, 32022, 6           --~ { Yalahar }
City_Y_2, Y_X_Axis_2, Y_Y_Axis_2, Y_Z_Axis_2 = "Yalahar", 32955, 32023, 6           --~ { Yalahar }
--=====================================================================================================================================|
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Travel to E |----------------------------|
        if Label == "Travel to E"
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
------------> F ~--------------| Travel to Y |----------------------------|
        elseif Label == "Travel to Y"
            then
            print ("Traveling to "..City_Y_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_Y_1, "yes"}, 300)

            gotoLabel("CH Travel to Y")

            Walker.Start()
--_________________________________________________________________________--
------------> F ~--------------| Travel to V_2 |--------------------------|
        elseif Label == "Travel to V_2"
            then
            print ("Traveling to "..City_V_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_V_2, "yes"}, 300)

            gotoLabel("CH T to V_2")

            Walker.Start()
------------> F ~--------------| Travel to Y_2 |--------------------------|
        elseif Label == "Travel to Y_2"
            then
            print ("Traveling to "..City_Y_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_Y_2, "yes"}, 300)

            gotoLabel("CH T to Y_2")

            Walker.Start()
--_________________________________________________________________________--
------------> F ~--------------| Travel to V_3 |--------------------------|
        elseif Label == "Travel to V_3"
            then
            print ("Traveling to "..City_V_3.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_V_3, "yes"}, 300)

            gotoLabel("CH T to V_3")

            Walker.Start()
--_________________________________________________________________________--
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
------------> F ~--------------| CH Travel to Y |-------------------------|
        elseif Label == "CH Travel to Y"
            then
            print ("Checking Travel to "..City_Y_1.." City ..")
            wait (1500)

            if (Self.Position().x == Y_X_Axis_1 and Self.Position().y == Y_Y_Axis_1 and Self.Position().z == Y_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_Y_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to Y")

            else
                print ("Travelled to "..City_Y_1.." City Successfully")
            end

            Walker.Start()
--_________________________________________________________________________--
------------> F ~--------------| CH T to V_2    |-------------------------|
        elseif Label == "CH T to V_2"
            then
            print ("Checking Travel to "..City_V_2.." City ..")
            wait (1500)

            if (Self.Position().x == V_X_Axis_2 and Self.Position().y == V_Y_Axis_2 and Self.Position().z == V_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_V_2.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to V_2")

            else
                print ("Travelled to "..City_V_2.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH T to Y_2    |-------------------------|
        elseif Label == "CH T to Y_2"
            then
            print ("Checking Travel to "..City_Y_2.." City ..")
            wait (1500)

            if (Self.Position().x == Y_X_Axis_2 and Self.Position().y == Y_Y_Axis_2 and Self.Position().z == Y_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_Y_2.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to Y_2")

            else
                print ("Travelled to "..City_Y_2.." City Successfully")
            end

            Walker.Start()
--_________________________________________________________________________--
------------> F ~--------------| CH T to V_3    |-------------------------|
        elseif Label == "CH T to V_3"
            then
            print ("Checking Travel to "..City_V_3.." City ..")
            wait (1500)

            if (Self.Position().x == V_X_Axis_3 and Self.Position().y == V_Y_Axis_3 and Self.Position().z == V_Z_Axis_3)
                then
                print ("Failed to Travel to "..City_V_3.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to V_3")

            else
                print ("Travelled to "..City_V_3.." City Successfully")
            end

            Walker.Start()
        end
    end
