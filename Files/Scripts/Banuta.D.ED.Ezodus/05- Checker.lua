--[[

Supplies Index:
__________________]]
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Mana   = 20                                                    --~ Amount of Manas to Leave
Mana_ID      = 23373                                                 --~ Ultimate Mana Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Rune (1)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Rune1  = 50                                                    --~ Amount of First Type of Runes to Leave
Rune1_ID     = 3155                                                  --~ Sudden Death Rune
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
Leave_Capacity   =  10                                               --~ Set it only if you are not using {CH Modules_2}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: You have to choose only one option from the above two inputs, Total_Capacity will be choosed for {CH Modules_2}.
--Total_Capacity =  {Nunmber.of.Supplies} × {Capacity Per.1x.Supply}, Set it only if you're going to use {CH Modules_2}.
--Leave_Capacity = Set it only if you aren't using {CH Modules_2}, Then set it as your wanted amount of capacity to leave.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Offline Training        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Names_List ={
{Training_Axe   = '', '', '',},                                      --~ Chracters' Names of Offline Training { Axe   }
{Training_Sword = '', '', '',},                                      --~ Chracters' Names of Offline Training { Sword }
{Training_Club  = '', '', '',},                                      --~ Chracters' Names of Offline Training { Club  }
{Training_Pally = '', '', '',},                                      --~ Chracters' Names of Offline Training { Pally }
{Training_Magic = 'Samoxx Ed', '', '',}}                             --~ Chracters' Names of Offline Training { Magic }

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Anti Red-Skull         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_Red_Skull = true                                                --~ Perform {Anti_Red_Skull} System
Frags_Checker  = "!frags"                                            --~ Say This Spell to Check, How Many of Your Frags ?
-- - - - - - - - - -- ~--------------------: Procedure :-------------|-~__________________________________________________|
Running_Away_Frags = 0                                               --~ Stop Hunting and Run Away, for 1 Minute
Leave_Hunt_Frags   = 0                                               --~ Stop Hunting and Goto Label {Leave_Hunt}
EXIT_Tibia_Frags   = 0                                               --~ Exit Tibia Game if you Reached this NO. of Frags
EXIT_Directly      = true                                            --~ Exit Game Once you Have Got a Frag, {Recommended}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Every function process will be executed when its number of frags exist, else set it to ZERO.
--NOTE: MAKE SURE THAT {YOUR NUMBER OF FRAGS} lower than THOSE ABOVE SETTINGS FRAGS, ELSE THE SCRIPT WON'T BE PERFORMED.
--NOTE: You can also apply the {EXIT_Directly} option, Which will exit the game directly once you have got any frag.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Haster, Runner & Speller    |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Haster  = true                                                       --~ Do {Haster_Spell} if < {Monster_Count} on Hunting
Runner  = true                                                       --~ Do {Runner_Spell} on Leave Hunting
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
Haster_Spell  = "Utani Gran Hur"                                     --~ Undefined {Haster_Spell} to Cast
Runner_Spell  = "Utani Gran Hur"                                     --~ Undefined {Runner_Spell} to Cast
-- - - - - - - - - -- ~--------------------: Spells' Manas :---------|-~__________________________________________________|
Haster_Mana  = 100                                                   --~ Undefined Amount of {Haster_Mana} Needed to Cast
Runner_Mana  = 100                                                   --~ Undefined Amount of {Runner_Mana} Needed to Cast
-- - - - - - - - - -- ~--------------------: Ambient :---------------|-~__________________________________________________|
Monster_Range = 7                                                    --~ Range of Targetable Monsters which are in Screen
Monster_Count = 1                                                    --~ Amount of Monsters which are Existed
-- - - - - - - - - -- ~--------------------: Cure :------------------|-~__________________________________________________|
Cure_In_PZ  = false                                                  --~ Cast Self.Cure Spells {If}     in PZ
Cure_Out_PZ = false                                                  --~ Cast Self.Cure Spells {If.Not} in PZ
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
            print ("Checker_1\nOf all your modules, Please wait..")
            wait (500)

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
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
                                wait (1000)
                                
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
            print ("Checker_2\nOf all your modules, Please wait..")
            wait (500)

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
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
            print ("Checker_3\nOf all your modules, Please wait..")
            wait (500)

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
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
--_______________________________________________________________________--
------------~ P <--------------~ Leaving_X      |-----------------------|
        elseif Label == "Leaving_1"
            or Label == "Leaving_2"
            or Label == "Leaving_3"
            then
            print ("Leaving_(X) Drain, Redirect path ..")
------------> F ~--------------| Leaving_X_Func |-----------------------|
        elseif Label == "Leaving_1_Func"
            or Label == "Leaving_2_Func"
            or Label == "Leaving_3_Func"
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

            Module.Start ('Haster')
            Module.Stop  ('Runner')
------------> F ~--------------| Leave_Hunt     |-----------------------|
        elseif Label == "Leave_Hunt"
            then
            print ("Stop Hunting, On way back to the City")

            Module.Stop  ('Haster')
            Module.Start ('Runner')

        end
    end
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