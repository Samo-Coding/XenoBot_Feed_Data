--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Mana   = 1100                                                    --~ Amount of Manas to Buy
Mana_ID    = 237                                                     --~ Strong Mana Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Health = 300                                                     --~ Amount of Healths to Buy
Health_ID  = 7643                                                    --~ Ultimate Health Potion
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
Frags_Checker   = "!kills"                                           --~ Say This Spell to Check, How Many of Your Frags ?
-- - - - - - - - - -- ~--------------------: Special NPC Dialogue :--|-~__________________________________________________|
NPC_Dialogue = true                                                  --~ NPC_Dialogue Functionality Performance
W1, W2, W3, W4, W5 = "hi", "Report", "Task", "Drakens", "yes"        --~ Words Conservation for {NPC_Dialogue}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Spots & Directions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Temple.Spot :-----------|-~__________________________________________________|
Temple_X_Axis = 33213                                                --~ {X-Point} of the Temple Teleport Position Spot
Temple_Y_Axis = 32454                                                --~ {Y-Point} of the Temple Teleport Position Spot
Temple_Z_Axis = 1                                                    --~ {Z-Point} of the Temple Teleport Position Spot
-- - - - - - - - - -- ~--------------------: Temple.Direction :------|-~__________________________________________________|
Temple_Step_Direction  = "NORTH"                                     --~ Self.Step Direction {NORTH, SOUTH, EAST, WEST}
-- - - - - - - - - -- ~--------------------: Lose PZ :---------------|-~__________________________________________________|
Lose_PZ_Turn_Direction = "NORTH"                                     --~ Self.Turn Direction {NORTH, SOUTH, EAST, WEST}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Auto Blesser          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Self_Blessing = true                                                 --~ Do {Self_Blesser_Spell} Every {Blesser_Time_Delay}
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Self_Blesser_Spell = "!bless"                                        --~ Perform Blessing by Casting This Spell
Blesser_Time_Delay = 60000                                           --~ Every 1 Minute
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Soft Boots           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Always_Wearing     = false                                           --~ Equip.Soft if {Not.in.PZ} / Equip.Normal if {In.PZ}
Normal_Boots_ID    = 13997                                           --~ Depth Calcei
-- - - - - - - - - -- ~--------------------: Method :----------------|-~__________________________________________________|
Traveling_Repair   = false                                           --~ Recharge Soft Boots by Travelling Through Boat
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
NPC_Reharge_Spell  = "soft"                                          --~ {NPC_Soft_Boots} Charging Conversation Word
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Amulets & Necklaces      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Equip_Amulet  = true                                                 --~ Equip Amulets ?
Normal_A_ID   = 27565                                                --~ Foxtail Amulet
-- - - - - - - - - -- ~--------------------: Amulet.IDs :------------|-~__________________________________________________|
Amulet_ID     = 99999                                                --~ Undefined Amulet_ID
Equipped_A_ID = 99999                                                --~ Undefined {Equipped_A_ID}
-- - - - - - - - - -- ~--------------------: Stone.Skin.Amulet :-----|-~__________________________________________________|
Auto_SSA = true                                                      --~ Equip SSA if HP% <= {Equiper_SSA_HP}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
Equiper_SSA_HP  = 55                                                 --~ HP% Percent to Equip {SSA} {Stone Skin Amulet}
Dequiper_SSA_HP = 70                                                 --~ HP% Percent to Equip {Normal_A_ID}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|              Rings             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Equip_Ring  = true                                                   --~ Equip Rings ?
Normal_R_ID = 25698                                                  --~ Butterfly Ring
-- - - - - - - - - -- ~--------------------: Name.List :-------------|-~__________________________________________________|
Names_List ={                                                        --~ Chracters' Names List
{Ring_1_List = 'Samoxx', 'Samox', 'Samoxx Knight',},                 --~ Chracters' Names of {Ring_1_Equiper}
{Ring_2_List = '', '', '',}}                                         --~ Chracters' Names of {Ring_2_Equiper}
-- - - - - - - - - -- ~--------------------: Rings'.IDs :------------|-~__________________________________________________|
Ring_1_ID = 3091                                                     --~ Sword Ring
-- - - - - - - - - -- ~--------------------: Special.Rings :---------|-~__________________________________________________|
Energy_Ring  = false                                                 --~ Equip Energy Ring if HP% <= {Safer_Energy_Ring_HP}
Dwarven_Ring = false                                                 --~ Equip Dwarven Ring while Leaving Hunt
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
Safer_Energy_Ring_HP    = 40                                         --~ HP% Percent to Equip Energy Ring
Dequiper_Energy_Ring_HP = 70                                         --~ HP% Percent to Unequip Energy Ring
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
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Special Weapon        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Special_Weapon_ID = 27651                                            --~ Gnome Sword
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Expedition Backpack"                                      --~ A1_:  Main
A2_BP   = "Red Backpack"                                             --~ A2_:  Loot
A3_BP   = "Blue Backpack"                                            --~ A3_:  Stackables
A4_BP   = "Orange Backpack"                                          --~ A4_:  Sword Rings
A5_BP   = "Grey Backpack"                                            --~ A5_:  SSA
A6_BP   = "Dragon Backpack"                                          --~ A6_:  Potions
Num_BPs = 6                                                          --~ Number of Backpacks
-- - - - - - - - - -- ~--------------------: Next.Backpack.Opener :--|-~__________________________________________________|
Next_Backpack_Opener = true                                          --~ Auto Open Next Backpacks {Loot, Stackable} ?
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
        {A6_BP, true})

        wait (200, 500)

        elseif #Container.GetAll() >= Num_BPs
        	then
        	Module.Start ('Equipments')
        end
        end)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Intro Functions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
