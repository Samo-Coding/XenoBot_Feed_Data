--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Mana   = 400                                                     --~ Amount of Manas to Buy
Mana_ID    = 237                                                     --~ Strong Mana Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Health = 700                                                     --~ Amount of Healths to Buy
Health_ID  = 23375                                                   --~ Supreme Health Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature = Creature.GetByID(Self.ID())                         --~ Fixed Local Input, Not to Edit or Change
local Main_BP  = Container.GetFirst()                                --~ Fixed Local Input, Not to Edit or Change
local Soft_Boots_ID = Item.GetID(Soft_Boots)                         --~ Fixed Local Input, Not to Edit or Change
Self.HealthPercent = function()                                      --~ Fixed Local Input, Not to Edit or Change
return math.abs(Self.Health()/(Self.MaxHealth()*0.01)) end           --~ Fixed Local Input, Not to Edit or Change
-- - - - - - - - - -- ~--------------------: Intro.Settings :--------|-~__________________________________________________|
Targeting.Start()                                                    --~ Set {Targeting} Option Enabled, else set to .Stop
Walker.Stop()                                                        --~ Set {Walker}    Option Enabled, else set to .Stop
Looter.Start()                                                       --~ Set {Looter}    Option Enabled, else set to .Stop
-- - - - - - - - - -- ~--------------------: Registration :----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Various Inputs         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Frags Speller :---------|-~__________________________________________________|
Frags_Checker   = "!kills"                                           --~ Say This Spell to Check, How Many of Your Frags ?
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Spots & Directions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Temple.Spot :-----------|-~__________________________________________________|
Temple_X_Axis = 33213                                                --~ {X-Point} of the Temple Teleport Position Spot
Temple_Y_Axis = 32454                                                --~ {Y-Point} of the Temple Teleport Position Spot
Temple_Z_Axis = 1                                                    --~ {Z-Point} of the Temple Teleport Position Spot
-- - - - - - - - - -- ~--------------------: Temple.Direction :------|-~__________________________________________________|
Temple_Step_Direction  = "NORTH"                                     --~ Self.Step Direction {NORTH, SOUTH, EAST, WEST}
-- - - - - - - - - -- ~--------------------: Lose PZ :---------------|-~__________________________________________________|
Lose_PZ_Turn_Direction = "SOUTH"                                     --~ Self.Turn Direction {NORTH, SOUTH, EAST, WEST}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Auto Blesser          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Self_Blessing = true                                                 --~ Do {Self_Blesser_Spell} Every {Blesser_Time_Delay}
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Self_Blesser_Spell = "!bless"                                        --~ Perform Blessing by Casting This Spell
Blesser_Time_Delay = 60000                                           --~ Every 1 Minute
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|              Rings             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Equip_Ring  = true                                                   --~ Equip Rings ?
Normal_R_ID = 25698                                                  --~ Butterfly Ring
-- - - - - - - - - -- ~--------------------: Name.List :-------------|-~__________________________________________________|
Names_List ={                                                        --~ Chracters' Names List
{Ring_1_List = 'Samoxx'}}                                            --~ Chracters' Names of {Ring_1_Equiper}
-- - - - - - - - - -- ~--------------------: Rings'.IDs :------------|-~__________________________________________________|
Ring_1_ID = 3091                                                     --~ Sword Ring
-- - - - - - - - - -- ~--------------------: Special.Rings :---------|-~__________________________________________________|
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Imbued Items & Equipments   |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Show_Equipments   = false                                            --~ Always Show Inventory Staff Equipments
Hide_Equipments   = false                                            --~ Always Hide Inventory Staff Equipments
Imbued_Equipments = true                                             --~ Equip    if {In.Fight} |OR| {Not-in.PZ}
--                                                                   --> Unequip if {In.PZ}    |OR| {Not-In.Fight}
-- - - - - - - - - -- ~--------------------: Presets.Setup :---------|-~__________________________________________________|
Preset_1 = true                                                      --~ Execute Preset (1) Items Equipments
Preset_2 = false                                                     --~ Execute Preset (2) Items Equipments
Preset_3 = false                                                     --~ Execute Preset (3) Items Equipments
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Weapon_ID_1 = 27651                                                  --~ Gnome Sword
Shield_ID_1 = 28722                                                  --~ Falcon Escutcheon
Armor_ID_1  = 28719                                                  --~ Falcon Armor
Helmet_ID_1 = 28715                                                  --~ Falcon Coif
-- - - - - - - - - -- ~--------------------: Preset.(2) :------------|-~__________________________________________________|
Weapon_ID_2 = 99999                                                  --~ Undefined {Weapon_ID_2}
Shield_ID_2 = 99999                                                  --~ Undefined {Shield_ID_2}
Armor_ID_2  = 99999                                                  --~ Undefined {Armor_ID_2}
Helmet_ID_2 = 99999                                                  --~ Undefined {Helmet_ID_2}
-- - - - - - - - - -- ~--------------------: Preset.(3) :------------|-~__________________________________________________|
Weapon_ID_3 = 99999                                                  --~ Undefined {Weapon_ID_3}
Shield_ID_3 = 99999                                                  --~ Undefined {Shield_ID_3}
Armor_ID_3  = 99999                                                  --~ Undefined {Armor_ID_3}
Helmet_ID_3 = 99999                                                  --~ Undefined {Helmet_ID_3}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Amulets & Necklaces      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Normal_A_ID   = 31631                                                --~ The Cobra Amulet
-- - - - - - - - - -- ~--------------------: Stone.Skin.Amulet :-----|-~__________________________________________________|
Auto_SSA = true                                                      --~ Equip SSA if HP% <= {Equiper_SSA_HP}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
Equiper_SSA_HP  = 50                                                 --~ HP% Percent to Equip {SSA} {Stone Skin Amulet}
Dequiper_SSA_HP = 70                                                 --~ HP% Percent to Equip {Normal_A_ID}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Gold Changer          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Gold_Changer  = true                                                 --~ Perform Auto Gold Changer, Enabled By Default
Gold_Coins_ID = { [3031] = true, [3035] = true }                     --~ Is Set as Gold & Platinum Coins to Change
-- - - - - - - - - - - - - |                                         --~--------------------------------------------------|
Hotkey_1 = 45                                                        --~ {Insert.Button} NO.45 {Registered.Hotkey} Enabled
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Utura Gran           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Utura_Gran = true                                                    --~ Auto Casting {Intense Recovery} Spell
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Rashid Checker        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Sample_Item_ID_1  = 3019                                             --~ Demonbone Amulet
Sample_Item_ID_2  = 7452                                             --~ Spiked Squelcher
Sample_Item_ID_3  = 3360                                             --~ Golden Armor
Sample_Item_ID_4  = 3342                                             --~ War Axe
Sample_Item_ID_5  = 3414                                             --~ Mastermind Shield
Sample_Item_ID_6  = 3340                                             --~ Heavy Mace
Sample_Item_ID_7  = 22726                                            --~ Rift Shield
Sample_Item_ID_8  = 3366                                             --~ Magic Plate Armor
Sample_Item_ID_9  = 818                                              --~ Magma Boots
Sample_Item_ID_10 = 22867                                            --~ Rift Crossbow
Sample_Item_ID_11 = 22727                                            --~ Rift Lance
Sample_Item_ID_12 = 821                                              --~ Magma Legs
Sample_Item_ID_13 = 22866                                            --~ Rift Bow
Sample_Item_ID_14 = 5741                                             --~ Skull Helmet
Sample_Item_ID_15 = 818                                              --~ Magma Boots
Sample_Item_ID_16 = 7418                                             --~ Nightmare Blade
Sample_Item_ID_17 = 3554                                             --~ Steel Boots
Sample_Item_ID_18 = 7414                                             --~ Abyss Hammer
Sample_Item_ID_19 = 3420                                             --~ Demon Shield
Sample_Item_ID_20 = 7388                                             --~ Vile Axe
Sample_Item_ID_21 = 3364                                             --~ Golden Legs
Sample_Item_ID_22 = 3055                                             --~ Platinum Amulet
Sample_Item_ID_23 = 7382                                             --~ Demonrage Sword
Sample_Item_ID_24 = 6553                                             --~ Ruthless Axe
Sample_Item_ID_25 = 827                                              --~ Magma Monocle
Sample_Item_ID_26 = 7426                                             --~ Amber Staff
Sample_Item_ID_27 = 826                                              --~ Magma Coat
Sample_Item_ID_28 = 6299                                             --~ Death Ring
Sample_Item_ID_29 = 7404                                             --~ Assassin Dagger
Sample_Item_ID_30 = 8061                                             --~ Skullcracker Armor
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Stamina Refiller      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Stamina_Refiller = true                                              --~ Enable or Disable Function Execution.
Stamina_Refil_ID = 20138                                             --~ The Stamina Refil Item ID to be used.
Current_Stamina  = 14.01 * 60                                        --~ Amount of Stamina to use Stamina_Refil_ID Item.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Backpack of Holding"                                      --~ A1_:  Main
A2_BP   = "Expedition Backpack"                                      --~ A2_:  Loot
A3_BP   = "Camouflage Backpack"                                      --~ A3_:  Stack
A4_BP   = "Dragon Backpack"                                          --~ A4_:  Various
A5_BP   = "Orange Backpack"                                          --~ A5_:  Rings
A6_BP   = "Pirate Backpack"                                          --~ A6_:  SSA
A7_BP   = "Beach Backpack"                                           --~ A7_:  Potions
Num_BPs = 7                                                          --~ Number of Backpacks
-- - - - - - - - - -- ~--------------------: Next.Backpack.Opener :--|-~__________________________________________________|
Next_Backpack_Opener = true                                          --~ Auto Open Next Backpacks {Loot, Stackable} ?
Next_Opener_In_PZ    = false                                         --~ Auto Open Next Backpack in Protection Zone Too ?
-- - - - - - - - - - - - - |                                         --~--------------------------------------------------|
Hotkey_2 = 46                                                        --~ {Delete.Button} NO.46 {Registered.Hotkey} Enabled
-- - - - - - - - - -- ~--------------------: Inside.BP.Opener     :--|-~__________________________________________________|
Inside_SSA_BP_Opener = true                                          --~ Auto Open Next.Inside SSA Backpack ? if Last
Inside_R_BP_Opener   = true                                          --~ Auto Open Next.Inside Rings Backpack ? if Last
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Backpacks Configuration   |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Module.New ('Backpacks Configuration', function(Module)
	if #Container.GetAll() < Num_BPs
		then
		Module.Stop ('Equipments')
        Walker.Delay (1700 * Num_BPs)

        print ("Opening your Backpacks, Please wait..")

        Self.CloseContainers()
        Self.OpenMainBackpack(true):OpenChildren(
        {A2_BP, true},
        {A3_BP, true},
        {A4_BP, true},
        {A5_BP, true},
        {A6_BP, true},
        {A7_BP, true})

        wait (200, 500)

        elseif #Container.GetAll() >= Num_BPs
        	then
        	Module.Start ('Equipments')
        end
        end)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Intro Functions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
