--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Mana   = 100                                                   --~ Amount of Manas to Leave
Mana_ID      = 238                                                   --~ Great Mana Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Health = 100                                                   --~ Amount of Healths to Leave
Health_ID    = 23374                                                 --~ Ultimate Spirit Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Rune (1)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Rune1  = 50                                                    --~ Amount of First Type of Runes to Leave
Rune1_ID     = 3161                                                  --~ Avalanche
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (1)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Ammo1  = 50                                                    --~ Amount of First Type of Ammunition to Leave
Ammo1_ID     = 35901                                                 --~ Diamond Arrow
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (2)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Ammo2  = 200                                                   --~ Amount of Second Type of Ammunition to Leave
Ammo2_ID     = 35902                                                 --~ Spectral Bolt
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature = Creature.GetByID(Self.ID())                         --~ Fixed Local Input, Not to Edit or Change
-- - - - - - - - - -- ~--------------------: Registration :----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Various Inputs         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Stamina :---------------|-~__________________________________________________|
Leave_Stamina = 14 * 60                                              --~ Amount of Stamina to Leave Hunting {<= 15 Hours}
-- - - - - - - - - -- ~--------------------: Capacity :--------------|-~__________________________________________________|
Leave_Capacity = 0                                                   --~ Set it only if you are not using {CH Modules_2}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Offline Training        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Names_List ={
{Training_Axe   = '', '', '',},                                      --~ Chracters' Names of Offline Training { Axe   }
{Training_Sword = '', '', '',},                                      --~ Chracters' Names of Offline Training { Sword }
{Training_Club  = '', '', '',},                                      --~ Chracters' Names of Offline Training { Club  }
{Training_Pally = 'Samoxx Rp', '', '',},                             --~ Chracters' Names of Offline Training { Pally }
{Training_Magic = '', '', '',}}                                      --~ Chracters' Names of Offline Training { Magic }
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Anti Red-Skull         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_Red_Skull = true                                                --~ Perform {Anti_Red_Skull} System
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Haster, Runner & Speller    |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Haster  = true                                                       --~ Do {Haster_Spell} if < {Monster_Count} on Hunting
Runner  = true                                                       --~ Do {Runner_Spell} on Leave Hunting
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
Haster_Spell  = "Utani Hur"                                          --~ Haste
Runner_Spell  = "Utani Hur"                                          --~ Haste
-- - - - - - - - - -- ~--------------------: Spells' Manas :---------|-~__________________________________________________|
Haster_Mana  = 60                                                    --~ 60 Amount of {Haster_Mana} Needed to Cast
Runner_Mana  = 60                                                    --~ 60 Amount of {Runner_Mana} Needed to Cast
-- - - - - - - - - -- ~--------------------: Ambient :---------------|-~__________________________________________________|
Monster_Range = 9                                                    --~ Range of Targetable Monsters which are in Screen
Monster_Count = 1                                                    --~ Amount of Monsters which are Existed
-- - - - - - - - - -- ~--------------------: Cure :------------------|-~__________________________________________________|
Cure_In_PZ  = true                                                   --~ Cast Self.Cure Spells {If}     in PZ
Cure_Out_PZ = false                                                  --~ Cast Self.Cure Spells {If.Not} in PZ
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         CH.Demons Respawn      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Demons_1 = true                                                      --~ Allow going to the first demon's respawn ? Center
Demons_2 = false                                                     --~ Allow going to the second demon's respawn ? East
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| CH Stamina     |-----------------------|
    if Label == "CH Stamina"
        then
        print ("Checking your Stamina ..")
        if Self.Stamina() <= (Leave_Stamina)
            then
            print ("No more hunt, Due to your Low Stamina")
            for _, name in ipairs(Names_List)
                do

                if Self.Name() == name.Training_Axe
                    then
                    print ("On way to Axe offline Training and Exit")
                    
                    gotoLabel("Training Axe")

                    elseif Self.Name() == name.Training_Sword
                        then
                        print ("On way to Sword offline Training and Exit")
                        
                        gotoLabel("Training Sword")

                        elseif Self.Name() == name.Training_Club
                            then
                            print ("On way to Club offline Training and Exit")
                            
                            gotoLabel("Training Club")

                            elseif Self.Name() == name.Training_Pally
                                then
                                print ("On way to Pally offline Training and Exit")
                                
                                gotoLabel("Training Pally")

                                elseif Self.Name() == name.Training_Magic
                                    then
                                    print ("On way to Magic offline Training and Exit")
                                    
                                    gotoLabel("Training Magic")
                                end
                            end

                        else
                            print ("Good Stamina, Restart a New Hunting Round")
                            gotoLabel ("Depot")
                        end
