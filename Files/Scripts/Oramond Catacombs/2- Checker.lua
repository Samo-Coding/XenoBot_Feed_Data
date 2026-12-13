--[[

Supplies Index:
__________________]]
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Mana   = 50                                                    --~ Amount of Manas to Leave
Mana_ID      = 268                                                   --~ Mana Potion

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Health = 50                                                    --~ Amount of Healths to Leave
Health_ID    = 23375                                                 --~ Supreme Health Potion

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Rune (1)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Rune1  = 0                                                     --~ Amount of First Type of Runes to Leave
Rune1_ID     = 00000                                                 --~ Undefined {Rune1_ID}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Runt (2)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Rune2  = 0                                                     --~ Amount of Second Type of Runes to Leave
Rune2_ID     = 00000                                                 --~ Undefined {Rune2_ID}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (1)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Ammo1  = 0                                                     --~ Amount of First Type of Ammunition to Leave
Ammo1_ID     = 00000                                                 --~ Undefined {Ammo1_ID}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (2)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Leave_Ammo2  = 0                                                     --~ Amount of Second Type of Ammunition to Leave
Ammo2_ID     = 00000                                                 --~ Undefined {Ammo2_ID}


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
Total_Capacity   = 0000                                              --~ Nunmber of Supplies × Capacity Per.1x.Supply
Leave_Capacity   = 100                                               --~ Set it only if you are not using {CH Modules_2}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: You have to choose only one option from the above two inputs, Total_Capacity will be choosed for {CH Modules_2}.
--Total_Capacity =  {Nunmber.of.Supplies} × {Capacity Per.1x.Supply}, Set it only if you're going to use {CH Modules_2}.
--Leave_Capacity = Set it only if you aren't using {CH Modules_2}, Then set it as your wanted amount of capacity to leave.


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Offline Training        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Names_List ={
{Training_Axe   = '', '', '',},                                      --~ Chracters' Names of Offline Training { Axe   }
{Training_Sword = 'Samoxx', '', '',},                                --~ Chracters' Names of Offline Training { Sword }
{Training_Club  = 'Death EK', 'Death New', '',},                     --~ Chracters' Names of Offline Training { Club  }
{Training_Pally = '', '', '',},                                      --~ Chracters' Names of Offline Training { Pally }
{Training_Magic = '', '', '',}}                                      --~ Chracters' Names of Offline Training { Magic }

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Anti Red-Skull         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_Red_Skull = true                                                --~ Perform {Anti_Red_Skull} System
Frags_Checker  = "!Kills"                                            --~ Say This Spell to Check, How Many of Your Frags ?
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


