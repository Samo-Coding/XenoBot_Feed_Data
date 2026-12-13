--[[

Travelling Modules:
____________________||
______________________________________________[ Variable ]_____________________________________________________________________________|
Illustration:
____________|

City_Variable, Variable_X_Axis, Variable_Y_Axis, Variable_Z_Axis = "---------", 00000, 00000, 0      --~ { City Index By Letters }

--~ A City Name, (X-Point), (Y-Point), (Z-Point) of stand point belong to NPC_Ship on City_Variable ]]
--============================================[ A ]=================================|==================================================|
City_A_1, A_X_Axis_1, A_Y_Axis_1, A_Z_Axis_1 = "Ankrahmun", 32955, 32022, 6         --~ { Ankrahmun, Ab'Dendriel }
City_A_2, A_X_Axis_2, A_Y_Axis_2, A_Z_Axis_2 = "Ankrahmun", 32955, 32021, 6         --~ { Ankrahmun, Ab'Dendriel }
--=====================================================================================================================================|
--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 32955, 32023, 6             --~ { Thais, Tibia, Tyrsung, Transport }
--=====================================================================================================================================|
--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 33092, 32884, 6            --~ { Venore, Vengoth, Vega }
City_V_2, V_X_Axis_2, V_Y_Axis_2, V_Z_Axis_2 = "Venore", 33091, 32884, 6            --~ { Venore, Vengoth, Vega }
City_V_3, V_X_Axis_3, V_Y_Axis_3, V_Z_Axis_3 = "Venore", 32310, 32209, 6            --~ { Venore, Vengoth, Vega }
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
------------> F ~--------------| Travel to A_2 |--------------------------|
        elseif Label == "Travel to A_2"
            then
            print ("Traveling to "..City_A_2.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_A_2, "yes"}, 300)

            gotoLabel("CH T to A_2")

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
------------> F ~--------------| Travel to V_3 |--------------------------|
        elseif Label == "Travel to V_3"
            then
            print ("Traveling to "..City_V_3.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_V_3, "yes"}, 300)

            gotoLabel("CH T to V_3")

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
------------> F ~--------------| CH T to A_2    |-------------------------|
        elseif Label == "CH T to A_2"
            then
            print ("Checking Travel to "..City_A_2.." City ..")
            wait (500)

            if (Self.Position().x == A_X_Axis_2 and Self.Position().y == A_Y_Axis_2 and Self.Position().z == A_Z_Axis_2)
                then
                print ("Failed to Travel to "..City_A_2.." City ..")
                wait (500)
                
                gotoLabel ("Travel to A_2")

            else
                print ("Travelled to "..City_A_2.." City Successfully")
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
--_________________________________________________________________________--
------------> F ~--------------| CH T to V_3    |-------------------------|
        elseif Label == "CH T to V_3"
            then
            print ("Checking Travel to "..City_V_3.." City ..")
            wait (500)

            if (Self.Position().x == V_X_Axis_3 and Self.Position().y == V_Y_Axis_3 and Self.Position().z == V_Z_Axis_3)
                then
                print ("Failed to Travel to "..City_V_3.." City ..")
                wait (500)
                
                gotoLabel ("Travel to V_3")

            else
                print ("Travelled to "..City_V_3.." City Successfully")
            end

            Walker.Start()
        end
    end
