--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Mana   = 250                                                     --~ Amount of Manas to Buy
Mana_ID    = 238                                                     --~ Great Mana Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Health = 250                                                     --~ Amount of Healths to Buy
Health_ID  = 23374                                                   --~ Ultimate Spirit Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Rune (1)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Rune1  = 800                                                     --~ Amount of First Type of Runes to Buy
Rune1_ID   = 3161                                                    --~ Avalanche
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (1)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Ammo1  = 1800                                                    --~ Amount of First Type of Ammunition to Buy
Ammo1_ID   = 35901                                                   --~ Diamond Arrow
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (2)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Ammo2  = 1000                                                    --~ Amount of Second Type of Ammunition to Buy
Ammo2_ID   = 35902                                                   --~ Spectral Bolt
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature = Creature.GetByID(Self.ID())                         --~ Fixed Local Input, Not to Edit or Change
local Main_BP  = Container.GetFirst()                                --~ Fixed Local Input, Not to Edit or Change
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
Frags_Checker   = "!Kills"                                           --~ Say This Spell to Check, How Many of Your Frags ?
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Spots & Directions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Lose PZ :---------------|-~__________________________________________________|
Lose_PZ_Turn_Direction = "EAST"                                      --~ Self.Turn Direction {NORTH, SOUTH, EAST, WEST}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Auto Blesser          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Self_Blessing = true                                                 --~ Do {Self_Blesser_Spell} Every {Blesser_Time_Delay}
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Self_Blesser_Spell = "!bless"                                        --~ Perform Blessing by Casting This Spell
Blesser_Time_Delay = 60000                                           --~ Every 1 Minute
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Utura Gran           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Utura_Gran = true                                                    --~ Auto Casting {Intense Recovery} Spell
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Exana Amp Res         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Target_1 = "Lost Thrower"                                      --~ Target_1 to cast ("Exana Amp Res")
local Target_2 = "Lost Husher"                                       --~ Target_2 to cast ("Exana Amp Res")
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Quiver              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
Minimizer = true                                                    --~ Minimize the Quiver if it is opened or not.
Quiver = "Blue Quiver"                                              --~ The Quiver name.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Backpacks :------------|-~___________________________________________________|
Arrow_Backpack = "Mushroom Backpack"                                --~ Arrow_Backpack name, BP_1.
Bolt_Backpack =  "Fur Backpack"                                     --~ Bolt_Backpack name, BP_2.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Arrows_IDs :-----------|-~___________________________________________________|
Arrow_ID  = {35901}                                                 --~ Diamond Arrow.
Arrows_ID = 35901                                                   --~ Diamond Arrows, The same as Arrow_ID.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Bolts_IDs :------------|-~___________________________________________________|
Bolt_ID  = {35902}                                                  --~ Spectral Bolt.
Bolts_ID = 35902                                                    --~ Spectral Bolts., The same as Bolt_ID.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Control              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 33                                               --~ {PageUp.Button_NO.33} - {Registered.Hotkey}
Automaion_State = true                                               --~ Auto Enable All Quiver Modules
--________________________________________________________________________________________________________________________|
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Crystal Backpack"                                         --~ A1_:  Main
A2_BP   = "Orange Backpack"                                          --~ A2_:  Runes
A3_BP   = "Jewelled Backpack"                                        --~ A3_:  Energy Rings
A4_BP   = "Mushroom Backpack"                                        --~ A4_:  Diamond Arrows
A5_BP   = "Fur Backpack"                                             --~ A5_:  Spectral Bolts
A6_BP   = "Beach Backpack"                                           --~ A6_:  Potions
Num_BPs = 6                                                          --~ Number of Backpacks
-- - - - - - - - - -- ~--------------------: Next.Backpack.Opener :--|-~__________________________________________________|
Next_Backpack_Opener = true                                          --~ Auto Open Next Backpacks {Loot, Stackable} ?
Next_Opener_In_PZ    = false                                         --~ Auto Open Next Backpack in Protection Zone Too ?
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Backpacks Configuration   |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Module.New ('Backpacks Configuration', function(Module)
	if #Container.GetAll() < Num_BPs
		then
	Module.Stop ('Quiver Opener')
        Module.Stop ('Quiver Suppliments')
        Walker.Delay (1700 * Num_BPs)

        print ("Opening your Backpacks, Please wait..")

        Self.CloseContainers()
        Self.OpenMainBackpack(true):OpenChildren(
        {A2_BP, true},
        {A3_BP, true},
        {A4_BP, true},
        {A5_BP, true},
        {A6_BP, true})

        wait (200, 500)
        Module.Start ('Quiver Opener')
        Module.Start ('Quiver Suppliments')
        elseif #Container.GetAll() >= Num_BPs
        	then
        	Module.Start ('Equipments')
        end
        end)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Intro Functions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