--____________________________________________________________|___________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=| Anti-Lure System        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_Lure = true                                                    --~ Auto Play Alarm Sound
Hotkey_1   = 35                                                      --~ {END.Button} NO.35 {Registered.Hotkey}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Configuration      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Configuration = {
--____________________________________________________________|___________________________________________________________|
      Creatures_Count = 10,                                   --~ Number of monsters to play alarm and start anti-lure
--____________________________________________________________|___________________________________________________________|
      Radius_Range    = 9,                                    --~ Radius_Range distance to consider monsters
--____________________________________________________________|___________________________________________________________|
      Monsters_List = {"Juggernaut"}                          --~ Names of Monsters_List to play sound alarm
}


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
------------> F ~--------------| CH Modules     |-----------------------|
        elseif Label == "CH Modules"
            then
            print ("Checking_M\nOf all your modules, Please wait..")
            wait (1500)

            if Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                wait (1500)

                Targeting.Stop()
                wait (100)
                Looter.Stop()
                wait (100)

                Module.Stop ('Anti-Lure')
                wait (100)
                Module.Stop ('Haster')
                wait (100)
                Module.Start ('Runner')
                wait (100)
                Module.Stop ('Speller')
                wait (100)

                gotoLabel ("Leave_Hunt")

                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    or Self.ItemCount (Rune2_ID) < (Leave_Rune2)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    wait (1500)

                    Targeting.Stop()
                    wait (100)
                    Looter.Stop()
                    wait (100)

                    Module.Stop ('Anti-Lure')
                    wait (100)
                    Module.Stop ('Haster')
                    wait (100)
                    Module.Start ('Runner')
                    wait (100)
                    Module.Stop ('Speller')
                    wait (100)

                    gotoLabel ("Leave_Hunt")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then

                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        wait (1500)

                        Targeting.Stop()
                        wait (100)
                        Looter.Stop()
                        wait (100)
                        Module.Stop ('Haster')
                        wait (100)

                        Module.Stop ('Anti-Lure')
                        wait (100)
                        Module.Start ('Runner')
                        wait (100)
                        Module.Stop ('Speller')
                        wait (100)

                        gotoLabel ("Leave_Hunt")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            wait (1500)

                            Targeting.Stop()
                            wait (100)
                            Looter.Stop()
                            wait (100)

                            Module.Stop ('Anti-Lure')
                            wait (100)
                            Module.Stop ('Haster')
                            wait (100)
                            Module.Start ('Runner')
                            wait (100)
                            Module.Stop ('Speller')
                            wait (100)

                            gotoLabel ("Leave_Hunt")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                wait (1500)

                                Targeting.Stop()
                                wait (100)
                                Looter.Stop()
                                wait (100)

                                Module.Stop ('Anti-Lure')
                                wait (100)
                                Module.Stop ('Haster')
                                wait (100)
                                Module.Start ('Runner')
                                wait (100)

                                Module.Stop ('Speller')
                                wait (100)

                                gotoLabel ("Leave_Hunt")
                            else
                                print ("Sufficient Modules, Skipped Leaving")
                                wait (1500)

                                gotoLabel("Start_Hunt")
                            end
------------> F ~--------------| CH Modules_2   |-----------------------|
        elseif Label == "CH Modules_2"
            then
            print ("Checking_M2\nOf all your modules, Please wait..")
            wait (1500)

            Walker.Stop()

            if Self.Stamina() < (Leave_Stamina)
                then
                print ("Low Stamina, Going back to Log out")
                wait (1500)

                gotoLabel ("Way to City")

                print ("On way back to the City, Going ..")

                Walker.Start()

                elseif Self.Cap() < (Total_Capacity * 3/8)
                    then
                    print ("Low Capacity, Can't resupply again\nGoing back to Leave")
                    wait (1500)

                    gotoLabel ("Way to City")

                    print ("On way back to the City, Going ..")

                    Walker.Start()

                    elseif Self.ItemCount (Mana_ID)   < (Leave_Mana)
                        or Self.ItemCount (Health_ID) < (Leave_Health)
                        and Self.Cap() > (Total_Capacity * 3/4)
                        then
                        print ("Low Potions, Going back to buy Potions")
                        wait (1500)

                        gotoLabel ("Way to NPC_P_2")

                        print ("On way to the NPC Potions, Going ..")

                        Walker.Start()

                        elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                            or Self.ItemCount (Rune2_ID) < (Leave_Rune2)
                            and Self.Cap() > (Total_Capacity * 3/4)
                            then
                            print ("Low Runes, Going back to buy Runes")
                            wait (1500)

                            gotoLabel ("Way to NPC_R_2")

                            print ("On way to the NPC Runes, Going ..")

                            Walker.Start()

                            elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                                or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                                and Self.Cap() > (Total_Capacity * 3/4)
                                then
                                print ("Low Ammunition\nGoing back to buy Ammunition")
                                wait (1500)

                                gotoLabel ("Way to NPC_A_2")

                                print ("On way to the NPC Ammunition, Going ..")

                                Walker.Start()

                            else
                                print ("Sufficient Modules, Skipped Refiling or Leaving")
                                wait (1500)

                                gotoLabel("Way to Hunt_2")

                                print ("On way to Hunting now, Going ..")

                                Walker.Start()
                            end

