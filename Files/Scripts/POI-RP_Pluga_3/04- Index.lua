--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Mana  = 1200                                                     --~ Amount of Healths to Buy
Mana_ID   = 23374                                                    --~ Ultimate Spirit Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Rune (1)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Rune1 = 1300                                                     --~ Amount of First Type of Runes to Buy
Rune1_ID  = 3202                                                     --~ Thunderstorm
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (1)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Ammo1 = 3200                                                     --~ Amount of First Type of Ammunition to Buy
Ammo1_ID  = 35901                                                    --~ Diamond Arrow
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (2)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Ammo2 = 300                                                      --~ Amount of Second Type of Ammunition to Buy
Ammo2_ID  = 35902                                                    --~ Spectral Bolt
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature = Creature.GetByID(Self.ID())                         --~ Fixed Local Input, Not to Edit or Change
local Main_BP  = Container.GetFirst()                                --~ Fixed Local Input, Not to Edit or Change
local Soft_Boots_ID = Item.GetID(Soft_Boots)                         --~ Fixed Local Input, Not to Edit or Change
Self.HealthPercent = function()                                      --~ Fixed Local Input, Not to Edit or Change
return math.abs(Self.Health()/(Self.MaxHealth()*0.01)) end           --~ Fixed Local Input, Not to Edit or Change
-- - - - - - - - - -- ~--------------------: Intro.Settings :--------|-~__________________________________________________|
Targeting.Stop()                                                     --~ Set {Targeting} Option Enabled, else set to .Stop
Walker.Stop()                                                        --~ Set {Walker}    Option Enabled, else set to .Stop
Looter.Stop()                                                        --~ Set {Looter}    Option Enabled, else set to .Stop
-- - - - - - - - - -- ~--------------------: Registration :----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Various Inputs         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Frags Speller :---------|-~__________________________________________________|
Frags_Checker = "!Kills"                                             --~ Say This Spell to Check, How Many of Your Frags ?
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Spots & Directions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Temple.Spot :-----------|-~__________________________________________________|
Temple_X_Axis = 32787                                                --~ {X-Point} of the Temple Teleport Position Spot
Temple_Y_Axis = 31276                                                --~ {Y-Point} of the Temple Teleport Position Spot
Temple_Z_Axis = 7                                                    --~ {Z-Point} of the Temple Teleport Position Spot
-- - - - - - - - - -- ~--------------------: Temple.Direction :------|-~__________________________________________________|
Temple_Step_Direction  = "NORTH"                                     --~ Self.Step Direction {NORTH, SOUTH, EAST, WEST}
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
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Quiver              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
Minimizer = true                                                    --~ Minimize the Quiver if it is opened or not.
Quiver = "Red Quiver"                                               --~ The Quiver name.
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Backpacks :------------|-~___________________________________________________|
Arrow_Backpack_1 = "Backpack of Holding"                            --~ Arrow_Backpack name, BP_1, The First Backpack.
Arrow_Backpack_2 = "Fur Backpack"                                   --~ Arrow_Backpack name, BP_2, The Second Backpack.
Bolt_Backpack    = "Mushroom Backpack"                              --~ Bolt_Backpack name, BP_3.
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
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Johny Checker         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Sample_Item_ID_1  = 10316                                            --~ Unholy Bone
Sample_Item_ID_2  = 6299                                             --~ Death Ring
Sample_Item_ID_3  = 7407                                             --~ Haunted Blade
Sample_Item_ID_4  = 3026                                             --~ White Pearl
Sample_Item_ID_5  = 7382                                             --~ Demonrage Sword
Sample_Item_ID_6  = 3324                                             --~ Skull Staff
Sample_Item_ID_7  = 5741                                             --~ Skull Helmet
Sample_Item_ID_8  = 3027                                             --~ Black Pearl
Sample_Item_ID_9  = 3016                                             --~ Ruby Necklace
Sample_Item_ID_10 = 3428                                             --~ Tower Shield
Sample_Item_ID_11 = 5479                                             --~ Cat's Paw
Sample_Item_ID_12 = 7388                                             --~ Vile Axe
Sample_Item_ID_13 = 3364                                             --~ Golden Legs
Sample_Item_ID_14 = 3554                                             --~ Steel Boots
Sample_Item_ID_15 = 9058                                             --~ Gold Ingot
Sample_Item_ID_16 = 7412                                             --~ Butcher's Axe
Sample_Item_ID_17 = 3567                                             --~ Blue Robe
Sample_Item_ID_18 = 11446                                            --~ Hair of a Banshee
Sample_Item_ID_19 = 10420                                            --~ Petrified Scream
Sample_Item_ID_20 = 3017                                             --~ Silver Brooch
Sample_Item_ID_21 = 811                                              --~ Terra Mantle
Sample_Item_ID_22 = 5954                                             --~ Demon Horn
Sample_Item_ID_23 = 3032                                             --~ Small Emerald
Sample_Item_ID_24 = 3320                                             --~ Fire Axe
Sample_Item_ID_25 = 3284                                             --~ Ice Rapier
Sample_Item_ID_26 = 3055                                             --~ Platinum Amulet
Sample_Item_ID_28 = 3063                                             --~ Gold Ring
Sample_Item_ID_29 = 3414                                             --~ Mastermind Shield
Sample_Item_ID_30 = 3281                                             --~ Giant Sword
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Potions Refiller      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Great_Mana_ID = 238                                                  --~ Great Mana Potion.
Spirit_ID = 7642                                                     --~ Great Spirit Potion.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Self Mana Percent       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_Percent = 100                                                   --~ Minimun amount of mana percentage ratio to cast.
--________________________________________________________________________________________________________________________|
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Crystal Backpack"                                         --~ A1_:  Main
A2_BP   = "Purple Backpack"                                          --~ A2_:  Thunderstorm Runes
A3_BP   = "Brocade Backpack"                                         --~ A3_:  Dwarven Rings
A4_BP   = "Jewelled Backpack"                                        --~ A4_:  Energy Rings
A5_BP   = "Backpack of Holding"                                      --~ A5_:  Diamond Arrows_1
A6_BP   = "Fur Backpack"                                             --~ A6_:  Diamond Arrows_2
A7_BP   = "Mushroom Backpack"                                        --~ A7_:  Spectral Bolts
A8_BP   = "Beach Backpack"                                           --~ A8_:  Potions
Num_BPs = 9                                                          --~ Number of Backpacks (+1 For Quiver)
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
        {A6_BP, true},
        {A7_BP, true},
        {A8_BP, true})

        wait (200, 500)
        Module.Start ('Quiver Opener')
        Module.Start ('Quiver Suppliments')
    end