print("Gnome Spikes [RP.200+]"
.. "\n-----------------------"
.. "\n\nMain        = "..Main_BP..""
.. "\nLoot          = "..A2_BP..""
.. "\nE.Rings       = "..A3_BP..""
.. "\nArrows        = "..A4_BP..""
.. "\nBolts         = "..A5_BP..""
.. "\nPotions/Runes = "..A6_BP.."")
Self.Say (Self_Blesser_Spell)
Self.Say (Frags_Checker)
if  #Container.GetAll() >= Num_BPs
	then
	print ("Backpacks were opened Successfully")
else
end
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
------------> F ~--------------||---------------------------->[ F ]~----|
------------~ P <--------------||----------------------------~( P )<----|

--_______________________________________________________________________--
------------> F ~--------------| Temple          |----------------------|
	if Label == "Temple"
		then
		Self.Say (Self_Blesser_Spell)

		print ("Temeple Teleport\nYou have got full blessing now..")
------------~ P <--------------| Depot           |----------------------|
        elseif Label == "Depot"
        	then
        	print ("Trying to reach a depot")
--_______________________________________________________________________--
------------> F ~--------------| CH Supplies &_2 |----------------------|
        elseif Label == "CH Supplies"
            or Label == "CH Supplies_2"
            then
            print ("Checking your Supplies, Please wait..")
            wait (500)

            Walker.Stop()

            if Self.ItemCount (Mana_ID) < (Buy_Mana - 10)
            	or Self.ItemCount (Health_ID) < (Buy_Health - 10)
            	then
            	print ("Low Potions, Going back to buy Potions")
                gotoLabel ("Way to NPC_P")
                print ("On way to the NPC Potions, Going ..")
                Walker.Start()
                elseif Self.ItemCount (Rune1_ID) < (Buy_Rune1 - 10)
                	then
                	print ("Low Runes, Going back to buy Runes")
                	gotoLabel ("Way to NPC_R")
                	print ("On way to the NPC Runes, Going ..")
                	Walker.Start()
                	elseif Self.ItemCount (Ammo1_ID) < (Buy_Ammo1 - 10)
                		or Self.ItemCount (Ammo2_ID) < (Buy_Ammo2 - 10)
                		then
                		print ("Low Ammunition\nGoing back to buy Ammunition")
                        gotoLabel ("Way to NPC_A")
                        print ("On way to the NPC Ammunition, Going ..")
                        Walker.Start()
                    else
                    	print ("Sufficient Supplies, Skipped Refilling")
                    	gotoLabel("Way to Hunt")
                    	print ("On way to the Hunting now, Going ..")
                    	Walker.Start()
                    end
------------> F ~--------------| Supplies C_1    |----------------------|
        elseif Label == "Supplies C_1"
            then

            Walker.Stop()

            if (Self.ItemCount(Mana_ID)   < Buy_Mana)
                or (Self.ItemCount(Health_ID)   < Buy_Health)
                then
                    gotoLabel("NPC_Potions")
            end

            Walker.Start()