--_______________________________________________________________________--
------------> F ~--------------| Checker_1      |-----------------------|
        elseif Label == "Checker_1"
            then
            print ("Checker_1\nOf all your modules, Please wait..")
            wait (1500)

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                wait (1000)

                Targeting.Stop()
                wait (100)
                Looter.Stop()
                wait (100)

                Module.Stop ('Anti-Lure')
                wait (100)
                Module.Stop ('Haster')
                wait (100)
                Module.Start ('Runner')
                wait (100)
                Module.Stop ('Speller')
                wait (100)

                gotoLabel ("Leaving_1")

                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    or Self.ItemCount (Rune2_ID) < (Leave_Rune2)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    wait (1000)

                    Targeting.Stop()
                    wait (100)
                    Looter.Stop()
                    wait (100)
                    
                    Module.Stop ('Anti-Lure')
                    wait (100)
                    Module.Stop ('Haster')
                    wait (100)
                    Module.Start ('Runner')
                    wait (100)
                    Module.Stop ('Speller')
                    wait (100)
                    
                    gotoLabel ("Leaving_1")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        wait (1000)

                        Targeting.Stop()
                        wait (100)
                        Looter.Stop()
                        wait (100)
                        
                        Module.Stop ('Anti-Lure')
                        wait (100)
                        Module.Stop ('Haster')
                        wait (100)
                        Module.Start ('Runner')
                        wait (100)
                        Module.Stop ('Speller')
                        wait (100)

                        gotoLabel ("Leaving_1")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            wait (1000)

                            Targeting.Stop()
                            wait (100)
                            Looter.Stop()
                            wait (100)

                            Module.Stop ('Anti-Lure')
                            wait (100)
                            Module.Stop ('Haster')
                            wait (100)
                            Module.Start ('Runner')
                            wait (100)
                            Module.Stop ('Speller')
                            wait (100)

                            gotoLabel ("Leaving_1")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                wait (1000)
                                
                                Targeting.Stop()
                                wait (100)
                                Looter.Stop()
                                wait (100)

                                Module.Stop ('Anti-Lure')
                                wait (100)
                                Module.Stop ('Haster')
                                wait (100)
                                Module.Start ('Runner')
                                wait (100)
                                Module.Stop ('Speller')
                                wait (100)

                                gotoLabel ("Leaving_1")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Checker_2      |-----------------------|
        elseif Label == "Checker_2"
            then
            print ("Checker_2\nOf all your modules, Please wait..")
            wait (1500)

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                wait (1000)

                Targeting.Stop()
                wait (100)
                Looter.Stop()
                wait (100)

                Module.Stop ('Anti-Lure')
                wait (100)
                Module.Stop ('Haster')
                wait (100)
                Module.Start ('Runner')
                wait (100)
                Module.Stop ('Speller')
                wait (100)

                gotoLabel ("Leaving_2")

                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    or Self.ItemCount (Rune2_ID) < (Leave_Rune2)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    wait (1000)

                    Targeting.Stop()
                    wait (100)
                    Looter.Stop()
                    wait (100)

                    Module.Stop ('Anti-Lure')
                    wait (100)
                    Module.Stop ('Haster')
                    wait (100)
                    Module.Start ('Runner')
                    wait (100)
                    Module.Stop ('Speller')
                    wait (100)
                    
                    gotoLabel ("Leaving_2")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        wait (1000)

                        Targeting.Stop()
                        wait (100)
                        Looter.Stop()
                        wait (100)
                        
                        Module.Stop ('Anti-Lure')
                        wait (100)
                        Module.Stop ('Haster')
                        wait (100)
                        Module.Start ('Runner')
                        wait (100)
                        Module.Stop ('Speller')
                        wait (100)

                        gotoLabel ("Leaving_2")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            wait (1000)

                            Targeting.Stop()
                            wait (100)
                            Looter.Stop()
                            wait (100)

                            Module.Stop ('Anti-Lure')
                            wait (100)
                            Module.Stop ('Haster')
                            wait (100)
                            Module.Start ('Runner')
                            wait (100)
                            Module.Stop ('Speller')
                            wait (100)

                            gotoLabel ("Leaving_2")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                wait (1000)
                                
                                Targeting.Stop()
                                wait (100)
                                Looter.Stop()
                                wait (100)

                                Module.Stop ('Anti-Lure')
                                wait (100)
                                Module.Stop ('Haster')
                                wait (100)
                                Module.Start ('Runner')
                                wait (100)
                                Module.Stop ('Speller')
                                wait (100)

                                gotoLabel ("Leaving_2")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Checker_3      |-----------------------|
        elseif Label == "Checker_3"
            then
            print ("Checker_3\nOf all your modules, Please wait..")
            wait (1500)

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                wait (1000)

                Targeting.Stop()
                wait (100)
                Looter.Stop()
                wait (100)

                Module.Stop ('Anti-Lure')
                wait (100)
                Module.Stop ('Haster')
                wait (100)
                Module.Start ('Runner')
                wait (100)
                Module.Stop ('Speller')
                wait (100)

                gotoLabel ("Leaving_3")

                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    or Self.ItemCount (Rune2_ID) < (Leave_Rune2)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    wait (1000)

                    Targeting.Stop()
                    wait (100)
                    Looter.Stop()
                    wait (100)

                    Module.Stop ('Anti-Lure')
                    wait (100)
                    Module.Stop ('Haster')
                    wait (100)
                    Module.Start ('Runner')
                    wait (100)
                    Module.Stop ('Speller')
                    wait (100)
                    
                    gotoLabel ("Leaving_3")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        wait (1000)

                        Targeting.Stop()
                        wait (100)
                        Looter.Stop()
                        wait (100)

                        Module.Stop ('Anti-Lure')
                        wait (100)
                        Module.Stop ('Haster')
                        wait (100)
                        Module.Start ('Runner')
                        wait (100)
                        Module.Stop ('Speller')
                        wait (100)

                        gotoLabel ("Leaving_3")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            wait (1000)

                            Targeting.Stop()
                            wait (100)
                            Looter.Stop()
                            wait (100)

                            Module.Stop ('Anti-Lure')
                            wait (100)
                            Module.Stop ('Haster')
                            wait (100)
                            Module.Start ('Runner')
                            wait (100)
                            Module.Stop ('Speller')
                            wait (100)

                            gotoLabel ("Leaving_3")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                wait (1000)
                                
                                Targeting.Stop()
                                wait (100)
                                Looter.Stop()
                                wait (100)

                                Module.Stop ('Anti-Lure')
                                wait (100)
                                Module.Stop ('Haster')
                                wait (100)
                                Module.Start ('Runner')
                                wait (100)
                                Module.Stop ('Speller')
                                wait (100)

                                gotoLabel ("Leaving_3")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Checker_4      |-----------------------|
        elseif Label == "Checker_4"
            then
            print ("Checker_4\nOf all your modules, Please wait..")
            wait (1500)

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                wait (1000)

                Targeting.Stop()
                wait (100)
                Looter.Stop()
                wait (100)

                Module.Stop ('Anti-Lure')
                wait (100)
                Module.Stop ('Haster')
                wait (100)
                Module.Start ('Runner')
                wait (100)
                Module.Stop ('Speller')
                wait (100)

                gotoLabel ("Leaving_4")

                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    or Self.ItemCount (Rune2_ID) < (Leave_Rune2)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    wait (1000)

                    Targeting.Stop()
                    wait (100)
                    Looter.Stop()
                    wait (100)
                    
                    Module.Stop ('Anti-Lure')
                    wait (100)
                    Module.Stop ('Haster')
                    wait (100)
                    Module.Start ('Runner')
                    wait (100)
                    Module.Stop ('Speller')
                    wait (100)
                    
                    gotoLabel ("Leaving_4")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        wait (1000)

                        Targeting.Stop()
                        wait (100)
                        Looter.Stop()
                        wait (100)
                        
                        Module.Stop ('Anti-Lure')
                        wait (100)
                        Module.Stop ('Haster')
                        wait (100)
                        Module.Start ('Runner')
                        wait (100)
                        Module.Stop ('Speller')
                        wait (100)

                        gotoLabel ("Leaving_4")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            wait (1000)

                            Targeting.Stop()
                            wait (100)
                            Looter.Stop()
                            wait (100)

                            Module.Stop ('Anti-Lure')
                            wait (100)
                            Module.Stop ('Haster')
                            wait (100)
                            Module.Start ('Runner')
                            wait (100)
                            Module.Stop ('Speller')
                            wait (100)

                            gotoLabel ("Leaving_4")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                wait (1000)
                                
                                Targeting.Stop()
                                wait (100)
                                Looter.Stop()
                                wait (100)

                                Module.Stop ('Anti-Lure')
                                wait (100)
                                Module.Stop ('Haster')
                                wait (100)
                                Module.Start ('Runner')
                                wait (100)
                                Module.Stop ('Speller')
                                wait (100)

                                gotoLabel ("Leaving_4")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end