end)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Intro Functions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
print("Pits of Inferno (POI)_Pluga_3 [RP.300+]-[Hard]"
.. "\n-----------------------"
.. "\n\nMain     = "..Main_BP..""
.. "\nTHU.Runes  = "..A2_BP..""
.. "\nD.Rings    = "..A3_BP..""
.. "\nE.Rings    = "..A4_BP..""
.. "\nD.Arrows_1 = "..A5_BP..""
.. "\nD.Arrows_2 = "..A6_BP..""
.. "\nS.Bolts    = "..A7_BP..""
.. "\nPotions    = "..A8_BP.."")
Self.Say (Self_Blesser_Spell)
Self.Say (Frags_Checker)
if  #Container.GetAll() >= Num_BPs
	then
	print ("Backpacks were opened Successfully")
else
end
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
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
------------~ P <--------------| Reach_Depot     |----------------------|
        elseif Label == "Reach_Depot"
                then
                print ("Attempt to Reach a Depot\nSuccessfully ..")
------------~ P <--------------| Deposit_Items   |----------------------|
        elseif Label == "Deposit_Items"
                then
            print ("Depositing your items, Please wait..")
--_______________________________________________________________________--
------------> F ~--------------| CH Supplies &_2 |----------------------|
        elseif Label == "CH Supplies"
            or Label == "CH Supplies_2"
            then
            print ("Checking your Supplies, Please wait..")
            wait (500)
            Walker.Stop()
            if Self.ItemCount (Mana_ID) < (Buy_Mana - 10)
            	then
            	print ("Low Potions, Going back to buy Potions")
                wait (500)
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
                		wait (500)
                        gotoLabel ("Way to NPC_A")
                        print ("On way to the NPC Ammunition, Going ..")
                        Walker.Start()
                    else
                    	print ("Sufficient Supplies, Skipped Refilling")
                    	wait (500)
                    	gotoLabel("Way to Hunt")
                    	print ("On way to the Hunting now, Going ..")
                    	Walker.Start()
                    end
------------> F ~--------------| Supplies C_1    |----------------------|
        elseif Label == "Supplies C_1"
        	then
        	Walker.Stop()
        	if (Self.ItemCount(Mana_ID)   < Buy_Mana)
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
                then
                Self.SayToNpc ({"hi", "trade"}, 100)
                if (Self.ItemCount(Mana_ID) < Buy_Mana)
                    then
                    Self.ShopBuyItem(Mana_ID, 50)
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
                    Self.ShopBuyItem(Rune1_ID, 100)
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
                    Self.ShopBuyItem(Ammo1_ID, 200)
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
            Walker.Start()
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
------------> F ~--------------| CH Johny        |----------------------|
        elseif Label == "CH Johny"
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
                or Self.ItemCount (Sample_Item_ID_28) >= 1
                or Self.ItemCount (Sample_Item_ID_29) >= 1
                or Self.ItemCount (Sample_Item_ID_30) >= 1
                then
                gotoLabel("Johny")
            end