--_______________________________________________________________________--
------------> F ~--------------| Checker_1      |-----------------------|
        elseif Label == "Checker_1"
            then
            Module.Start ('Timer CH_1')
            Module.Stop ('Timer CH_2')
            Module.Stop ('Timer CH_3')
            print ("Checker_1\nOf all your modules, Please wait..")
            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                Targeting.Stop()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_1")
                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    Targeting.Stop()
                    Looter.Stop()
                    Module.Stop ('Haster')
                    Module.Start ('Runner')         
                    gotoLabel ("Leaving_1")
                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        Targeting.Stop()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_1")
                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            Targeting.Stop()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_1")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                Targeting.Stop()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_1")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Checker_2      |-----------------------|
        elseif Label == "Checker_2"
            then
            Module.Start ('Timer CH_2')
            Module.Stop ('Timer CH_1')
            Module.Stop ('Timer CH_3')
            print ("Checker_2\nOf all your modules, Please wait..")
            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                Targeting.Stop()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_2")
                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    Targeting.Stop()
                    Looter.Stop()
                    Module.Stop ('Haster')
                    Module.Start ('Runner')
                    gotoLabel ("Leaving_2")
                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        Targeting.Stop()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_2")
                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            Targeting.Stop()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_2")
                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                Targeting.Stop()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_2")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Checker_3      |-----------------------|
        elseif Label == "Checker_3"
            then
            Module.Start ('Timer CH_3')
            Module.Stop ('Timer CH_1')
            Module.Stop ('Timer CH_2')
            print ("Checker_3\nOf all your modules, Please wait..")
            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                Targeting.Stop()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_3")
                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    Targeting.Stop()
                    Looter.Stop()
                    Module.Stop ('Haster')
                    Module.Start ('Runner')
                    gotoLabel ("Leaving_3")
                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        Targeting.Stop()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_3")
                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            Targeting.Stop()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_3")
                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                Targeting.Stop()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_3")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Demons_1       |-----------------------|
        elseif Label == "Demons_1"
            then
                if Demons_1
                    then
                        ------------------------------------------------|
                        Self.StopAttack()
                        Targeting.Stop()
                        Looter.Stop()
                        ------------------------------------------------|
                        Module.Stop ('Timer CH_1')
                        Module.Stop ('Timer CH_2')
                        Module.Stop ('Timer CH_3')
                        ------------------------------------------------|
                        print ("Entering demon's respawn\nSetup Modules, Please wait..")
                        gotoLabel ("Enter Demons_1")
                        Module.Start ('T_Checker_1')
                    else
                        print ("Skipped demon's respawn\nContinue Hunting ..")
                        gotoLabel ("Skip Demons_1")
                        Module.Stop ('T_Checker_1')
                    end
------------> F ~--------------| Demons_2       |-----------------------|
        elseif Label == "Demons_2"
            then
                if Demons_2
                    then
                        Self.StopAttack()
                        Targeting.Stop()
                        Looter.Stop()
                        ------------------------------------------------|
                        Module.Stop ('Timer CH_1')
                        Module.Stop ('Timer CH_2')
                        Module.Stop ('Timer CH_3')
                        ------------------------------------------------|
                        print ("Entering demon's respawn\nSetup Modules, Please wait..")
                        gotoLabel ("Enter Demons_1")
                        Module.Start ('T_Checker_2')
                    else
                        print ("Skipped demon's respawn\nContinue Hunting ..")
                        gotoLabel ("Skip Demons_2")
                        Module.Stop ('T_Checker_2')
                    end
