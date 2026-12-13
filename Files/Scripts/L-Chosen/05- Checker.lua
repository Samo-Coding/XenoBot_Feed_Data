--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Mana  = 100                                                    --~ Amount of Manas to Leave
Mana_ID     = 23374                                                  --~ Ultimate Spirit Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (1)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Ammo1 = 100                                                     --~ Amount of First Type of Ammunition to Leave
Ammo1_ID    = 35901                                                  --~ Diamond Arrow
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (2)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Ammo2 = 100                                                     --~ Amount of Second Type of Ammunition to Leave
Ammo2_ID    = 35902                                                  --~ Spectral Bolt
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
{Training_Pally = 'Samoxx', '', '',},                                --~ Chracters' Names of Offline Training { Pally }
{Training_Magic = '', '', '',}}                                      --~ Chracters' Names of Offline Training { Magic }
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Anti Red-Skull         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_Red_Skull = true                                                --~ Perform {Anti_Red_Skull} System
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Haster, Runner & Speller    |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Haster  = false                                                      --~ Do {Haster_Spell} if < {Monster_Count} on Hunting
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
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| CH Stamina     |-----------------------|
    if Label == "CH Stamina"
        then
        print ("Checking your Stamina ..")
        wait (500)

        if Self.Stamina() <= (Leave_Stamina)
            then
            print ("No more hunt, Due to your Low Stamina")
            wait (500)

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
                            wait(500)
                            
                            gotoLabel ("Depot")
                        end
--_______________________________________________________________________--
------------> F ~--------------| Checker_1      |-----------------------|
        elseif Label == "Checker_1"
            then
                Module.Stop ('Timer CH_2')
                Module.Stop ('Timer CH_3')
                Module.Stop ('Timer CH_4')
                Module.Stop ('Timer CH_5')
                Module.Start ('Timer CH_1')
------------> F ~--------------| Checker_2      |-----------------------|
        elseif Label == "Checker_2"
            then
                Module.Stop ('Timer CH_1')
                Module.Stop ('Timer CH_3')
                Module.Stop ('Timer CH_4')
                Module.Stop ('Timer CH_5')
                Module.Start ('Timer CH_2')
------------> F ~--------------| Checker_3      |-----------------------|
        elseif Label == "Checker_3"
            then
                Module.Stop ('Timer CH_1')
                Module.Stop ('Timer CH_2')
                Module.Stop ('Timer CH_4')
                Module.Stop ('Timer CH_5')
                Module.Start ('Timer CH_3')
------------> F ~--------------| Checker_4      |-----------------------|
        elseif Label == "Checker_4"
            then
                Module.Stop ('Timer CH_1')
                Module.Stop ('Timer CH_2')
                Module.Stop ('Timer CH_3')
                Module.Stop ('Timer CH_5')
                Module.Start ('Timer CH_4')
------------> F ~--------------| Checker_5      |-----------------------|
        elseif Label == "Checker_5"
            then
                Module.Stop ('Timer CH_1')
                Module.Stop ('Timer CH_2')
                Module.Stop ('Timer CH_3')
                Module.Stop ('Timer CH_4')
                Module.Start ('Timer CH_5')
--_______________________________________________________________________--
------------~ P <--------------~ Leaving_X      |-----------------------|
        elseif Label == "Leaving_1"
            or Label == "Leaving_2"
            or Label == "Leaving_3"
            or Label == "Leaving_4"
            or Label == "Leaving_5"
            or Label == "Stop Timer"
            then
            print ("Leaving_(X) Drain, Redirect path ..")
            Module.Stop ('Timer CH_1')
            Module.Stop ('Timer CH_2')
            Module.Stop ('Timer CH_3')
            Module.Stop ('Timer CH_4')
            Module.Stop ('Timer CH_5')
------------> F ~--------------| Leaving_X_Func |-----------------------|
        elseif Label == "Leaving_1_Func"
            or Label == "Leaving_2_Func"
            or Label == "Leaving_3_Func"
            or Label == "Leaving_4_Func"
            or Label == "Leaving_5_Func"
            then
            print ("Transfer to (Leave_Hunt) Label ..")
            gotoLabel ("Leave_Hunt")
--_______________________________________________________________________--
------------> F ~--------------| Start_Reverse  |-----------------------|
        elseif Label == "Start_Reverse"
            then
            print ("Start The Reverse Hunting..")
            loadSettings ("Targeting All Dynamic", "Targeting")
            Targeting.Start()
            Looter.Stop()
            Module.Start ('Haster')
            Module.Stop  ('Runner')