------------> F ~--------------| Checker_5      |-----------------------|
        elseif Label == "Checker_5"
            then
            print ("Checker_5\nOf all your modules, Please wait..")
            wait (1500)

            if     Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then
                print ("Low Potions, Going back to buy Potions")
                wait (1000)

                Targeting.Stop()
                wait (100)
                Looter.Stop()
                wait (100)

                Module.Stop ('Anti-Lure')
                wait (100)
                Module.Stop ('Haster')
                wait (100)
                Module.Start ('Runner')
                wait (100)
                Module.Stop ('Speller')
                wait (100)

                gotoLabel ("Leaving_5")

                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    or Self.ItemCount (Rune2_ID) < (Leave_Rune2)
                    then
                    print ("Low Runes, Going back to buy Runes")
                    wait (1000)

                    Targeting.Stop()
                    wait (100)
                    Looter.Stop()
                    wait (100)
                    
                    Module.Stop ('Anti-Lure')
                    wait (100)
                    Module.Stop ('Haster')
                    wait (100)
                    Module.Start ('Runner')
                    wait (100)
                    Module.Stop ('Speller')
                    wait (100)
                    
                    gotoLabel ("Leaving_5")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        wait (1000)

                        Targeting.Stop()
                        wait (100)
                        Looter.Stop()
                        wait (100)
                        
                        Module.Stop ('Anti-Lure')
                        wait (100)
                        Module.Stop ('Haster')
                        wait (100)
                        Module.Start ('Runner')
                        wait (100)
                        Module.Stop ('Speller')
                        wait (100)

                        gotoLabel ("Leaving_5")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            wait (1000)

                            Targeting.Stop()
                            wait (100)
                            Looter.Stop()
                            wait (100)

                            Module.Stop ('Anti-Lure')
                            wait (100)
                            Module.Stop ('Haster')
                            wait (100)
                            Module.Start ('Runner')
                            wait (100)
                            Module.Stop ('Speller')
                            wait (100)

                            gotoLabel ("Leaving_5")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                wait (1000)
                                
                                Targeting.Stop()
                                wait (100)
                                Looter.Stop()
                                wait (100)

                                Module.Stop ('Anti-Lure')
                                wait (100)
                                Module.Stop ('Haster')
                                wait (100)
                                Module.Start ('Runner')
                                wait (100)
                                Module.Stop ('Speller')
                                wait (100)

                                gotoLabel ("Leaving_5")
                            else
                                print ("Sufficient Modules, Continue Hunting ..")
                            end

