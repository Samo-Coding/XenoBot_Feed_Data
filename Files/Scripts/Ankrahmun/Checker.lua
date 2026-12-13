--[[

Supplies Index:
__________________]]
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Mana Potions ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Leave_Mana   = 20                                              --~ Amount of Manas to Leave
local Mana_ID      = 237                                             --~ Strong Mana Potion

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Health Potions ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Leave_Health = 20                                              --~ Amount of Healths to Leave
local Health_ID    = 23374                                           --~ Ultimate Spirit Potion

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Rune.1 ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Leave_Rune1  = 0                                               --~ Amount of First Type of Runes to Leave
local Rune1_ID     = 00000                                           --~ Undefined Rune1_ID

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Rune.2 ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Leave_Rune2  = 0                                               --~ Amount of Second Type of Runes to Leave
local Rune2_ID     = 00000                                           --~ Undefined Rune2_ID

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Ammunition.1 ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Leave_Ammo1  = 0                                               --~ Amount of First Type of Ammunitions to Leave
local Ammo1_ID     = 7368                                            --~ Assassin Star

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Ammunition.2 ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Leave_Ammo2  = 50                                              --~ Amount of Second Type of Ammunitions to Leave
local Ammo2_ID     = 16141                                           --~ Prismatic Bolt

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~===~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~~ Fixed Inputs ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Creature = Creature.GetByID(Self.ID())                         --~ Fixed Local Input, Not to Edit or Change
-- - - - - - - - - -- ~--------------------~ Registration ~----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Offline Training ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Name_J, Name_K, Name_L = "Verketta", "", ""                    --~ Chracters' Names of Offline Training [ Pally ]


--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Anti Red-Skull ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Anti_Red_Skull = true                                          --~ Perform Anti Red-Skull System
local Frags_Checker  = "!frags"                                      --~ Say This Spell to Check, How Many of Your Frags ?
-- - - - - - - - - -- ~--------------------~ Procedure ~-------------|-~__________________________________________________|
local Running_Away_Frags = 1                                         --~ Stop Hunting and Run Away, for 30 Seconds
local Leave_Hunt_Frags   = 2                                         --~ Stop Hunting and Goto Label Leave_Hunt
local EXIT_Tibia_Frags   = 3                                         --~ Exit Tibia Game
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--Note: Every function process will be executed when its number of frags exist, else set it to ZERO.


--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Runner & Speller ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Haster = true                                                  --~ Perform Haster_Spell if < Monster_Count on Start_Hunt
local Runner = true                                                  --~ Perform Runner_Spell on Leave_Hunt Label
-- - - - - - - - - -- ~--------------------~ Spells ~----------------|-~__________________________________________________|
local Haster_Spell = "Utani Hur"                                     --~ Haste
local Runner_Spell = "Utamo Tempo San"                               --~ Swift Foot
-- - - - - - - - - -- ~--------------------~ Power ~-----------------|-~__________________________________________________|
local Utito_Tempo = false                                            --~ Perform Utito_Tempo Spell if = Monster Count
-- - - - - - - - - -- ~--------------------~ Ambient ~---------------|-~__________________________________________________|
local Monster_Range = 7                                              --~ Range of Targetable Monsters which are in Screen
local Monster_Count = 1                                              --~ Amount of Monsters which are Existed


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Stamina ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Leave_Stamina = 15 * 60                                        --~ Amount of Stamina to Leave Hunting (<= 15 Hours)


--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Capacity ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Average_Capacity = 0000                                        --~ Total × 1/2
local Refill_Capacity  = 0000                                        --~ Total × 3/4
local Leave_Capacity   = 100                                         --~ (Total x Average) ÷ Refill ÷ 10
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--[[ Mathematical Equations and Capacity Calculation:
____________________________________________________|

Total   = N × Cap.Per.Supply
Average = Total × 1/2
Refill  = Total × 3/4

Leave   = (Total x Average) ÷ Refill ÷ 10  ]]


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)