print("Ferumbras Ascension [EK.500+]"
.. "\n-----------------------"
.. "\n\nMain  = "..Main_BP..""
.. "\nLoot    = "..A2_BP..""
.. "\nStack   = "..A3_BP..""
.. "\nVarious = "..A4_BP..""
.. "\nRings   = "..A5_BP..""
.. "\nSSA     = "..A6_BP..""
.. "\nPotions = "..A7_BP.."")
Self.Say (Self_Blesser_Spell)
Self.Say (Frags_Checker)
if  #Container.GetAll() >= Num_BPs
	then
	print ("Backpacks were opened Successfully")
else
end
print ("Starting Walker ..")
Walker.Start()
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| Temple          |----------------------|
	if Label == "Temple"
		then
		Self.Say (Self_Blesser_Spell)

		print ("Temeple Teleport\nYou have got full blessing now..")
		wait (1500)
------------~ P <--------------| Depot           |----------------------|
        elseif Label == "Depot"
        	then
        	print ("Trying to reach a depot")
            wait (1500)
------------~ P <--------------| Reach_Depot     |----------------------|
        elseif Label == "Reach_Depot"
        	then
        	print ("Attempt to Reach a Depot\nSuccessfully ..")
            wait (1500)
------------> F ~--------------| Set_Backpacks   |----------------------|
        elseif Label == "Set_Backpacks"
        	then
        	Self.CloseContainers()
        	
        	print ("Resetting your Backpacks, Please wait..")
            wait (1500)
