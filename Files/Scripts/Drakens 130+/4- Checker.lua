--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Mana   = 100                                                   --~ Amount of Manas to Leave
Mana_ID      = 237                                                   --~ Strong Mana Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Health = 50                                                    --~ Amount of Healths to Leave
Health_ID    = 7643                                                  --~ Ultimate Health Potion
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
Total_Capacity   = 0000                                              --~ Nunmber of Supplies × Capacity Per.1x.Supply
Leave_Capacity   = 1                                                 --~ Set it only if you are not using {CH Modules_2}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: You have to choose only one option from the above two inputs, Total_Capacity will be choosed for {CH Modules_2}.
--Total_Capacity =  {Nunmber.of.Supplies} × {Capacity Per.1x.Supply}, Set it only if you're going to use {CH Modules_2}.
--Leave_Capacity = Set it only if you aren't using {CH Modules_2}, Then set it as your wanted amount of capacity to leave.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Offline Training        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Names_List ={
{Training_Axe   = '', '', '',},                                      --~ Chracters' Names of Offline Training { Axe   }
{Training_Sword = 'Samoxx', 'Samox', 'Mini Samoxx',},                --~ Chracters' Names of Offline Training { Sword }
{Training_Club  = '', '', '',},                                      --~ Chracters' Names of Offline Training { Club  }
{Training_Pally = '', '', '',},                                      --~ Chracters' Names of Offline Training { Pally }
{Training_Magic = '', '', '',}}                                      --~ Chracters' Names of Offline Training { Magic }

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Anti Red-Skull         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_Red_Skull = true                                                --~ Perform {Anti_Red_Skull} System
Frags_Checker  = "!Kills"                                            --~ Say This Spell to Check, How Many of Your Frags ?
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Haster, Runner & Speller    |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Haster  = true                                                       --~ Do {Haster_Spell} if < {Monster_Count} on Hunting
Runner  = true                                                       --~ Do {Runner_Spell} on Leave Hunting
Speller = true                                                       --~ Do {Speller_Spell} if >= Monster Count
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
Haster_Spell  = "Utani Tempo Hur"                                    --~ Charge
Runner_Spell  = "Utani Tempo Hur"                                    --~ Charge
Speller_Spell = "Utito Tempo"                                        --~ Blood Rage
Speller_Spell_Time_Delay = 10000                                     --~ 10 Seconds {Speller_Spell_Time_Delay} to wait
-- - - - - - - - - -- ~--------------------: Spells' Manas :---------|-~__________________________________________________|
Haster_Mana  = 100                                                   --~ 100 Amount of {Haster_Mana} Needed to Cast
Runner_Mana  = 100                                                   --~ 100 Amount of {Runner_Mana} Needed to Cast
Speller_Mana = 290                                                   --~ Undefined Amount of {Speller_Mana} Needed to Cast
-- - - - - - - - - -- ~--------------------: Ambient :---------------|-~__________________________________________________|
Monster_Range = 7                                                    --~ Range of Targetable Monsters which are in Screen
Monster_Count = 1                                                    --~ Amount of Monsters which are Existed
-- - - - - - - - - -- ~--------------------: Cure :------------------|-~__________________________________________________|
Cure_In_PZ  = true                                                   --~ Cast Self.Cure Spells {If}     in PZ
Cure_Out_PZ = false                                                  --~ Cast Self.Cure Spells {If.Not} in PZ

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|        Escaping System        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Escaper = true                                                       --~ Automatic Performance {Escaping} System
Players_List = {"Magko Ek", "Enter"}                                 --~ Players Names List to Escape From, if in Screen


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| CH Stamina     |-----------------------|
    if Label == "CH Stamina"
        then
        print ("Checking your Stamina ..")
        wait (1500)

        if Self.Stamina() <= (Leave_Stamina)
            then
            print ("No more hunt, Due to your Low Stamina")
            wait (1500)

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
                            wait(1500)
                            
                            gotoLabel ("Depot")
                        end