--_______________________________________________________________________--
------------~ P <--------------~ Leaving_X      |-----------------------|
        elseif Label == "Leaving_1"
            or Label == "Leaving_2"
            or Label == "Leaving_3"
            or Label == "Leaving_4"
            or Label == "Leaving_5"
            then
            print ("Leaving_(X) Drain, Redirect path ..")
------------> F ~--------------| Leaving_X_Func |-----------------------|
        elseif Label == "Leaving_1_Func"
            or Label == "Leaving_2_Func"
            or Label == "Leaving_3_Func"
            or Label == "Leaving_4_Func"
            or Label == "Leaving_5_Func"
            then
            print ("Transfer to (Leave_Hunt) Label ..")
            wait (1500)

            gotoLabel ("Leave_Hunt")

--_______________________________________________________________________--
------------> F ~--------------| Start_Hunt     |-----------------------|
        elseif Label == "Start_Hunt"
            or Label == "Reverse_Hunt"
            then
            print ("Start Hunting  or  The Reverse ..")

            Targeting.Start()
            wait (100)
            Walker.Start()
            wait (100)
            Looter.Start()

            Module.Start ('Anti-Lure')
            wait (100)
            Module.Start ('Haster')
            wait (100)
            Module.Stop  ('Runner')
            wait (100)
            Module.Start ('Speller')