print("Drakens Wall Special [EK.300+]"
.. "\n-----------------------"
.. "\n\nMain     = "..Main_BP..""
.. "\nLoot       = "..A2_BP..""
.. "\nStackable  = "..A3_BP..""
.. "\nRings      = "..A4_BP..""
.. "\nSSA        = "..A5_BP..""
.. "\nPotions    = "..A6_BP.."")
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
------------> F ~--------------| Set_Backpacks   |----------------------|
        elseif Label == "Set_Backpacks"
        	then
        	Self.CloseContainers()
        	
        	print ("Resetting your Backpacks, Please wait..")
------------~ P <--------------| Deposit_Items   |----------------------|
        elseif Label == "Deposit_Items"
        	then
            print ("Depositing your items, Please wait..")
------------> F ~--------------| Soft Boots      |----------------------|
        elseif Label == "Soft Boots"
        	then
        	print ("Checking your Soft Boots")

        	if Traveling_Repair
        		and Self.ItemCount (6530) > 0
        		then
                print ("Soft Boots is worn, Going to Recharge")
                gotoLabel ("Way to Boat")
                print ("On way to the Boat, Going ..")
            else
            	print ("Skipped Soft Boots Charging")
            	gotoLabel ("CH Supplies")
            end
--_______________________________________________________________________--
------------> F ~--------------| CH Supplies &_2 |----------------------|
        elseif Label == "CH Supplies"
            or Label == "CH Supplies_2"
            then
            print ("Checking your Supplies, Please wait..")
            Walker.Stop()
            if Self.ItemCount (Mana_ID) < (Buy_Mana - 10)
            	or Self.ItemCount (Health_ID) < (Buy_Health - 10)
            	then
            	print ("Low Potions, Going back to buy Potions")
                gotoLabel ("Way to NPC_P")
                print ("On way to the NPC Potions, Going ..")
                Walker.Start()
            else
        	print ("Sufficient Supplies, Skipped Refilling")
            gotoLabel("Way to Hunt")
            print ("On way to the Hunting now, Going ..")
            Walker.Start()
        end
------------> F ~--------------| Supplies Count  |----------------------|
        elseif Label == "Supplies C_1"
        	then
        	Walker.Stop()
        	if (Self.ItemCount(Mana_ID)   < Buy_Mana)
        		or (Self.ItemCount(Health_ID) < Buy_Health)
        		then
        			gotoLabel("NPC_Potions")
        		end
        	Walker.Start()
------------> F ~--------------| CH Soft Boots   |----------------------|
        elseif Label == "CH Soft Boots"
        	then
        	print ("Checking for Another Soft Boots ..")
        	Walker.Stop()
        	if Self.ItemCount (6530) > 0
        		then
        		print ("Found a worn Soft Boots, Recharging ..")
                gotoLabel ("NPC_Soft_Boots")
            else
            	print ("Done Charging\nOn way back to the Boat, Going ..")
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
                    Self.ShopBuyItem(Mana_ID, 50)
                end

                if (Self.ItemCount(Health_ID) < Buy_Health)
                    then
                    Self.ShopBuyItem(Health_ID, 50)
                end

            end

            Walker.Start()
------------> F ~--------------| NPC_Soft_Boots  |----------------------|
        elseif Label == "NPC_Soft_Boots"
        	then
        	print ("Charging Soft Boots now, Please wait..")
        	Walker.Stop()
        	Self.SayToNpc ({"hi", NPC_Reharge_Spell, "yes"}, 100)
        	Walker.Start()