------------~ P <--------------| Deposit_Items   |----------------------|
        elseif Label == "Deposit_Items"
        	then
            print ("Depositing your items, Please wait..")
            wait (1500)
--_______________________________________________________________________--
------------> F ~--------------| CH Supplies &_2 |----------------------|
        elseif Label == "CH Supplies"
            or Label == "CH Supplies_2"
            then
            print ("Checking your Supplies, Please wait..")
            wait (1500)
            Walker.Stop()
            if Self.ItemCount (Mana_ID) < (Buy_Mana - 10)
            	or Self.ItemCount (Health_ID) < (Buy_Health - 10)
            	then
            	print ("Low Potions, Going back to buy Potions")
                wait (1500)
                gotoLabel ("Way to NPC_P")
                print ("On way to the NPC Potions, Going ..")
                Walker.Start()
                    else
                    	print ("Sufficient Supplies, Skipped Refilling")
                    	wait (1500)
                    	gotoLabel("Way to Hunt")
                    	print ("On way to the Hunting now, Going ..")
                    	Walker.Start()
                    end
--_______________________________________________________________________--
------------> F ~--------------| NPC_Potions     |----------------------|
        elseif Label == "NPC_Potions"
            then
            print ("Buying Potions now, Please wait..")

            Walker.Stop()
            
            if     (Self.ItemCount(Mana_ID)   < Buy_Mana)
                or (Self.ItemCount(Health_ID) < Buy_Health)
                then
                Self.SayToNpc ({"hi", "trade"}, 100)
                
                wait(2000)

                while (Self.ItemCount(Mana_ID) < Buy_Mana)
                    do
                    Self.ShopBuyItemsUpTo(Mana_ID, Buy_Mana)

                    wait(500,800)
                end

                while (Self.ItemCount(Health_ID) < Buy_Health)
                    do
                    Self.ShopBuyItemsUpTo(Health_ID, Buy_Health)

                    wait(500,800)
                end

                wait(200, 500)
            end

            Walker.Start()
------------> F ~--------------| NPC_Bank        |----------------------|
        elseif Label == "NPC_Bank"
        	then
        	print ("Depositing Gold now, Please wait..")

        	Walker.Stop()
        	--Walker.Delay (10000)

        	Self.SayToNpc ({"hi", "Deposit All", "yes"}, 100)

            Targeting.Start()
            wait(100)
            Walker.Start()
            wait(100)
            Looter.Start()
            wait(100)

            Module.Stop  ('Dwarven Ring')
            wait (100)
            Module.Start ('Executor')
            wait (1000) --~ Dealy, Elasticity
            Module.Start ('Safer Energy Ring')
        	wait (100)
--_______________________________________________________________________--
------------~ P <--------------| Entering Spawn  |----------------------|
        elseif Label == "Entering Spawn"        	
        	then
        	print ("Entering Hunt Spawn ..")