------------> F ~--------------| Supplies C_2    |----------------------|
        elseif Label == "Supplies C_2"
        	then
        	Walker.Stop()
        	if (Self.ItemCount(Rune1_ID)   < Buy_Rune1)
        		then
        			gotoLabel("NPC_Runes")
        	end
        	Walker.Start()
------------> F ~--------------| Supplies C_3    |----------------------|
        elseif Label == "Supplies C_3"
        	then
        	Walker.Stop()
        	if (Self.ItemCount(Ammo1_ID)   < Buy_Ammo1)
        		or (Self.ItemCount(Ammo2_ID)   < Buy_Ammo2)
        		then
        			gotoLabel("NPC_Ammunition")
        	end
        	Walker.Start()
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
                

                if (Self.ItemCount(Mana_ID) < Buy_Mana)
                    then
                    Self.ShopBuyItem(Mana_ID, 100)
                end

                if (Self.ItemCount(Health_ID) < Buy_Health)
                    then
                    Self.ShopBuyItem(Health_ID, 50)
                end

            end

            Walker.Start()
------------> F ~--------------| NPC_Runes       |----------------------|
        elseif Label == "NPC_Runes"
            then
            print ("Buying Runes now, Please wait..")
            Walker.Stop()
            if     (Self.ItemCount(Rune1_ID) < Buy_Rune1)
                then
                Self.SayToNpc ({"hi", "trade"}, 100)
                if (Self.ItemCount(Rune1_ID) < Buy_Rune1)
                    then
                    Self.ShopBuyItem(Rune1_ID, 50)
                end
            end
            Walker.Start()
------------> F ~--------------| NPC_Ammunition  |----------------------|
        elseif Label == "NPC_Ammunition"
            then
            print ("Buying Ammunition now, Please wait..")

            Walker.Stop()

            if     (Self.ItemCount(Ammo1_ID) < Buy_Ammo1)
                or (Self.ItemCount(Ammo2_ID) < Buy_Ammo2)
                then
                Self.SayToNpc ({"hi", "trade"}, 100)
                

                if (Self.ItemCount(Ammo1_ID) < Buy_Ammo1)
                    then
                    Self.ShopBuyItem(Ammo1_ID, 100)
                end

                if (Self.ItemCount(Ammo2_ID) < Buy_Ammo2)
                    then
                    Self.ShopBuyItem(Ammo2_ID, 100)
                end

            end

            Walker.Start()
------------> F ~--------------| NPC_Bank        |----------------------|
        elseif Label == "NPC_Bank"
        	then
        	print ("Depositing Gold now, Please wait..")
        	Walker.Stop()
        	Self.SayToNpc ({"hi", "Deposit All", "yes"}, 100)
            Targeting.Start()
            Walker.Start()
            Looter.Start()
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
            Walker.Stop()
            gotoLabel ("Start_Hunt")
            Walker.Start()
--_______________________________________________________________________--
------------~ P <--------------| Way to Bank     |----------------------|
        elseif Label == "Way to Bank"
        	then
        	print ("On way to the Bank, Going ..")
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
            wait (500)

            if Self.isPzLocked()
            	then
            	Targeting.Start()
            	Looter.Stop()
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
            	wait (500)

            	print ("Lost PZ Successfully, Going ..")

            	gotoLabel ("Lost")

            	Walker.Start()
            end