--_______________________________________________________________________--
------------> F ~--------------~ CH Stamina ~----------------------------
    if Label == "CH Stamina" then
        print ("Checking your Stamina ..")
        wait (1500)

        if Self.Stamina() <= (Leave_Stamina)
            then

            print ("No more hunt, Due to your Low Stamina")
            wait (1500)


            if Self.Name() == Name_A or Self.Name() == Name_B or Self.Name() == Name_C
                then
                print ("On way to Axe offline Training and Exit")
                gotoLabel("Training Axe")


            elseif Self.Name() == Name_D or Self.Name() == Name_E or Self.Name() == Name_F
                then
                print ("On way to Sword offline Training and Exit")
                gotoLabel("Training Sword")


            elseif Self.Name() == Name_G or Self.Name() == Name_H or Self.Name() == Name_I
                then
                print ("On way to Club offline Training and Exit")
                gotoLabel("Training Club")


            elseif Self.Name() == Name_J or Self.Name() == Name_K or Self.Name() == Name_L
                then
                print ("On way to Pally offline Training and Exit")
                gotoLabel("Training Pally")


            elseif Self.Name() == Name_M or Self.Name() == Name_N or Self.Name() == Name_O
                then
                print ("On way to Magic offline Training and Exit")
                gotoLabel("Training Magic")
            end


        else

            print ("Good Stamina, Restart a New Hunting Round")
            wait(1500)

            gotoLabel ("Depot")
        end
------------> F ~--------------~ CH Modules ~----------------------------
        elseif Label == "CH Modules" then
            print ("Checking_M of your Modules, Please wait..")
            wait (1500)

            if Self.ItemCount (Mana_ID)   < (Leave_Mana)
                or Self.ItemCount (Health_ID) < (Leave_Health)
                then

                    print ("Low Potions, Going Back to Buy Potions")
                    wait (1500)

                    Targeting.Stop()
                    Looter.Stop()
                    wait (200)
                    Module.Stop  ('Speller')
                    wait (200)
                    Module.Start ('Runner')
                    wait (200)
                    gotoLabel ("Leave_Hunt")


                elseif Self.ItemCount (Rune1_ID) < (Leave_Rune1)
                    or Self.ItemCount (Rune2_ID) < (Leave_Rune2)
                    then

                    print ("Low Runes, Going Back to Buy Runes")
                    wait (1500)

                    Targeting.Stop()
                    Looter.Stop()
                    wait (200)
                    Module.Stop  ('Speller')
                    wait (200)
                    Module.Start ('Runner')
                    wait (200)
                    gotoLabel ("Leave_Hunt")


                elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                    or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                    then

                    print ("Low Ammunition, Going Back to Buy Ammunition")
                    wait (1500)

                    Targeting.Stop()
                    Looter.Stop()
                    wait (200)
                    Module.Stop  ('Speller')
                    wait (200)
                    Module.Start ('Runner')
                    wait (200)
                    gotoLabel ("Leave_Hunt")


                elseif Self.Stamina() < (Leave_Stamina)
                    then

                    print ("Low Stamina, Going Back to Log out")
                    wait (1500)

                    Targeting.Stop()
                    Looter.Stop()
                    wait (200)
                    Module.Stop  ('Speller')
                    wait (200)
                    Module.Start ('Runner')
                    wait (200)
                    gotoLabel ("Leave_Hunt")


                elseif Self.Cap() < (Leave_Capacity)
                    then

                    print ("Low Capacity, Going Back to Leave")
                    wait (1500)

                    Targeting.Stop()
                    Looter.Stop()
                    wait (200)
                    Module.Stop  ('Speller')
                    wait (200)
                    Module.Start ('Runner')
                    wait (200)
                    gotoLabel ("Leave_Hunt")


                else
                    print ("Sufficient Modules, Skipped Leaving")
                    wait (1500)

                    gotoLabel("Start_Hunt")

                end