------------~ P <--------------| Exiting Spawn   |~---------------------|
        elseif Label == "Exiting Spawn" 	
        	then
            print ("Leaving Hunt Spawn ..")
--_______________________________________________________________________--
------------> F ~--------------| End_Hunt        |----------------------|
        elseif Label == "End_Hunt"
            then
            print ("End point of the Hunting Cave, Rounding..")
            wait (1500)

            Walker.Stop()

            gotoLabel ("Start_Hunt")

            Walker.Start()
--_______________________________________________________________________--
------------~ P <--------------| Way to Bank     |----------------------|
        elseif Label == "Way to Bank"
        	then
        	print ("On way to the Bank, Going ..")
--_______________________________________________________________________--
------------> F ~--------------| CH Rashid      |-----------------------|
        elseif Label == "CH Rashid"
            then
            if Self.ItemCount (Sample_Item_ID_1) >= 1
                or Self.ItemCount (Sample_Item_ID_2) >= 1
                or Self.ItemCount (Sample_Item_ID_3) >= 1
                or Self.ItemCount (Sample_Item_ID_4) >= 1
                or Self.ItemCount (Sample_Item_ID_5) >= 1
                or Self.ItemCount (Sample_Item_ID_6) >= 1
                or Self.ItemCount (Sample_Item_ID_7) >= 1
                or Self.ItemCount (Sample_Item_ID_8) >= 1
                or Self.ItemCount (Sample_Item_ID_9) >= 1
                or Self.ItemCount (Sample_Item_ID_10) >= 1
                or Self.ItemCount (Sample_Item_ID_11) >= 1
                or Self.ItemCount (Sample_Item_ID_12) >= 1
                or Self.ItemCount (Sample_Item_ID_13) >= 1
                or Self.ItemCount (Sample_Item_ID_14) >= 1
                or Self.ItemCount (Sample_Item_ID_15) >= 1
                or Self.ItemCount (Sample_Item_ID_16) >= 1
                or Self.ItemCount (Sample_Item_ID_17) >= 1
                or Self.ItemCount (Sample_Item_ID_18) >= 1
                or Self.ItemCount (Sample_Item_ID_19) >= 1
                or Self.ItemCount (Sample_Item_ID_20) >= 1
                or Self.ItemCount (Sample_Item_ID_21) >= 1
                or Self.ItemCount (Sample_Item_ID_22) >= 1
                or Self.ItemCount (Sample_Item_ID_23) >= 1
                or Self.ItemCount (Sample_Item_ID_24) >= 1
                or Self.ItemCount (Sample_Item_ID_25) >= 1
                or Self.ItemCount (Sample_Item_ID_26) >= 1
                or Self.ItemCount (Sample_Item_ID_27) >= 1
                or Self.ItemCount (Sample_Item_ID_28) >= 1
                or Self.ItemCount (Sample_Item_ID_29) >= 1
                or Self.ItemCount (Sample_Item_ID_30) >= 1
                then
                gotoLabel("Rashid")
            end
--_______________________________________________________________________--
------------> F ~--------------| Ghost Checker  |-----------------------|
        elseif Label == "Ghost Checker"
            then
            if      Self.Position().x == 33289
                and Self.Position().y == 32481
                and Self.Position().z == 6
                then
                Walker.Stop()

                gotoLabel ("Skipped Ghost")

                Walker.Start()
            else
                Walker.Stop()

                gotoLabel ("Ghost Ship")
                
                Walker.Start()
            end
------------~ P <--------------| Ghost Ship     |-----------------------|
        elseif Label == "Ghost Ship"
            then
            print ("Ghost Ship Detected ..")
------------~ P <--------------| Skipped Ghost  |-----------------------|
        elseif Label == "Skipped Ghost"
            then
            print ("Skipped Ghost Ship Checking ..")
--_______________________________________________________________________--
------------> F ~--------------| Pathfinder F    |----------------------|
        elseif Label == "Pathfinder F"
        	then
        	loadSettings ("Pathfinder Clear", "Pathfinder")
        	loadSettings ("Pathfinder Field", "Pathfinder")
------------> F ~--------------| Pathfinder M    |----------------------|
        elseif Label == "Pathfinder M"
        	then
        	loadSettings ("Pathfinder Clear", "Pathfinder")
        	loadSettings ("Pathfinder Map", "Pathfinder")