------------> F ~--------------| Lose PZ_2       |----------------------|
        elseif Label == "Lose PZ_2"
        	then
            print ("Retrying to lose PZ, Please wait..")
            wait (500)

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
-----------------------------------------------------| Blesser              |---------------------------------------------|
Module.New ('Blesser',              function(Module)
    if Self_Blessing
        then
        Self.Say (Self_Blesser_Spell)
    end
    Module:Delay (Blesser_Time_Delay)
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
-----------------------------------------------------| Potions Sorter       |---------------------------------------------|
Module.New ("Potions Sorter",       function(Module)
    local items = {Mana_ID, Health_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A6_BP):Index())
            break
        end
    end
    Module:Delay (100) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| Runes Sorter         |---------------------------------------------|
Module.New ("Runes Sorter",         function(Module)
    local items = {Rune1_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A2_BP):Index())
            break
        end
    end
    Module:Delay (100) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| Ammunition Sorter    |---------------------------------------------|
Module.New ("Ammunition Sorter",    function(Module)
    local items = {Ammo1_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A4_BP):Index())
            break
        end
    end
    Module:Delay (100) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| Ammunition Sorter_2  |---------------------------------------------|
Module.New ("Ammunition Sorter_2",  function(Module)
    local items = {Ammo2_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
        do

        if (table.contains(items, item.id))
            then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A5_BP):Index())
            break
        end
    end
    Module:Delay (100) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| E.Rings Sorter       |---------------------------------------------|
Module.New ("E.Ring Sorter",        function(Module)
    local items = {3051}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
        do

        if (table.contains(items, item.id))
            then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A3_BP):Index())
            break
        end
    end
    Module:Delay (100) --~ Dealy, Elasticity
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
-----------------------------------------------------| Exana Amp Res        |---------------------------------------------|
--[[Module.New ("Exana Amp Res",    function(module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i)

        if creature:isValid()
            and creature:ID() ~= Self.ID()
            then

                if creature:isOnScreen()
                    and creature:isVisible()
                    and creature:isAlive()
                    then

                        local name = creature:Name()

                        if creature:DistanceFromSelf() > 1
                            then
                                if name == Target_1
                                    or name == Target_2
                                    then
                                        Self.Cast ("Exana Amp Res", 80)
                                    end
                                end
                            end
                        end
                    end
                end)]]
-----------------------------------------------------| Quiver Opener        |---------------------------------------------|
Module.New("Quiver Opener",         function(Module)
    local Quiver_BP = Container(Quiver)

    if not Quiver_BP:isOpen()
        and Automaion_State
        then
        Self.UseItemFromEquipment("shield")

        elseif Quiver_BP:isOpen()
        and Automaion_State
        and Minimizer
        then
            Quiver_BP:Minimize()
        end
    end)
-----------------------------------------------------| Quiver Suppliments   |---------------------------------------------|
Module.New("Quiver Suppliments",    function(Module)
    local BP_1 = Container(Arrow_Backpack)
    local BP_2 = Container(Bolt_Backpack)
    local Quiver_BP = Container(Quiver)

    for spot, item in BP_1:iItems()
    do
        if (table.contains(Arrow_ID, item.id))
            or (table.contains(Bolt_ID, item.id))
            and Automaion_State
            then
                if Self.ItemCount(Arrows_ID, Quiver, false) <= 90 and Automaion_State
                    then
                        BP_1:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end

                    wait (100)

                if Self.ItemCount(Bolts_ID, Quiver, false) <= 90 and Automaion_State
                    then
                        BP_2:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end
                end
            end
        end)
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| Hotkeys Register     |---------------------------------------------|
if not Hotkeys.Register(Hotkey_Controller)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Controller .. ") is Valid")
end
--________________________________________________________________________________________________________________________|
-----------------------------------------------------|    Press Handler     |---------------------------------------------|
function pressHandler(key, control, shift)
    if key == Hotkey_Controller
        then
            if Automaion_State == false
                then
                    Active_State = "ON:  Quiver Suppliments"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Quiver Suppliments")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Quiver Suppliments"
                    HudUpdateState()
                    print("OFF:  Quiver Suppliments")
                    Automaion_State = false
                end
            end
        end
--________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------|
local HUDData = {}
local data = {}
HUDData = data
local colorA = {r=0, g=255, b=0}  --~ Green Color
local colorD = {r=255, g=0, b=0}  --~ Red Color
data.Active_State   = "ON:  Quiver Suppliments"
data.DeActive_State = ""
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 340, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 340, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------