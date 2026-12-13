--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Auto Bucket          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Empty_Bucket_ID =  39242                                             --~ The Empty_Bucket_ID, The want to be filled in.
Filled_Bucket_ID = 39244                                             --~ The Filled_Bucket_ID, That already filled in.
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Main_Backpack = "backpack of holding"                                --~ The Main_Backpack name that you are wearing it.
T_P_X, T_P_Y, T_P_Z = 33796, 32682, 10                               --~ The Position_(X,Y,Z) of water ground target.
U_P_X, U_P_Y, U_P_Z = 33798, 32689, 10                               --~ The Position_(X,Y,Z) of using water on ground.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Intro.Settings :--------|-~__________________________________________________|
Targeting.Stop()                                                     --~ Set {Targeting} Option Enabled, else set to .Stop
Walker.Stop()                                                        --~ Set {Walker}    Option Disabled, else set to .Stop
Looter.Stop()                                                        --~ Set {Looter}    Option Disabled, else set to .Stop
-- - - - - - - - - -- ~--------------------: Registration :----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| Standing          |----------------------|
    if Label == "Standing"
        then
        print ("Standing Position\nFilling The Bucket, Please wait..")

        Walker.Stop()

        if (Self.ItemCount(Empty_Bucket_ID) == 1)
            then
                Module.Start ('Bucketing')

            elseif (Self.ItemCount(Filled_Bucket_ID) == 1)
                then
                    Module.Stop ('Bucketing')
                    gotoLabel("Using")
                end

                Walker.Start()
--_______________________________________________________________________--
------------> F ~--------------| Using    |----------------------|
        elseif Label == "Using"
            then
                print ("Using the Filled Bucket\nNow, Please wait..")
                Walker.Stop()
                local BP_1 = Container(Main_Backpack)
                BP_1:UseItemWithGround(0, U_P_X, U_P_Y, U_P_Z)
            end
            Walker.Start()
        end
--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~| Scripts |~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|
Module.New('Bucketing', function(mod)
    local BP_1 = Container(Main_Backpack)
    BP_1:UseItemWithGround(0, T_P_X, T_P_Y, T_P_Z)
end, false)

--gotoLabel("NPC_Potions")