--_______________________________________________________________________--
------------> F ~--------------| Lose PZ         |----------------------|
        elseif Label == "Lose PZ"
        	then
        	print ("Losing PZ, Please wait..")
            wait (1500)

            if Self.isPzLocked()
            	then
            	Targeting.Stop()
            	wait (100)
            	Looter.Stop()
            	wait (100)
            	Walker.Stop()

            	Self.Turn (Lose_PZ_Turn_Direction)

            	if #Container.GetAll() >= Num_BPs
            		then

            		if Imbued_Equipments
            			or Preset_1
            			or Preset_2
            			or Preset_3
            			then

            			while Self.Weapon().id == Weapon_ID_1 or Self.Weapon().id == Weapon_ID_2 or Self.Weapon().id == Weapon_ID_3
            				do Self.Dequip ("weapon", Main_BP) wait (100) print ("Dequip Imbued Presets\n{ Weapon } ..") end

            				while Self.Shield().id == Shield_ID_1 or Self.Shield().id == Shield_ID_2 or Self.Shield().id == Shield_ID_3
            					do Self.Dequip ("shield", Main_BP) wait (100) print ("Dequip Imbued Presets\n{ Shield } ..") end

            					while Self.Armor().id == Armor_ID_1 or Self.Armor().id == Armor_ID_2 or Self.Armor().id == Armor_ID_3
            						do Self.Dequip ("armor", Main_BP)  wait (100) print ("Dequip Imbued Presets\n{ Armor } ..")  end

            						while Self.Head().id == Helmet_ID_1 or Self.Head().id == Helmet_ID_2 or Self.Head().id == Helmet_ID_3
            							do Self.Dequip ("head", Main_BP)   wait (100) print ("Dequip Imbued Presets\n{ Helmet } ..") end
            						end
            					end

            	if Self.isDrowning()
            		then

            		if Self.Head().id ~= 13995
            			and Self.ItemCount (13995) > 0
            			then
            			Self.Equip (13995, "head")
            			wait (100)

            			print ("Equip Diving Equipments\nDrowning Protection\n{ Helmet } ..")

            			elseif Self.Head().id ~= 14258
            				and Self.ItemCount (14258) > 0
            				then
            				Self.Equip (14258, "head")
            				wait (100)

            				print ("Equip Diving Equipments\nDrowning Protection\n{ Helmet } ..")

            				elseif Self.Head().id ~= 5460
            					and Self.ItemCount (5460) > 0
            					then
            					Self.Equip (5460,  "head")
            					wait (100)

            					print ("Equip Diving Equipments\nDrowning Protection\n{ Helmet } ..")
            				end
            			end

                if Self.isPoisoned() and Self.CanCastSpell ("Exana Pox")
                	then
                	Self.Cast ("Exana Pox", 30)
                end

                wait (2000)

                if Self.isBleeding() and Self.CanCastSpell ("Exana Kor")
                	then
                	Self.Cast ("Exana Kor", 30)
                end

                wait (5000)

                if Self.isCursed() and Self.CanCastSpell ("Exana Mort")
                	then
                	Self.Cast ("Exana Mort", 40)
                end

                wait (5000)

                if Self.isBurning() and Self.CanCastSpell ("Exana Flam")
                	then
                	Self.Cast ("Exana Flam", 30)
                end

                wait (5000)

                if Self.isElectrified() and Self.CanCastSpell ("Exana ViS")
                	then
                	Self.Cast ("Exana Vis", 30)
                end

                wait (80000)

                if Self.isPzLocked()
                	then
                	print ("Failed to lose PZ, Retrying Again ..")
                	wait (1500)

                	gotoLabel ("Lose PZ_2")

                	Walker.Start()

                else
                	gotoLabel ("Lost")

                	Walker.Start()
                end

            else
            	print ("Skipped Losing PZ, Going ..")
            	wait (1500)

            	print ("Lost PZ Successfully, Going ..")

            	gotoLabel ("Lost")

            	Walker.Start()
            end
------------> F ~--------------| Lose PZ_2       |----------------------|
        elseif Label == "Lose PZ_2"
        	then
            print ("Retrying to lose PZ, Please wait..")
            wait (1500)

            Walker.Stop()

            Self.Turn (Lose_PZ_Turn_Direction)

            if #Container.GetAll() >= Num_BPs
            		then

            		if Imbued_Equipments
            			or Preset_1
            			or Preset_2
            			or Preset_3
            			then

            			while Self.Weapon().id == Weapon_ID_1 or Self.Weapon().id == Weapon_ID_2 or Self.Weapon().id == Weapon_ID_3
            				do Self.Dequip ("weapon", Main_BP) wait (100) print ("Dequip Imbued Presets\n{ Weapon } ..") end

            				while Self.Shield().id == Shield_ID_1 or Self.Shield().id == Shield_ID_2 or Self.Shield().id == Shield_ID_3
            					do Self.Dequip ("shield", Main_BP) wait (100) print ("Dequip Imbued Presets\n{ Shield } ..") end

            					while Self.Armor().id == Armor_ID_1 or Self.Armor().id == Armor_ID_2 or Self.Armor().id == Armor_ID_3
            						do Self.Dequip ("armor", Main_BP)  wait (100) print ("Dequip Imbued Presets\n{ Armor } ..")  end

            						while Self.Head().id == Helmet_ID_1 or Self.Head().id == Helmet_ID_2 or Self.Head().id == Helmet_ID_3
            							do Self.Dequip ("head", Main_BP)   wait (100) print ("Dequip Imbued Presets\n{ Helmet } ..") end
            						end
            					end

            if Self.isDrowning()
            		then

            		if Self.Head().id ~= 13995
            			and Self.ItemCount (13995) > 0
            			then
            			Self.Equip (13995, "head")
            			wait (100)

            			print ("Equip Diving Equipments\nDrowning Protection\n{ Helmet } ..")

            			elseif Self.Head().id ~= 14258
            				and Self.ItemCount (14258) > 0
            				then
            				Self.Equip (14258, "head")
            				wait (100)

            				print ("Equip Diving Equipments\nDrowning Protection\n{ Helmet } ..")

            				elseif Self.Head().id ~= 5460
            					and Self.ItemCount (5460) > 0
            					then
            					Self.Equip (5460,  "head")
            					wait (100)

            					print ("Equip Diving Equipments\nDrowning Protection\n{ Helmet } ..")
            				end
            			end

            if Self.isPoisoned() and Self.CanCastSpell ("Exana Pox")
            	then
            	Self.Cast ("Exana Pox", 30)
            end

            wait (2000)

            if Self.isBleeding() and Self.CanCastSpell ("Exana Kor")
            	then
            	Self.Cast ("Exana Kor", 30)
            end

            wait (5000)

            if Self.isCursed() and Self.CanCastSpell ("Exana Mort")
            	then
            	Self.Cast ("Exana Mort", 40)
            end

            wait (5000)

            if Self.isBurning() and Self.CanCastSpell ("Exana Flam")
            	then
            	Self.Cast ("Exana Flam", 30)
            end

            wait (5000)

            if Self.isElectrified() and Self.CanCastSpell ("Exana ViS")
            	then
            	Self.Cast ("Exana Vis", 30)
            end

            wait (80000)

            if (Self.isPzLocked() )
            	then
            	print ("Failed to lose PZ, Retrying Again ..")
            	wait (1500)

            	gotoLabel ("Lose PZ")

            	Walker.Start()

            else
            	print ("Lost PZ Successfully, Going ..")

            	gotoLabel ("Lost")

            	Walker.Start()
            end
        end
    end