------------> F ~--------------| NPC_Dialogue    |----------------------|
        elseif Label == "NPC_Dialogue"
            then
                if NPC_Dialogue
                then
                    print ("Talking a Special Dialogue now,\nPlease wait..")
                    Walker.Stop()
                    Self.SayToNpc ({W1, W2, W3, W4, W5}, 100)
                    Walker.Start()
                end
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
------------> F ~--------------| Ghost Checker   |----------------------|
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
------------~ P <--------------| Ghost Ship      |----------------------|
        elseif Label == "Ghost Ship"
            then
            print ("Ghost Ship Detected ..")
------------~ P <--------------| Skipped Ghost   |----------------------|
        elseif Label == "Skipped Ghost"
            then
            print ("Skipped Ghost Ship Checking ..")
---------------------------------------------------------------------------
------------> F ~--------------| Ghost Checker_2 |----------------------|
        elseif Label == "Ghost Checker_2"
            then
            if      Self.Position().x == 33289
                and Self.Position().y == 32481
                and Self.Position().z == 6
                then
                Walker.Stop()
                gotoLabel ("Skipped Ghost_2")
                Walker.Start()
            else
                Walker.Stop()
                gotoLabel ("Ghost Ship_2")
                Walker.Start()
            end
------------~ P <--------------| Ghost Ship_2    |----------------------|
        elseif Label == "Ghost Ship_2"
            then
            print ("Ghost Ship Detected ..")
------------~ P <--------------| Skipped Ghost_2 |----------------------|
        elseif Label == "Skipped Ghost_2"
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
------------> F ~--------------| Lost Special    |----------------------|
        --[[elseif Label == "Lost"
            then
            	while Self.Weapon().id == Special_Weapon_ID
            		do Self.Dequip ("weapon", Main_BP)
            		end
            		print ("Dequip your Weapon ..")]]
------------> F ~--------------| Lose PZ         |----------------------|
        elseif Label == "Lose PZ"
        	then
        	print ("Losing PZ, Please wait..")
            wait (1500)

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
-----------------------------------------------------| Blesser              |---------------------------------------------|
Module.New ('Blesser',              function(Module)
    if Self_Blessing
        then
        Self.Say (Self_Blesser_Spell)
    end
    Module:Delay (Blesser_Time_Delay)
    end)
-----------------------------------------------------| Soft Boots           |---------------------------------------------|
Module.New ('Soft Boots',           function(Module)

    if Always_Wearing
        and not Self.isInPz()
        and Self.ItemCount (6529) > 0 -- OFF_ID
        and Self.Feet().id ~= 3549 -- ON_ID
        then
        Self.Dequip ("feet", Main_BP)
        Self.Equip(6529, "feet") -- OFF_ID

        print ("The [Soft Boots] was equipped Successfully")
    end

    if Always_Wearing
        and Self.ItemCount (6529) <= 0 -- OFF_ID
        and Self.ItemCount (3549) <= 0 -- ON_ID
        and Self.ItemCount (Normal_Boots_ID) >= 0
        or  Self.Feet().id == 6530 -- Worn
        or  Self.isInPz()
        then
        Self.Equip(Normal_Boots_ID, "feet")
    end

    if  Always_Wearing
        and Self.isInPz()
        and Self.Feet().id == 3549 -- ON_ID
        then
        Self.Dequip ("feet", Main_BP)

        print ("The [Soft Boots] was equipped Successfully")
    end
    end)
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
-----------------------------------------------------| Inside.SSA BP Opener |---------------------------------------------|
Module.New ('Inside.SSA BP Opener', function(Module)
	local SSA_Backpack = Container.New(A5_BP)

	if Self.ItemCount(3081) < 1
		and Inside_SSA_BP_Opener
		then
		print("SSA were not found to Equip,\nOpening the next backpack inside ..")
		
		SSA_Backpack:UseItem(SSA_Backpack:ItemCount()-1, true)
	end
	Module:Delay (1000)
	end)
-----------------------------------------------------| Inside.R BP Opener   |---------------------------------------------|
Module.New ('Inside.R BP Opener',   function(Module)
	local Rings_Backpack = Container.New(A4_BP)

	if Self.ItemCount(Ring_1_ID) < 1
		and Inside_R_BP_Opener
		then
		print("Rings were not found to Equip,\nOpening the next backpack inside ..")
		
		Rings_Backpack:UseItem(Rings_Backpack:ItemCount()-1, true)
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
            Main_Backpack:MoveItemToContainer(spot, Container.New(A6_BP):Index())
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