------------> F ~--------------| Leave_Hunt     |-----------------------|
        elseif Label == "Leave_Hunt"
            then
            print ("Stop Hunting, On way back to the City")

            Module.Stop ('Anti-Lure')
            wait (100)
            Module.Stop ('Haster')
            wait (100)
            Module.Start ('Runner')
            wait (100)
            Module.Stop ('Speller')
        end
    end


--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|


-----------------------------------------------------| Hotkeys Register     |---------------------------------------------|
if not Hotkeys.Register(Hotkey_1)
    then
    print ("XenoBot couldn't enable hotkey\nPlease make sure that\n[ (".. Hotkey_1 ..") ] is valid hotkey")
end
-----------------------------------------------------| Press Handler        |---------------------------------------------|
function pressHandler(key, control, shift)
    if Anti_Lure
        then
        print ("OFF ..  Auto Alarm & Escaper\nAnti Lure System")

        Anti_Lure = false

    else
        print ("ON ..  Auto Alarm & Escaper\nAnti Lure System")

        Anti_Lure = true
    end
end
Hotkeys.AddPressHandler(pressHandler)
-----------------------------------------------| A.Red-Skull |------------------------------------------------------------|
Module.New ('Anti Red-Skull', function(Module)
    GenericTextMessageProxy.OnReceive("", function(proxy, message)

        if Anti_Red_Skull
            and (string.find(string.lower(message), "not justified"))
            then

            if EXIT_Directly
                then
                Self.Say ("Anti { Red-Skull } System Enabled\nExiting Tibia ..")
                
                os.exit()

            else
                Self.Say (Frags_Checker)
            end
        end

        if Anti_Red_Skull
            and (string.find(string.lower(message), "have "..Running_Away_Frags.." unjustified"))
            then
            Self.Say ("lol, Running Away ..")  
            
            wait (2000)
            
            Self.Say ("Fucking noobs, Filho Da Puta")
            
            wait (100)

            Looter.Stop()
            wait (100)
            Targeting.Stop()
            wait (100)

            Module.Stop  ('Haster')
            wait (100)
            Module.Start ('Runner')
            wait (100)
            Module.Stop  ('Speller')
            
            wait (60000)

            Looter.Start()
            wait (100)
            Targeting.Start()
            wait (100)

            Module.Start ('Haster')
            wait (100)
            Module.Stop  ('Runner')
            wait (100)
            Module.Start ('Speller')
        end

        if Anti_Red_Skull
            and (string.find(string.lower(message), "have "..Leave_Hunt_Frags.." unjustified"))
            then
            Self.Say ("Really ?, Aha oki I am Leaving Hunt")
            
            wait (2000)

            Self.Say ("Fucking noobs, Filho Da Puta")
            
            wait (100)

            Looter.Stop()
            wait (100)
            Targeting.Stop()
            wait (100)

            gotoLabel ("Leave_Hunt")
        end

        if Anti_Red_Skull
            and (string.find(string.lower(message), "have "..EXIT_Tibia_Frags.." unjustified"))
            then
            Self.Say ("Anti { Red-Skull } System Enabled\nExiting Tibia ..")
            
            wait (2000)

            Self.Say ("Bye.., Son of Bitch, Kurwa Skurwysyn , Filho Da Puta")

            os.exit()
        end
    end)
    Module:Delay (1000)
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
-----------------------------------------------| Anti Lure  |-------------------------------------------------------------|
Module.New ('Anti-Lure',      function(Module)
    local Count = 0

    for _, c in Creature.iMonsters(Configuration.Radius_Range)
    do
        if c:isAlive()
        and c:isOnScreen()
        then
            Count = Count +1
        end
    end

    for name, creature in Creature.iMonsters()
    do
        if table.contains(Configuration.Monsters_List, name)
        then

            if  Anti_Lure
            and creature:isValid()
            and creature:isAlive()
            and Count >= Configuration.Creatures_Count
            then
            print ("Anti Lure ( WARNING! ) Death Alert\nRunning Away for 10 Seconds ..")

            alert()

            Module.Start ("Runner")
            Targeting.Stop()
            Walker.Start()
            Looter.Stop()

            wait(10000)  --~ Waiting for 10 Seconds

            Module.Stop ("Runner")
            Targeting.Start()
            Walker.Start()
            Looter.Start()
            end
        end
    end
end)


--[[
--________________________________________________________________________________________________________________________|

_--------------------------------------------------| Index Labels list |--------------------------------------------------|
__________________________________________________________________________________________________________________________|

Here is a list with available Labels that can be used in this LUA. :
___________________________________________________________________|



___________________
CH Stamina
-------------------
Depot          <--- (Internal)
-------------------
CH Modules
CH Modules_2


___________________
Checker_1
Checker_2
Checker_3
Checker_4
Checker_5
-- - - - - - - - --
Leaving_1
Leaving_2
Leaving_3
Leaving_4
Leaving_5
-- - - - - - - - --
Leaving_1_Func
Leaving_2_Func
Leaving_3_Func
Leaving_4_Func
Leaving_5_Func


___________________
Start_Hunt
Reverse_Hunt
-- - - - - - - - --
Leave_Hunt

___________________
Way to City    <--- (Internal)
Way to Hunt    <--- (Internal)
Way to Hunt_2  <--- (Internal)
___________________
Way to NPC_P_2 <--- (Internal)
Way to NPC_R_2 <--- (Internal)
Way to NPC_A_2 <--- (Internal)

___________________
Training Axe   <--- (Internal)
Training Sword <--- (Internal)
Training Club  <--- (Internal)
Training Pally <--- (Internal)
Training Magic <--- (Internal)


______________________________________________________________|
Modification Date :
__________________|

XenoBot DataBase Scripting..

Editied on:
-----------
Thursday, January 2, 2020 10:40 AM

Version_Code: 8.2 Parallel_ADVANCED Modulation.


______________________________________________________________|
Personal Contacts :
__________________|

Facebook : /Hassan.El3tar
Twitter  : /Hassan_El3tar
Instagram: /Hassan.El3tar
Google+  : +HassanEl3tar
Linkedin : /in/HassanEl3tar

WhatsApp : +2001092072254

Yahoo    : Hassan.El3tar@yahoo.com
Gmail    : Hassan.Al3tar@Gmail.com
OutLook  : Hassan.El3tar@OutLook.com


__________________________________________________________________________________________________________________________|
Created.By :  Samoxx
_____________________:\>

© 2016-2018 Hassan El3tar (Samoxx), ALL RIGHTS RESERVED,
            FOR PERSONAL USE ONLY, NO OTHER PERMISSIONS GRANTED.

--]]