--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~| Scripts |~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|


-----------------------------------------------------| Hotkeys Register     |---------------------------------------------|
if not Hotkeys.Register(Hotkey_1) or not Hotkeys.Register(Hotkey_2)
    then
    print ("XenoBot couldn't enable hotkey\nPlease make sure that\n[ (".. Hotkey_1 ..") or (".. Hotkey_2 ..") ] are valid hotkeys")
end
-----------------------------------------------------| Press Handler        |---------------------------------------------|
function pressHandler(key, control, shift)
    if key == Hotkey_1
        then

        if Gold_Changer
            then
            print ("Pause ..  'Gold Changer'")

            Gold_Changer = false

        else
            print ("Start ..  'Gold Changer'")

            Gold_Changer = true
        end
    end

    if key == Hotkey_2
        then

        if Open_Next_BP
            then
            print ("Pause ..  'Next Backpack Opener'")

            Open_Next_BP = false

        else
            print ("Start ..  'Next Backpack Opener'")

            Open_Next_BP = true
        end
    end
end
Hotkeys.AddPressHandler(pressHandler)
-----------------------------------------------------| SSA Safer_1          |---------------------------------------------|
Module.New ('SSA Safer_1',          function(Module)
    if Auto_SSA
        and Self.HealthPercent() <= Equiper_SSA_HP
        and Self.ItemCount (3081) > 0
        and Self.Amulet().id ~= 3081
        then
        Self.Equip (3081, "amulet")
        print ("Safer { SSA } Enabled ..")
    end
    end)
-----------------------------------------------------| SSA Safer_2          |---------------------------------------------|
Module.New ('SSA Safer_2',          function(Module)
    if Auto_SSA
        and Self.HealthPercent() >= Dequiper_SSA_HP
        then
        Self.Equip (Normal_A_ID, "amulet") 
    end
    end)
-----------------------------------------------------| Gold Changer         |---------------------------------------------|
Module.New ("Gold Changer",         function(Module)
    for index, container in Container.iContainers()
        do
        for slot, item in container:iItems()
            do
            if Gold_Coins_ID[item.id] and Gold_Changer
                then

                if item.count == 100
                    then
                    container:UseItem(slot)
                    return
                end
            end
        end
    end
    Module:Delay (1000)
    end)
-----------------------------------------------------| Temple Spot          |---------------------------------------------|
Module.New ('Temple Spot',          function(Module)
    if      Self.Position().x == Temple_X_Axis
    	and Self.Position().y == Temple_Y_Axis
    	and Self.Position().z == Temple_Z_Axis
    	then
    	Self.Say (Self_Blesser_Spell)
    	wait (1000) --~ Dealy, Elasticity

        gotoLabel("Temple")
        wait (1000) --~ Dealy, Elasticity

        Self.Step (Temple_Step_Direction)
        wait (1000) --~ Dealy, Elasticity

        Walker.Start()
    end
    end)
