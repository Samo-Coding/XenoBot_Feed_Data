
--============================================[ A ]=================================|==================================================|
City_A_1, A_X_Axis_1, A_Y_Axis_1, A_Z_Axis_1 = "Asylum", 32310, 32209, 6            --~ { Asylum }
--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 32817, 31278, 5             --~ { Thais }
--============================================[ Y ]=================================|==================================================|
City_Y_1, Y_X_Axis_1, Y_Y_Axis_1, Y_Z_Axis_1 = "Yalahar", 31353, 32602, 6           --~ { Yalahar }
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
------------> F ~--------------| Travel to T |----------------------------|
        elseif Label == "Travel to T"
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
------------> F ~--------------| CH Travel to A |-------------------------|
        elseif Label == "CH Travel to A"
            then
            print ("Checking Travel to "..City_A_1.." City ..")
            wait (500)

            if (Self.Position().x == A_X_Axis_1 and Self.Position().y == A_Y_Axis_1 and Self.Position().z == A_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_A_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to A")

            else
                print ("Travelled to "..City_A_1.." City Successfully")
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
        end
    end