--_______________________________________________________________________--
------------> F ~--------------~ Start_Hunt ~----------------------------
        elseif Label == "Start_Hunt" then
            print ("Start Hunting ..")

            Module.Stop  ('Runner')
            wait (200)
            Module.Start ('Speller')
------------> F ~--------------~ Leave_Hunt ~----------------------------
        elseif Label == "Leave_Hunt" then
            print ("Stop Hunting, On way Back to the City ..")

            Module.Stop  ('Speller')
            wait (10)
            Module.Start ('Runner')
        end
    end



--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|


---------------------------------------------------~ Runner ~-------------------------------------------------------------|
Module.New ('Runner', function(Module)
    if not Self.isInPz() and not Self.isHasted() 
        then
        Self.Cast (Runner_Spell)
    end
end)
---------------------------------------------------~ Speller ~------------------------------------------------------------|
Module.New ('Speller', function(Module)
    if not Self.isInPz() and Utito_Tempo and (#Self.GetTargets(Monster_Range) >= Monster_Count)
        then
        Self.Cast ("Utito Tempo")
        wait (10000)
    end

    if not Self.isInPz() and not Self.isHasted() and Haster and (#Self.GetTargets(Monster_Range) < Monster_Count)
        then
        Self.Cast (Haster_Spell)
        wait (4900)
    end
end, false)
---------------------------------------------------~ Anti Red-Skull ~-----------------------------------------------------|
Module.New ('Anti Red-Skull', function(Module)
    GenericTextMessageProxy.OnReceive("", function(proxy, message)


        if Anti_Red_Skull and (string.find(string.lower(message), "not justified"))
            then

            Self.Say (Frags_Checker)
            wait (500)
        end


        if Anti_Red_Skull and (string.find(string.lower(message), "have "..Running_Away_Frags.." unjustified"))
            then

            Self.Say ("lol, Running Away ..")
            wait (2000)
            Self.Say ("Fucking noobs, Filho Da Puta")
            wait (200)

            Looter.Stop()
            wait (10)
            Targeting.Stop()
            wait (10)
            Module.Stop  ('Speller')
            wait (10)
            Module.Start ('Runner')

            wait (30000)

            Looter.Start()
            wait (10)
            Targeting.Start()
            wait (10)
            Module.Stop  ('Runner')
            wait (200)
            Module.Start ('Speller')

        end


        if Anti_Red_Skull and (string.find(string.lower(message), "have "..Leave_Hunt_Frags.." unjustified"))
            then

            Self.Say ("Really ?, I am Leaving Hunt")
            wait (2000)
            Self.Say ("Fucking noobs, Filho Da Puta")
            wait (200)

            Looter.Stop()
            wait (10)
            Targeting.Stop()
            wait (10)
            gotoLabel ("Leave_Hunt")
            wait (10)
            Walker.Start()

        end


        if Anti_Red_Skull and (string.find(string.lower(message), "have "..EXIT_Tibia_Frags.." unjustified"))
            then

            Self.Say ("Anti Red-Skull System Enabled, Exiting Tibia")
            wait (2000)
            Self.Say ("Bye.., Son of Bitch, Kurwa Skurwysyn , Filho Da Puta")
            wait (200)

            os.exit()

        end
    end)
end)


--[[
--________________________________________________________________________________________________________________________|

_--------------------------------------------------~ Index Labels list ~--------------------------------------------------|
__________________________________________________________________________________________________________________________|

Here is a list with all available Labels that can be used:
_________________________________________________________|



___________________
CH Stamina
-------------------
Depot          <--- (Internal)
-------------------
CH Supplies    <--- (Internal)
-------------------
CH Modules
CH Modules_2
CH Modules_3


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
Continue_Hunt  <--- (Internal)

___________________
Way to City    <--- (Internal)
Way to Hunt    <--- (Internal)


___________________
Training Axe   <--- (Internal)
Training Sword <--- (Internal)
Training Club  <--- (Internal)
Training Pally <--- (Internal)
Training Magic <--- (Internal)


__________________________________________________________________________________________________________________________|
Created.By :  Samoxx
____________________|


--]]