-----------------------------------------------------| Equipments           |---------------------------------------------|
Module.New ('Equipments',           function(Module)
    if Hide_Equipments
        then
        wait (1000)
        Client.HideEquipment()
    end


    if Show_Equipments
        then
        wait (1000)
        Client.ShowEquipment()
    end

    if #Container.GetAll() >= Num_BPs
    	then

    	if Imbued_Equipments
    		and Preset_1
    		and Container:isOpen()
    		and Self.isInFight()
    		then

    		while Self.Weapon().id ~= Weapon_ID_1 and Self.ItemCount (Weapon_ID_1) > 0
    			do Self.Equip (Weapon_ID_1, "weapon") print ("Equip Imbued Preset_(1)\n{ Weapon } ..") end

    			while Self.Shield().id ~= Shield_ID_1 and Self.ItemCount (Shield_ID_1) > 0
    				do Self.Equip (Shield_ID_1, "shield") print ("Equip Imbued Preset_(1)\n{ Shield } ..") end

    				while Self.Armor().id ~= Armor_ID_1 and Self.ItemCount (Armor_ID_1) > 0
    					do Self.Equip (Armor_ID_1,   "armor") print ("Equip Imbued Preset_(1)\n{ Armor } ..")  end

    					while Self.Head().id ~= Helmet_ID_1 and Self.ItemCount (Helmet_ID_1) > 0
    						do Self.Equip (Helmet_ID_1,   "head") print ("Equip Imbued Preset_(1)\n{ Helmet } ..") end

    						elseif Imbued_Equipments
    							and Preset_1
    							and not Self.isInFight()
    							or Self.isInPz()
    							then

    							while Self.Weapon().id == Weapon_ID_1
    								do Self.Dequip ("weapon", Main_BP) wait (100) print ("Dequip Imbued Preset_(1)\n{ Weapon } ..") end

    								while Self.Shield().id == Shield_ID_1
    									do Self.Dequip ("shield", Main_BP) wait (100) print ("Dequip Imbued Preset_(1)\n{ Shield } ..") end

    									while Self.Armor().id == Armor_ID_1
    										do Self.Dequip ("armor", Main_BP)  wait (100) print ("Dequip Imbued Preset_(1)\n{ Armor } ..")  end

    										while Self.Head().id == Helmet_ID_1
    											do Self.Dequip ("head", Main_BP)   wait (100) print ("Dequip Imbued Preset_(1)\n{ Helmet } ..") end
    										end

        if Imbued_Equipments
    		and Preset_2
    		and Container:isOpen()
    		and Self.isInFight()
    		then

    		while Self.Weapon().id ~= Weapon_ID_2 and Self.ItemCount (Weapon_ID_2) > 0
    			do Self.Equip (Weapon_ID_2, "weapon") print ("Equip Imbued Preset_(2)\n{ Weapon } ..") end

    			while Self.Shield().id ~= Shield_ID_2 and Self.ItemCount (Shield_ID_2) > 0
    				do Self.Equip (Shield_ID_2, "shield") print ("Equip Imbued Preset_(2)\n{ Shield } ..") end

    				while Self.Armor().id ~= Armor_ID_2 and Self.ItemCount (Armor_ID_2) > 0
    					do Self.Equip (Armor_ID_2,   "armor") print ("Equip Imbued Preset_(2)\n{ Armor } ..")  end

    					while Self.Head().id ~= Helmet_ID_2 and Self.ItemCount (Helmet_ID_2) > 0
    						do Self.Equip (Helmet_ID_2,   "head") print ("Equip Imbued Preset_(2)\n{ Helmet } ..") end

    						elseif Imbued_Equipments
    							and Preset_2
    							and not Self.isInFight()
    							or Self.isInPz()
    							then

    							while Self.Weapon().id == Weapon_ID_2
    								do Self.Dequip ("weapon", Main_BP) wait (100) print ("Dequip Imbued Preset_(2)\n{ Weapon } ..") end

    								while Self.Shield().id == Shield_ID_2
    									do Self.Dequip ("shield", Main_BP) wait (100) print ("Dequip Imbued Preset_(2)\n{ Shield } ..") end

    									while Self.Armor().id == Armor_ID_2
    										do Self.Dequip ("armor", Main_BP)  wait (100) print ("Dequip Imbued Preset_(2)\n{ Armor } ..")  end

    										while Self.Head().id == Helmet_ID_2
    											do Self.Dequip ("head", Main_BP)   wait (100) print ("Dequip Imbued Preset_(2)\n{ Helmet } ..") end
    										end

        if Imbued_Equipments
    		and Preset_3
    		and Container:isOpen()
    		and Self.isInFight()
    		then

    		while Self.Weapon().id ~= Weapon_ID_3 and Self.ItemCount (Weapon_ID_3) > 0
    			do Self.Equip (Weapon_ID_3, "weapon") print ("Equip Imbued Preset_(3)\n{ Weapon } ..") end

    			while Self.Shield().id ~= Shield_ID_3 and Self.ItemCount (Shield_ID_3) > 0
    				do Self.Equip (Shield_ID_3, "shield") print ("Equip Imbued Preset_(3)\n{ Shield } ..") end

    				while Self.Armor().id ~= Armor_ID_3 and Self.ItemCount (Armor_ID_3) > 0
    					do Self.Equip (Armor_ID_3,   "armor") print ("Equip Imbued Preset_(3)\n{ Armor } ..")  end

    					while Self.Head().id ~= Helmet_ID_3 and Self.ItemCount (Helmet_ID_3) > 0
    						do Self.Equip (Helmet_ID_3,   "head") print ("Equip Imbued Preset_(3)\n{ Helmet } ..") end

    						elseif Imbued_Equipments
    							and Preset_3
    							and not Self.isInFight()
    							or Self.isInPz()
    							then

    							while Self.Weapon().id == Weapon_ID_3
    								do Self.Dequip ("weapon", Main_BP) wait (100) print ("Dequip Imbued Preset_(3)\n{ Weapon } ..") end

    								while Self.Shield().id == Shield_ID_3
    									do Self.Dequip ("shield", Main_BP) wait (100) print ("Dequip Imbued Preset_(3)\n{ Shield } ..") end

    									while Self.Armor().id == Armor_ID_3
    										do Self.Dequip ("armor", Main_BP)  wait (100) print ("Dequip Imbued Preset_(3)\n{ Armor } ..")  end

    										while Self.Head().id == Helmet_ID_3
    											do Self.Dequip ("head", Main_BP)   wait (100) print ("Dequip Imbued Preset_(3)\n{ Helmet } ..") end
    										end
    									end

    	if #Container.GetAll() < Num_BPs
    		then
    		Module:Delay (1700 * Num_BPs) --~ Dealy, Elasticity
    	else
    	end
    	end)
