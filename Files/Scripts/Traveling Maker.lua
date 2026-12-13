--[[
_______________________________________________________________________________________________________________________________________|

--------------------------------------------------------~ Travelling Modules ~---------------------------------------------------------|
_______________________________________________________________________________________________________________________________________|
Illustration:
____________|

local City_Var, Var_X_Axis, Var_Y_Axis, Var_Z_Axis = "---------", 00000, 00000, 0            --~ { City Index By Letters }

--~ A City Name, (X-Point), (Y-Point), (Z-Point) of stand point belong to NPC_Ship on City_Var ]]

--____________________________________________[ A ]____________________________________________________________________________________|
local City_A, A_X_Axis, A_Y_Axis, A_Z_Axis = "Ankrahmun", 00000, 00000, 0          --~ { Ankrahmun, Ab'Dendriel }

--____________________________________________[ Y ]____________________________________________________________________________________|
local City_Y, Y_X_Axis, Y_Y_Axis, Y_Z_Axis = "Yalahar", 32310, 32210, 6            --~ { Yalahar }

--_____________________________________________________________________________________________________________________________________|

registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------~ Travel to A ~---------------------------
    if Label == "Travel to A"
        then
        print ("Traveling to "..City_A.." City ..")

        Walker.Stop()

        Self.SayToNpc ({"hi",City_A, "yes"}, 300)

        gotoLabel("CH Travel to A")

        Walker.Start()
------------> F ~--------------~ Travel to Y ~---------------------------
        elseif Label == "Travel to Y"
            then
            print ("Traveling to "..City_Y.." City ..")

            Walker.Stop()

            Self.SayToNpc ({"hi",City_Y, "yes"}, 300)

            gotoLabel("CH Travel to Y")

            Walker.Start()

--_______________________________________________________________________--
------------> F ~--------------~ CH Travel to A ~------------------------
        elseif Label == "CH Travel to A" then

            print ("Checking Travel to "..City_A.." City ..")
            wait (1500)

            if (Self.Position().x == A_X_Axis and Self.Position().y == A_Y_Axis and Self.Position().z == A_Z_Axis)
                then

                print ("Failed to Travel to "..City_A.." City ..")
                wait (1500)
                gotoLabel ("Travel to A")

            else
                print ("Travelled to "..City_A.." City Successfully")
                wait (1500)

            end

            Walker.Start()
------------> F ~--------------~ CH Travel to Y ~------------------------
        elseif Label == "CH Travel to Y" then

            print ("Checking Travel to "..City_Y.." City ..")
            wait (1500)

            if (Self.Position().x == Y_X_Axis and Self.Position().y == Y_Y_Axis and Self.Position().z == Y_Z_Axis)
                then

                print ("Failed to Travel to "..City_Y.." City ..")
                wait (1500)
                gotoLabel ("Travel to Y")

            else
                print ("Travelled to "..City_Y.." City Successfully")
                wait (1500)

            end

            Walker.Start()
        end
    end



--[[
__________________________________________________________________________________________________________________________|

_--------------------------------------------------~ Index Labels list ~--------------------------------------------------|
__________________________________________________________________________________________________________________________|

Here is a list with all available Labels that can be used:
_________________________________________________________|


___________________
Travel to A
Travel to B
Travel to C
Travel to D
Travel to E
Travel to F
Travel to G
Travel to H
Travel to I
Travel to J
Travel to K
Travel to L
Travel to M
Travel to N
Travel to O
Travel to P
Travel to Q
Travel to R
Travel to S
Travel to T
Travel to U
Travel to V
Travel to W
Travel to X
Travel to Y
Travel to Z


___________________
CH Travel to A
CH Travel to B
CH Travel to C
CH Travel to D
CH Travel to E
CH Travel to F
CH Travel to G
CH Travel to H
CH Travel to I
CH Travel to J
CH Travel to K
CH Travel to L
CH Travel to M
CH Travel to N
CH Travel to O
CH Travel to P
CH Travel to Q
CH Travel to R
CH Travel to S
CH Travel to T
CH Travel to U
CH Travel to V
CH Travel to W
CH Travel to X
CH Travel to Y
CH Travel to Z


__________________________________________________________________________________________________________________________|

Cities & Islands Names Reference Guide:
______________________________________|


___________________
[A]
----------
Ankrahmun
Ab'Dendriel

___________________
[B]
----------
Banuta

___________________
[C]
----------
Carlin
Cormaya
Calassa
Centre
Chor

___________________
[D]
----------
Darashia
Darama

___________________
[E]
----------
Edron
Eremo
East

___________________
[F]
----------
Farmine
Fenrock
Fibula
Folda
Femur Hills

___________________
[G]
----------
Goroma
Gray Island

___________________
[H]
----------
Helheim

___________________
[I]
----------
Isle of the Kings
Island of Destiny

___________________
[K]
----------
Krailos
Kazordoon

___________________
[L]
----------
Liberty Bay

___________________
[M]
----------
Mistrock
Meriana
Meluna

___________________
[N]
----------
Nargor
Nibelor

___________________
[O]
----------
Oramond
Okolnir

___________________
[P]
----------
Port Hope
Peg Leg
Passage

___________________
[R]
----------
Roshamuul
Raider Camp

___________________
[S]
----------
Senja
Svargrond

___________________
[T]
----------
Thais
Tibia
Tyrsung
Transport

___________________
[V]
----------
Venore
Vengoth
Vega

___________________
[W]
----------
West

___________________
[Y]
----------
Yalahar


______________________________________
Reserved Unused Index:
_____________________|

 [J] - [Q] - [U] - [X] - [Z]


__________________________________________________________________________________________________________________________|
Created.By :  Samoxx
____________________|


--]]