------------> F ~--------------|End/Skip Demons_1|----------------------|
        elseif Label == "End Demons_1"
            or Label == "Skip Demons_1"
            then
                Module.Stop ('T_Checker_1')
------------> F ~--------------|End/Skip Demons_2|----------------------|
        elseif Label == "End Demons_2"
            or Label == "Skip Demons_2"
            then
                Module.Stop ('T_Checker_2')
--_______________________________________________________________________--
------------~ P <--------------~ Leaving_X      |-----------------------|
        elseif Label == "Leaving_1"
            or Label == "Leaving_2"
            or Label == "Leaving_3"
            then
            print ("Leaving_(X) Drain, Redirect path ..")
            Module.Stop ('T_Checker_1')
            Module.Stop ('T_Checker_2')
            ------------------------------------------------------------|
            Module.Stop ('Timer CH_1')
            Module.Stop ('Timer CH_2')
            Module.Stop ('Timer CH_3')
------------> F ~--------------| Leaving_X_Func |-----------------------|
        elseif Label == "Leaving_1_Func"
            or Label == "Leaving_2_Func"
            or Label == "Leaving_3_Func"
            then
            print ("Transfer to (Leave_Hunt) Label ..")
            gotoLabel ("Leave_Hunt")
------------> F ~--------------| Leaving_D_1/2  |-----------------------|
        elseif Label == "Leaving_D_1"
            or Label == "Leaving_D_2"
            then
            print ("Stopping T_Checker_1 Module ..")
            Module.Stop ('T_Checker_1')
            Module.Stop ('T_Checker_2')    
--_______________________________________________________________________--
--_______________________________________________________________________--
------------> F ~--------------| Start_Hunt     |-----------------------|
        elseif Label == "Start_Hunt"
            then
            print ("Start Hunting..")

            Targeting.Start()
            Walker.Start()
            Looter.Start()
            Module.Start ('Timer CH_1')
            Module.Stop ('Timer CH_2')
            Module.Stop ('Timer CH_3')
            Module.Start ('Haster')
            Module.Stop  ('Runner')
------------> F ~--------------| Leave_Hunt     |-----------------------|
        elseif Label == "Leave_Hunt"
            then
            print ("Stop Hunting, On way back to the City")
            Module.Stop ('Timer CH_1')
            Module.Stop ('Timer CH_2')
            Module.Stop ('Timer CH_3')
            Module.Stop  ('Haster')
            Module.Start ('Runner')
        end
    end
--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|
-----------------------------------------------| A.Red-Skull |------------------------------------------------------------|
Module.New ('Anti Red-Skull', function(Module)
    GenericTextMessageProxy.OnReceive("", function(proxy, message)
        if Anti_Red_Skull
            and (string.find(string.lower(message), "not justified"))
            then
                os.exit()
            end
        end)
    end)
-----------------------------------------------| T_Checker_1 |------------------------------------------------------------|
Module.New ('T_Checker_1',    function(Module)
    print ("Demon's Timer Checker_1\nOf all your modules, Please wait..")
            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                Targeting.Stop()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_D_1")
                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    Targeting.Stop()
                    Looter.Stop()
                    Module.Stop ('Haster')
                    Module.Start ('Runner')         
                    gotoLabel ("Leaving_D_1")
                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        Targeting.Stop()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_D_1")
                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            Targeting.Stop()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_D_1")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                Targeting.Stop()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_D_1")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)
-----------------------------------------------| T_Checker_2 |------------------------------------------------------------|
Module.New ('T_Checker_2',    function(Module)
    print ("Demon's Timer Checker_2\nOf all your modules, Please wait..")
            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                Targeting.Stop()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_D_2")
                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    Targeting.Stop()
                    Looter.Stop()
                    Module.Stop ('Haster')
                    Module.Start ('Runner')         
                    gotoLabel ("Leaving_D_2")
                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        Targeting.Stop()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_D_2")
                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            Targeting.Stop()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_D_2")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                Targeting.Stop()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_D_2")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)