-----------------------------------------------------| Blesser              |---------------------------------------------|
Module.New ('Blesser',              function(Module)
    if Self_Blessing
        then
        Self.Say (Self_Blesser_Spell)
    end
    Module:Delay (Blesser_Time_Delay)
    end)
-----------------------------------------------------| Ring_1 Equiper       |---------------------------------------------|
Module.New ('Rings Equiper',       function(Module)
    if Equip_Ring
    	and Self.ItemCount (Ring_1_ID) > 0
    	and Self.Ring().id ~= Item.GetRingActiveID (Ring_1_ID)
        and Self.isInFight()
    	and not Self.isInPz()
        then
        Self.Equip (Ring_1_ID, "ring")

        print ("The { Sword Ring } was equipped Successfully")

    elseif Equip_Ring
    	and Self.ItemCount (Ring_1_ID) <= 0
    	and Self.Ring().id ~= Item.GetRingActiveID (Ring_1_ID)
        or not Self.isInFight()
        or Self.isInPz()
        then
        Self.Equip (Normal_R_ID, "ring")
        end
        end)
-----------------------------------------------------| Next Backpack Opener |---------------------------------------------|
Module.New ('Next Backpack Opener', function(Module)
    for c = 0, #Container.GetAll()-1
    	do
    	cont = Container.New(c)

    	if Next_Backpack_Opener
            and Next_Opener_In_PZ
            and Self.isInPz()
            and (cont:EmptySlots() == 0
            and Item.isContainer(cont:GetItemData(cont:ItemCapacity()-1).id)) 
            then
            cont:UseItem(cont:ItemCapacity()-1, true)

            print("Opening Next Backpack in Container #" .. c .. ".")

        elseif  Next_Backpack_Opener
            and not Self.isInPz()
            and (cont:EmptySlots() == 0
            and Item.isContainer(cont:GetItemData(cont:ItemCapacity()-1).id))
            then
            cont:UseItem(cont:ItemCapacity()-1, true)

            print("Opening Next Backpack in Container #" .. c .. ".")
        end
        end
        end)
-----------------------------------------------------| Inside.R BP Opener   |---------------------------------------------|
Module.New ('Inside.R BP Opener',   function(Module)
	local Rings_Backpack = Container.New(A5_BP)

	if Self.ItemCount(Ring_1_ID) < 1
		and Inside_R_BP_Opener
		then
		print("Rings were not found to Equip,\nOpening the next backpack inside ..")
		
		Rings_Backpack:UseItem(Rings_Backpack:ItemCount()-1, true)
	end
	Module:Delay (1000)
	end)
-----------------------------------------------------| Inside.SSA BP Opener |---------------------------------------------|
Module.New ('Inside.SSA BP Opener', function(Module)
	local SSA_Backpack = Container.New(A6_BP)

	if Self.ItemCount(3081) < 1
		and Inside_SSA_BP_Opener
		then
		print("SSA were not found to Equip,\nOpening the next backpack inside ..")
		
		SSA_Backpack:UseItem(SSA_Backpack:ItemCount()-1, true)
	end
	Module:Delay (1000)
	end)
-----------------------------------------------------| Potions Sorter       |---------------------------------------------|
Module.New ("Potions Sorter",       function(Module)
    local items = {Mana_ID, Health_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A7_BP):Index())
            break
        end
    end
    Module:Delay (1000) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| Utura Gran           |---------------------------------------------|
Module.New ('Intense Recovery',     function(Module)
    if Utura_Gran
        and not Self.isInPz()
        and Self.CanCastSpell ("Utura Gran")
        then
        Self.Cast ("Utura Gran", 165)
    end
    end)
-----------------------------------------------------| Stamina Refiller     |---------------------------------------------|
Module.New ('Stamina Refiller',     function(Module)
	if Stamina_Refiller
		and Self.Stamina() <= (Current_Stamina)
		and Self.ItemCount (Stamina_Refil_ID) >= (1)
		then
		print ("Stamina Has Been Refilled ..")
		Self.UseItemWithMe(Stamina_Refil_ID)
	end
	end)