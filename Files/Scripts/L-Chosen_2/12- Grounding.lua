--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Configuration         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Tool_ID = 9596                   --~| Squeezing Gear of Girlpower --~| The Tool_ID, That you want to use on a spot.
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Main_Backpack = "Crystal Backpack"                                   --~ The Main_Backpack name that you are wearing it.
P_X_Axis, P_Y_Axis, P_Z_Axis = 33345, 31116, 7                       --~ The Position_(X,Y,Z) of the hole ground spot.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Registration :----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| Grounding         |----------------------|
if Label == "Grounding"
    then
        print ("Grounding Position\nUsing tool for opening, Please wait..")

        Walker.Stop()

        if (Self.ItemCount(Tool_ID) == 1)
            then
                local BP_1 = Container(Main_Backpack)
                BP_1:UseItemWithGround(0, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(1, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(2, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(3, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(4, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(5, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(6, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(7, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(8, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(9, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(10, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(11, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(12, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(13, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(14, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(15, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(16, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(17, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(18, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(19, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(20, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(21, P_X_Axis, P_Y_Axis, P_Z_Axis)
                BP_1:UseItemWithGround(22, P_X_Axis, P_Y_Axis, P_Z_Axis)

            end

            Walker.Start()
        end
    end