--_______________________________________________________________________--
------------> F ~--------------| Checker_1      |-----------------------|
        elseif Label == "Checker_1"
            then
            print ("Checker_1\nOf all your modules, Please wait..")

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")

                Targeting.Stop()
                Looter.Stop()

                Module.Stop ('Haster')
                Module.Start ('Runner')
                Module.Stop ('Speller')

                gotoLabel ("Leaving_1")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")

                            Targeting.Stop()
                            Looter.Stop()

                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            Module.Stop ('Speller')

                            gotoLabel ("Leaving_1")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                
                                Targeting.Stop()
                                Looter.Stop()

                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                Module.Stop ('Speller')

                                gotoLabel ("Leaving_1")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Checker_2      |-----------------------|
        elseif Label == "Checker_2"
            then
            print ("Checker_2\nOf all your modules, Please wait..")

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")

                Targeting.Stop()
                Looter.Stop()

                Module.Stop ('Haster')
                Module.Start ('Runner')
                Module.Stop ('Speller')

                gotoLabel ("Leaving_2")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")

                            Targeting.Stop()
                            Looter.Stop()

                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            Module.Stop ('Speller')

                            gotoLabel ("Leaving_2")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                
                                Targeting.Stop()
                                Looter.Stop()

                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                Module.Stop ('Speller')

                                gotoLabel ("Leaving_2")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Checker_3      |-----------------------|
        elseif Label == "Checker_3"
            then
            print ("Checker_3\nOf all your modules, Please wait..")

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")

                Targeting.Stop()
                Looter.Stop()

                Module.Stop ('Haster')
                Module.Start ('Runner')
                Module.Stop ('Speller')

                gotoLabel ("Leaving_3")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")

                            Targeting.Stop()
                            Looter.Stop()

                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            Module.Stop ('Speller')

                            gotoLabel ("Leaving_3")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                
                                Targeting.Stop()
                                Looter.Stop()

                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                Module.Stop ('Speller')

                                gotoLabel ("Leaving_3")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Checker_4      |-----------------------|
        elseif Label == "Checker_4"
            then
            print ("Checker_4\nOf all your modules, Please wait..")

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")

                Targeting.Stop()
                Looter.Stop()

                Module.Stop ('Haster')
                Module.Start ('Runner')
                Module.Stop ('Speller')

                gotoLabel ("Leaving_4")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")

                            Targeting.Stop()
                            Looter.Stop()

                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            Module.Stop ('Speller')

                            gotoLabel ("Leaving_4")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                
                                Targeting.Stop()
                                Looter.Stop()

                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                Module.Stop ('Speller')

                                gotoLabel ("Leaving_4")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end

--_______________________________________________________________________--
------------~ P <--------------~ Leaving_X      |-----------------------|
        elseif Label == "Leaving_1"
            or Label == "Leaving_2"
            or Label == "Leaving_3"
            or Label == "Leaving_4"
            then
            print ("Leaving_(X) Drain, Redirect path ..")
------------> F ~--------------| Leaving_X_Func |-----------------------|
        elseif Label == "Leaving_1_Func"
            or Label == "Leaving_2_Func"
            or Label == "Leaving_3_Func"
            or Label == "Leaving_4_Func"
            then
            print ("Transfer to (Leave_Hunt) Label ..")

            gotoLabel ("Leave_Hunt")

--_______________________________________________________________________--
------------> F ~--------------| Start_Hunt     |-----------------------|
        elseif Label == "Start_Hunt"
            or Label == "Start_Reverse"
            then
            print ("Start Hunting  or  The Reverse ..")

            Targeting.Start()
            Walker.Start()
            Looter.Start()

            Module.Start ('Escaper')
            Module.Start ('Haster')
            Module.Stop  ('Runner')
            Module.Start ('Speller')
------------> F ~--------------| Leave_Hunt     |-----------------------|
        elseif Label == "Leave_Hunt"
            then
            print ("Stop Hunting, On way back to the City")

            Module.Stop  ('Escaper')
            Module.Stop  ('Haster')
            Module.Start ('Runner')
            Module.Stop  ('Speller')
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
                alert()
				os.exit()
			end
		end)
	end)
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
-----------------------------------------------| Speller     |------------------------------------------------------------|
Module.New ('Speller',        function(Module)
    if Speller
        and not Self.isInPz()
        and Self.CanCastSpell (Speller_Spell)
        and (#Self.GetTargets(Monster_Range) >= Monster_Count)
        then
        Self.Cast (Speller_Spell, Speller_Mana)

        wait (Speller_Spell_Time_Delay)
    end
end, false)
-----------------------------------------------| Escaper     |------------------------------------------------------------|
Module.New ('Escaper',        function(Module)
    local Player = Self.GetSpectators(false)

    for i =1, #Player
    do
        if table.contains(Players_List, Player[i]:Name())
            and Escaper
            then
                print ("Player Detected: Escaping now\nRunning walker for 1 minute ..")

                alert()

                Self.StopAttack()
                
                Targeting.Stop()
                Walker.Start()
                Looter.Stop()
                
                wait (2500)
                --sleep(math.random(2500,2500))

                Targeting.Start()
                Walker.Start()
                Looter.Start()
        end
    end
end, false)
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
