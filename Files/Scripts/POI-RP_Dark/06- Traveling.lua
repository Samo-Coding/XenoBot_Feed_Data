--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 32818, 31278, 5             --~ { Thais, Tibia, Tyrsung, Transport }
City_T_2, T_X_Axis_2, T_Y_Axis_2, T_Z_Axis_2 = "Thais", 32955, 32022, 6             --~ { Thais, Tibia, Tyrsung, Transport }
--============================================[ Y ]=================================|==================================================|
City_Y_1, Y_X_Axis_1, Y_Y_Axis_1, Y_Z_Axis_1 = "Yalahar", 32310, 32209, 6           --~ { Yalahar }
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Travel to T |----------------------------|
        if Label == "Travel to T"
            then
            print ("Traveling to "..City_T_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_T_1, "yes"}, 300)

            gotoLabel("CH Travel to T")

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
------------> F ~--------------| Travel to T_2 |--------------------------|
        elseif Label == "Travel to T_2"
            then
            print ("Traveling to "..City_T_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_T_2, "yes"}, 300)

            gotoLabel("CH T to T_2")

            Walker.Start()
--_________________________________________________________________________--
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
------------> F ~--------------| CH Travel to Y |-------------------------|
        elseif Label == "CH Travel to Y"
            then
            print ("Checking Travel to "..City_Y_1.." City ..")
            wait (500)

            if (Self.Position().x == Y_X_Axis_1 and Self.Position().y == Y_Y_Axis_1 and Self.Position().z == Y_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_Y_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to Y")

            else
                print ("Travelled to "..City_Y_1.." City Successfully")
            end

            Walker.Start()
--_________________________________________________________________________--
------------> F ~--------------| CH T to T_2    |-------------------------|
        elseif Label == "CH T to T_2"
            then
            print ("Checking Travel to "..City_T_2.." City ..")
            wait (500)

            if (Self.Position().x == T_X_Axis_2 and Self.Position().y == T_Y_Axis_2 and Self.Position().z == T_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_T_2.." City ..")
                wait (500)
                
                gotoLabel ("Travel to T_2")

            else
                print ("Travelled to "..City_T_2.." City Successfully")
            end

            Walker.Start()
        end
    end
