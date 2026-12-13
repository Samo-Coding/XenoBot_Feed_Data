--[[

Travelling Modules:
____________________||
______________________________________________[ Variable ]_____________________________________________________________________________|
Illustration:
____________|

City_Variable, Variable_X_Axis, Variable_Y_Axis, Variable_Z_Axis = "---------", 00000, 00000, 0      --~ { City Index By Letters }

--~ A City Name, (X-Point), (Y-Point), (Z-Point) of stand point belong to NPC_Ship on City_Variable ]]


--============================================[ D ]=================================|==================================================|
City_D_1, D_X_Axis_1, D_Y_Axis_1, D_Z_Axis_1 = "Darashia", 32955, 32023, 6          --~ { Darashia, Darama }
--=====================================================================================================================================|

--============================================[ T ]=================================|==================================================|
City_T_1, T_X_Axis_1, T_Y_Axis_1, T_Z_Axis_1 = "Thais", 32955, 32022, 6             --~ { Thais, Tibia, Tyrsung, Transport }
--=====================================================================================================================================|

--============================================[ V ]=================================|==================================================|
City_V_1, V_X_Axis_1, V_Y_Axis_1, V_Z_Axis_1 = "Venore", 33289, 32481, 6            --~ { Venore, Vengoth, Vega }
City_V_2, V_X_Axis_2, V_Y_Axis_2, V_Z_Axis_2 = "Venore", 32310, 32210, 6            --~ { Venore, Vengoth, Vega }
--=====================================================================================================================================|

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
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
            wait (1500)

            if (Self.Position().x == D_X_Axis_1 and Self.Position().y == D_Y_Axis_1 and Self.Position().z == D_Z_Axis_1)
                then
                print ("Failed to Travel to "..City_D_1.." City ..")
                wait (1500)
                
                gotoLabel ("Travel to D")

            else
                print ("Travelled to "..City_D_1.." City Successfully")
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
        end
    end