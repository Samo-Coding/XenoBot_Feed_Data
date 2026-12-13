--============================================[ A ]=================================|==================================================|
City_A_1, A_X_Axis_1, A_Y_Axis_1, A_Z_Axis_1 = "Asylum", 32310, 32209, 6            --~ { Asylum }
--============================================[ I ]=================================|==================================================|
City_I_1, I_X_Axis_1, I_Y_Axis_1, I_Z_Axis_1 = "Issavi", 32954, 32022, 6            --~ { Issavi }
--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 32955, 32022, 6             --~ { Thais }
--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 32818, 31278, 5            --~ { Venore }
City_V_2, V_X_Axis_2, V_Y_Axis_2, V_Z_Axis_2 = "Venore", 33901, 31462, 6            --~ { Venore }
--============================================[ Y ]=================================|==================================================|
City_Y_1, Y_X_Axis_1, Y_Y_Axis_1, Y_Z_Axis_1 = "Yalahar", 31353, 32602, 6           --~ { Yalahar }
--=====================================================================================================================================|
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
------------> F ~--------------| Travel to I |----------------------------|
        elseif Label == "Travel to I"
            then
            print ("Traveling to "..City_I_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_I_1, "yes"}, 300)

            gotoLabel("CH Travel to I")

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
------------> F ~--------------| CH Travel to I |-------------------------|
        elseif Label == "CH Travel to I"
            then
            print ("Checking Travel to "..City_I_1.." City ..")
            wait (500)

            if (Self.Position().x == I_X_Axis_1 and Self.Position().y == I_Y_Axis_1 and Self.Position().z == I_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_I_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to I")

            else
                print ("Travelled to "..City_I_1.." City Successfully")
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