------------> F ~--------------| Start_Hunt     |-----------------------|
        elseif Label == "Start_Hunt"
            then
            print ("Start Hunting ..")
            loadSettings ("Targeting All Priority", "Targeting")
            Targeting.Start()
            Walker.Start()
            Looter.Start()
            Module.Start ('Haster')
            Module.Stop  ('Runner')
------------> F ~--------------| Leave_Hunt     |-----------------------|
        elseif Label == "Leave_Hunt"
            then
            print ("Stop Hunting, On way back to the City")
            loadSettings ("Targeting If Stuck", "Targeting")
            Module.Stop ('Timer CH_1')
            Module.Stop ('Timer CH_2')
            Module.Stop ('Timer CH_3')
            Module.Stop ('Timer CH_4')
            Module.Stop ('Timer CH_5')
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
-----------------------------------------------| Timer CH_1  |------------------------------------------------------------|
Module.New ('Timer CH_1',     function(Module)
            if Self.ItemCount (Mana_ID)   < (Leave_Mana)
                then
                print ("Low Potions, Going back to buy Potions")
                loadSettings ("Targeting If Stuck", "Targeting")
                Targeting.Start()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_1")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        loadSettings ("Targeting If Stuck", "Targeting")
                        Targeting.Start()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_1")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            loadSettings ("Targeting If Stuck", "Targeting")
                            Targeting.Start()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_1")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                loadSettings ("Targeting If Stuck", "Targeting")
                                Targeting.Start()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_1")
                            else
                                print ("Timer CH_1\nSufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)
-----------------------------------------------| Timer CH_2  |------------------------------------------------------------|
Module.New ('Timer CH_2',     function(Module)
            if Self.ItemCount (Mana_ID)   < (Leave_Mana)
                then
                print ("Low Potions, Going back to buy Potions")
                loadSettings ("Targeting If Stuck", "Targeting")
                Targeting.Start()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_2")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        loadSettings ("Targeting If Stuck", "Targeting")
                        Targeting.Start()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_2")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            loadSettings ("Targeting If Stuck", "Targeting")
                            Targeting.Start()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_2")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                loadSettings ("Targeting If Stuck", "Targeting")
                                Targeting.Start()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_2")
                            else
                                print ("Timer CH_2\nSufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)
-----------------------------------------------| Timer CH_3  |------------------------------------------------------------|
Module.New ('Timer CH_3',     function(Module)
            if Self.ItemCount (Mana_ID)   < (Leave_Mana)
                then
                print ("Low Potions, Going back to buy Potions")
                loadSettings ("Targeting If Stuck", "Targeting")
                Targeting.Start()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_3")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        loadSettings ("Targeting If Stuck", "Targeting")
                        Targeting.Start()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_3")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            loadSettings ("Targeting If Stuck", "Targeting")
                            Targeting.Start()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_3")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                loadSettings ("Targeting If Stuck", "Targeting")
                                Targeting.Start()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_3")
                            else
                                print ("Timer CH_3\nSufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)
-----------------------------------------------| Timer CH_4  |------------------------------------------------------------|
Module.New ('Timer CH_4',     function(Module)
            if Self.ItemCount (Mana_ID)   < (Leave_Mana)
                then
                print ("Low Potions, Going back to buy Potions")
                loadSettings ("Targeting If Stuck", "Targeting")
                Targeting.Start()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_4")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        loadSettings ("Targeting If Stuck", "Targeting")
                        Targeting.Start()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_4")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            loadSettings ("Targeting If Stuck", "Targeting")
                            Targeting.Start()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_4")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                loadSettings ("Targeting If Stuck", "Targeting")
                                Targeting.Start()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_4")
                            else
                                print ("Timer CH_4\nSufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)
-----------------------------------------------| Timer CH_5  |------------------------------------------------------------|
Module.New ('Timer CH_5',     function(Module)
            if Self.ItemCount (Mana_ID)   < (Leave_Mana)
                then
                print ("Low Potions, Going back to buy Potions")
                loadSettings ("Targeting If Stuck", "Targeting")
                Targeting.Start()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_5")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        loadSettings ("Targeting If Stuck", "Targeting")
                        Targeting.Start()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_5")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            loadSettings ("Targeting If Stuck", "Targeting")
                            Targeting.Start()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_5")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                loadSettings ("Targeting If Stuck", "Targeting")
                                Targeting.Start()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_5")
                            else
                                print ("Timer CH_5\nSufficient Modules, Continue Hunting ..")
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