-----------------------------------------------| Timer CH_1  |------------------------------------------------------------|
Module.New ('Timer CH_1',     function(Module)
    print ("Timer CH_1\nOf all your modules, Please wait..")
            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                Targeting.Stop()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_1")
                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    Targeting.Stop()
                    Looter.Stop()
                    Module.Stop ('Haster')
                    Module.Start ('Runner')         
                    gotoLabel ("Leaving_1")
                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        Targeting.Stop()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_1")
                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            Targeting.Stop()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_1")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                Targeting.Stop()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_1")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)
-----------------------------------------------| Timer CH_2  |------------------------------------------------------------|
Module.New ('Timer CH_2',     function(Module)
    print ("Timer CH_2\nOf all your modules, Please wait..")
            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                Targeting.Stop()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_2")
                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    Targeting.Stop()
                    Looter.Stop()
                    Module.Stop ('Haster')
                    Module.Start ('Runner')         
                    gotoLabel ("Leaving_2")
                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        Targeting.Stop()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_2")
                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            Targeting.Stop()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_2")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                Targeting.Stop()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_2")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)
-----------------------------------------------| Timer CH_3  |------------------------------------------------------------|
Module.New ('Timer CH_3',     function(Module)
    print ("Timer CH_3\nOf all your modules, Please wait..")
            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                Targeting.Stop()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_3")
                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    Targeting.Stop()
                    Looter.Stop()
                    Module.Stop ('Haster')
                    Module.Start ('Runner')         
                    gotoLabel ("Leaving_3")
                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        Targeting.Stop()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_3")
                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            Targeting.Stop()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_3")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                Targeting.Stop()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_3")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)
-----------------------------------------------| Haster      |------------------------------------------------------------|
Module.New ('Haster',         function(Module)
    if Haster
        and not Self.isInPz()
        and not Self.isHasted()
        and Self.CanCastSpell (Haster_Spell)
        and (#Self.GetTargets(Monster_Range) < Monster_Count)
        then
        Self.Cast (Haster_Spell, Haster_Mana)
        end
end, false)
-----------------------------------------------| Runner      |------------------------------------------------------------|
Module.New ('Runner',         function(Module)
    if Runner
        and not Self.isInPz()
        and not Self.isHasted() 
        and Self.CanCastSpell (Runner_Spell)
        then
        Self.Cast (Runner_Spell, Runner_Mana)
    end
    end)
-----------------------------------------------| Cure        |------------------------------------------------------------|
Module.New ('Cure',           function(Module)
    if Cure_In_PZ
        and Self.isInPz()
        then

        if Self.isPoisoned()
            and Self.CanCastSpell ("Exana Pox")
            then
            Self.Cast ("Exana Pox", 30)
        end

        wait (1000)

        if Self.isBleeding()
            and Self.CanCastSpell ("Exana Kor")
            then
            Self.Cast ("Exana Kor", 30)
        end

        wait (1000)

        if Self.isCursed()
            and Self.CanCastSpell ("Exana Mort")
            then
            Self.Cast ("Exana Mort", 40)
        end

        wait (1000)

        if Self.isBurning()
            and Self.CanCastSpell ("Exana Flam")
            then
            Self.Cast ("Exana Flam", 30)
        end
        
        wait (1000)

        if Self.isElectrified()
            and Self.CanCastSpell ("Exana ViS")
            then
            Self.Cast ("Exana Vis", 30)
        end

    elseif Cure_Out_PZ
        and not Self.isInPz()
        then
        
        if Self.isPoisoned()
            and Self.CanCastSpell ("Exana Pox")
            then
            Self.Cast ("Exana Pox", 30)
        end

        wait (1000)

        if Self.isBleeding()
            and Self.CanCastSpell ("Exana Kor")
            then
            Self.Cast ("Exana Kor", 30)
        end

        wait (1000)

        if Self.isCursed()
            and Self.CanCastSpell ("Exana Mort")
            then
            Self.Cast ("Exana Mort", 40)
        end

        wait (1000)

        if Self.isBurning()
            and Self.CanCastSpell ("Exana Flam")
            then
            Self.Cast ("Exana Flam", 30)
        end
        
        wait (1000)

        if Self.isElectrified()
            and Self.CanCastSpell ("Exana ViS")
            then
            Self.Cast ("Exana Vis", 30)
        end
    end
    end)
--________________________________________________________________________________________________________________________|
