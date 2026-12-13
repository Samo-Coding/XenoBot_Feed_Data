--============================================[ O ]=================================|==================================================|
City_O_1, O_X_Axis_1, O_Y_Axis_1, O_Z_Axis_1 = "Okolnir", 32255, 31197, 7           --~ { Okolnir }
--============================================[ S ]=================================|==================================================|
City_S_1, S_X_Axis_1, S_Y_Axis_1, S_Z_Axis_1 = "Svargrond", 32955, 32023, 6         --~ { Svargrond }
City_S_2, S_X_Axis_2, S_Y_Axis_2, S_Z_Axis_2 = "Svargrond", 32224, 31381, 7         --~ { Svargrond }
--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 32341, 31109, 6             --~ { Thais }
--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 32818, 31278, 5            --~ { Venore }
City_V_2, V_X_Axis_2, V_Y_Axis_2, V_Z_Axis_2 = "Venore", 32817, 31278, 5            --~ { Venore }
--============================================[ Y ]=================================|==================================================|
City_Y_1, Y_X_Axis_1, Y_Y_Axis_1, Y_Z_Axis_1 = "Yalahar", 32955, 32022, 6           --~ { Yalahar }
City_Y_2, Y_X_Axis_2, Y_Y_Axis_2, Y_Z_Axis_2 = "Yalahar", 32310, 32209, 6           --~ { Yalahar }
--=====================================================================================================================================|
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Travel to O |----------------------------|
        if Label == "Travel to O"
            then
            print ("Traveling to "..City_O_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_O_1, "yes"}, 300)

            gotoLabel("CH Travel to O")

            Walker.Start()
------------> F ~--------------| Travel to S |----------------------------|
        elseif Label == "Travel to S"
            then
            print ("Traveling to "..City_S_1.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_S_1, "yes"}, 300)

            gotoLabel("CH Travel to S")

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
------------> F ~--------------| Travel to S_2 |--------------------------|
        elseif Label == "Travel to S_2"
            then
            print ("Traveling to "..City_S_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_S_2, "yes"}, 300)

            gotoLabel("CH T to S_2")

            Walker.Start()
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
------------> F ~--------------| CH Travel to O |-------------------------|
        elseif Label == "CH Travel to O"
            then
            print ("Checking Travel to "..City_O_1.." City ..")
            wait (500)

            if (Self.Position().x == O_X_Axis_1 and Self.Position().y == O_Y_Axis_1 and Self.Position().z == O_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_O_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to O")
            else
                print ("Travelled to "..City_O_1.." City Successfully")
            end

            Walker.Start()
------------> F ~--------------| CH Travel to S |-------------------------|
        elseif Label == "CH Travel to S"
            then
            print ("Checking Travel to "..City_S_1.." City ..")
            wait (500)

            if (Self.Position().x == S_X_Axis_1 and Self.Position().y == S_Y_Axis_1 and Self.Position().z == S_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_S_1.." City ..")
                wait (500)
                
                gotoLabel ("Travel to S")

            else
                print ("Travelled to "..City_S_1.." City Successfully")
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
------------> F ~--------------| CH T to S_2    |-------------------------|
        elseif Label == "CH T to S_2"
            then
            print ("Checking Travel to "..City_S_2.." City ..")
            wait (500)

            if (Self.Position().x == S_X_Axis_2 and Self.Position().y == S_Y_Axis_2 and Self.Position().z == S_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_S_2.." City ..")
                wait (500)
                
                gotoLabel ("Travel to S_2")

            else
                print ("Travelled to "..City_S_2.." City Successfully")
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
------------> F ~--------------| CH T to Y_2    |-------------------------|
        elseif Label == "CH T to Y_2"
            then
            print ("Checking Travel to "..City_Y_2.." City ..")
            wait (500)

            if (Self.Position().x == Y_X_Axis_2 and Self.Position().y == Y_Y_Axis_2 and Self.Position().z == Y_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_Y_2.." City ..")
                wait (500)
                
                gotoLabel ("Travel to Y_2")

            else
                print ("Travelled to "..City_Y_2.." City Successfully")
            end

            Walker.Start()
        end
    end