--_______________________________________________________________________--
------------~ P <--------------| Way to Bank     |----------------------|
        elseif Label == "Way to Bank"
        	then
        	print ("On way to the Bank, Going ..")
--_______________________________________________________________________--
------------> F ~--------------| Pathfinder C    |----------------------|
        elseif Label == "Pathfinder C"
            then
            loadSettings ("Pathfinder Clear", "Pathfinder")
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
            	Targeting.Stop()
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
-----------------------------------------------------| Temple Spot          |---------------------------------------------|
Module.New ('Temple Spot',          function(Module)
    if      Self.Position().x == Temple_X_Axis
        and Self.Position().y == Temple_Y_Axis
        and Self.Position().z == Temple_Z_Axis
        then
        Self.Say (Self_Blesser_Spell)
        gotoLabel("Temple")
        Self.Step (Temple_Step_Direction)
        Walker.Start()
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
            Main_Backpack:MoveItemToContainer(spot, Container.New(A8_BP):Index())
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
    local items = {Ammo1_ID} -- Diamond Arrow Backpack_1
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
-----------------------------------------------------| Ammunition Sorter_2  |---------------------------------------------|
Module.New ("Ammunition Sorter_2",  function(Module)
    local items = {Ammo1_ID} -- Diamond Arrow Backpack_2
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
-----------------------------------------------------| Ammunition Sorter_3  |---------------------------------------------|
Module.New ("Ammunition Sorter_3",  function(Module)
    local items = {Ammo2_ID} -- Spectral Bolt Backpack
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
        do

        if (table.contains(items, item.id))
            then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A7_BP):Index())
            break
        end
    end
    Module:Delay (100) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| E.Rings Sorter       |---------------------------------------------|
Module.New ("E.Ring Sorter",        function(Module)
    local items = {3051} --~ Energy Rings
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
-----------------------------------------------------| D.Rings Sorter       |---------------------------------------------|
Module.New ("D.Ring Sorter",        function(Module)
    local items = {3097} --~ Dwarven Rings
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
-----------------------------------------------------| Quiver Suppliments_1 |---------------------------------------------|
Module.New("Quiver Suppliments_1",  function(Module)
    local BP_1 = Container(Arrow_Backpack_1)
    local Quiver_BP = Container(Quiver)

    for spot, item in BP_1:iItems()
    do
        if (table.contains(Arrow_ID, item.id))
            and Automaion_State
            then
                if Self.ItemCount(Arrows_ID, Quiver, false) <= 90 and Automaion_State
                    then
                        BP_1:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end
                    wait (100)
                end
            end
        end)
-----------------------------------------------------| Quiver Suppliments_2 |---------------------------------------------|
Module.New("Quiver Suppliments_2",  function(Module)
    local BP_2 = Container(Arrow_Backpack_2)
    local Quiver_BP = Container(Quiver)

    for spot, item in BP_2:iItems()
    do
        if (table.contains(Arrow_ID, item.id))
            and Automaion_State
            then
                if Self.ItemCount(Arrows_ID, Quiver, false) <= 90 and Automaion_State
                    then
                        BP_2:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end
                    wait (100)
                end
            end
        end)
-----------------------------------------------------| Quiver Suppliments_3 |---------------------------------------------|
Module.New("Quiver Suppliments_3",  function(Module)
    local BP_3 = Container(Bolt_Backpack)
    local Quiver_BP = Container(Quiver)

    for spot, item in BP_3:iItems()
    do
        if (table.contains(Bolt_ID, item.id))
            and Automaion_State
            then

                if Self.ItemCount(Bolts_ID, Quiver, false) <= 90 and Automaion_State
                    then
                        BP_3:MoveItemToContainer(spot, Container.New(Quiver):Index(), 1, 100)
                    end
                    wait (100)
                end
            end
        end)
-----------------------------------------------------| Potions Refiller_3   |---------------------------------------------|
Module.New ('Potions Refiller_3',   function(Module)
    if --Self.TargetID() == 0
        #Self.GetTargets(9) <= 3
        and Mana_Percent > (( Self.Mana() * 100 ) / Self.MaxMana())
        then
            if Self.ItemCount (Great_Mana_ID) >= (1)
                then
                    Self.UseItemWithMe(Great_Mana_ID)
                end

            if Self.ItemCount (Spirit_ID) >= (1)
                then
                    Self.UseItemWithMe(Spirit_ID)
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
