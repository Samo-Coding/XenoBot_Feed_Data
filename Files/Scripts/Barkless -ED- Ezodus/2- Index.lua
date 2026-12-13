--[[

Supplies Index:
__________________]]
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Mana   = 300                                                     --~ Amount of Manas to Buy
Mana_ID    = 23373                                                   --~ Ultimate Mana Potion

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Health = 0                                                       --~ Amount of Healths to Buy
Health_ID  = 00000                                                   --~ Undefined {Health_ID}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Rune (1)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Rune1  = 1900                                                    --~ Amount of First Type of Runes to Buy
Rune1_ID   = 3175                                                    --~ Stone Shower Rune

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Runt (2)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Rune2  = 0                                                       --~ Amount of Second Type of Runes to Buy
Rune2_ID   = 00000                                                   --~ Undefined {Rune2_ID}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (1)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Ammo1  = 0                                                       --~ Amount of First Type of Ammunition to Buy
Ammo1_ID   = 00000                                                   --~ Undefined {Ammo1_ID}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Ammunition (2)         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Ammo2  = 0                                                       --~ Amount of Second Type of Ammunition to Buy
Ammo2_ID   = 00000                                                   --~ Undefined {Ammo2_ID}


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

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
Looter.Stop()                                                        --~ Set {Looter}    Option Enabled, else set to .Stop
-- - - - - - - - - -- ~--------------------: Registration :----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Various Inputs         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|

-- - - - - - - - - -- ~--------------------: Frags Speller :---------|-~__________________________________________________|
Frags_Checker   = "!Kills"                                           --~ Say This Spell to Check, How Many of Your Frags ?

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Spots & Directions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|

-- - - - - - - - - -- ~--------------------: Temple.Spot :-----------|-~__________________________________________________|
Temple_X_Axis = 33217                                                --~ {X-Point} of the Temple Teleport Position Spot
Temple_Y_Axis = 31814                                                --~ {Y-Point} of the Temple Teleport Position Spot
Temple_Z_Axis = 8                                                    --~ {Z-Point} of the Temple Teleport Position Spot
-- - - - - - - - - -- ~--------------------: Temple.Direction :------|-~__________________________________________________|
Temple_Step_Direction  = "SOUTH"                                     --~ Self.Step Direction {NORTH, SOUTH, EAST, WEST}
-- - - - - - - - - -- ~--------------------: Lose PZ :---------------|-~__________________________________________________|
Lose_PZ_Turn_Direction = "SOUTH"                                     --~ Self.Turn Direction {NORTH, SOUTH, EAST, WEST}


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Auto Blesser          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Self_Blessing = true                                                 --~ Do {Self_Blesser_Spell} Every {Blesser_Time_Delay}
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Self_Blesser_Spell = "!bless"                                        --~ Perform Blessing by Casting This Spell
Blesser_Time_Delay = 60000                                           --~ Every 1 Minute
Cash_Withdrawing   = "50000"                                         --~ Amount of Cash Money to withdraw for Blessing


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Special VIP Boots       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
VIP_Boots    = true                                                  --~ Permanent Equipping of {VIP_Boots_ID}
VIP_Boots_ID = 3246                                                  --~ Boots of Waterwalking
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: If you turned this option true, Then you'll have to turn all the below {Soft Boots} options to OFFset {False}.


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Soft Boots           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Always_Wearing     = true                                            --~ Equip.Soft if {Not.in.PZ} / Equip.Normal if {In.PZ}
Normal_Boots_ID    = 3079                                            --~ Boots of Haste
Inst_Soft_Dequiper = false                                           --~ Instantaneously E/Dequiper to Avoid -> Soft-Freeze
-- - - - - - - - - -- ~--------------------: Method :----------------|-~__________________________________________________|
Traveling_Repair   = true                                            --~ Recharge Soft Boots by Travelling Through Boat
Self_Say_Repair    = false                                           --~ Recharge Soft Boots by Casting {Self_Repair_Spell}
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
Self_Repair_Spell  = "!SoftBoots"                                    --~ Recharge Soft Boots by Casting This Word
NPC_Reharge_Spell  = "soft"                                          --~ {NPC_Soft_Boots} Charging Conversation Word
Cash_Withdrawing_2 = "10000"                                         --~ Amount of Cash Money to withdraw for Charging


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Amulets & Necklaces      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Equip_Amulet  = true                                                 --~ Equip Amulets ?
Normal_A_ID   = 7532                                                 --~ Koshei's Ancient Amulet 
-- - - - - - - - - -- ~--------------------: Amulet.IDs :------------|-~__________________________________________________|
Amulet_ID     = 99999                                                --~ Undefined Amulet_ID
Equipped_A_ID = 99999                                                --~ Undefined {Equipped_A_ID}
-- - - - - - - - - -- ~--------------------: Stone.Skin.Amulet :-----|-~__________________________________________________|
Auto_SSA = true                                                      --~ Equip SSA if HP% <= {Equiper_SSA_HP}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
Equiper_SSA_HP  = 55                                                 --~ HP% Percent to Equip {SSA} {Stone Skin Amulet}
Dequiper_SSA_HP = 70                                                 --~ HP% Percent to Equip {Normal_A_ID}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Don't let any those above IDs are empty, you if you don't have a specific item, just put NINEs -> 99999 (Infinity).
--NOTE: Remove its module if you won't use amulets.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Summon             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Grovebeast = true                                                    --~ Auto Summon Grovebeast for Druids.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Crown Backpack"                                           --~ A1_:  Main
A2_BP   = "Blue Backpack"                                            --~ A2_:  Energy Rings
A3_BP   = "Grey Backpack"                                            --~ A3_:  SSA
A4_BP   = "Camouflage Backpack"                                      --~ A4_:  Runes
A5_BP   = "Purple Backpack"                                          --~ A5_:  Potions
Num_BPs = 5                                                          --~ Number of Backpacks
-- - - - - - - - - -- ~--------------------: Next.Backpack.Opener :--|-~__________________________________________________|
Next_Backpack_Opener = false                                         --~ Auto Open Next Backpacks {Loot, Stackable} ?
Next_Opener_In_PZ    = false                                         --~ Auto Open Next Backpack in Protection Zone Too ?
-- - - - - - - - - - - - - |                                         --~--------------------------------------------------|
Hotkey_2 = 46                                                        --~ {Delete.Button} NO.46 {Registered.Hotkey} Enabled
-- - - - - - - - - -- ~--------------------: Inside.BP.Opener     :--|-~__________________________________________________|
Inside_SSA_BP_Opener = true                                         --~ Auto Open Next.Inside SSA Backpack ? if Last
Inside_A_BP_Opener   = false                                        --~ Auto Open Next.Inside Amulets Backpack ? if Last
Inside_R_BP_Opener   = true                                         --~ Auto Open Next.Inside Rings Backpack ? if Last
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: You can disable a  input backpack by making it like a comment or delete it.
--NOTE: You have to edit the below {Backpacks Configuration} Module, as well the {Intro Function} too.
--NOTE: You have to change those Sorter.Modules -> {Loots, Stackables, Potions, Runes, Ammunition} to NO# of BP -> A#_BP.
--NOTE: There are 3 modules depend on this {Num_BPs} number of backpacks, So they won't be executed if not equal too it.
--NOTE: Backpacks should be all in the same kind & type, Example: Loot backpacks, should be all the same kind of.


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
        {A5_BP, true})

        wait (200, 500)

        elseif #Container.GetAll() >= Num_BPs
        	then
        	Module.Start ('Equipments')
        end
        end)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Intro Functions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
print("Ab'Dendriel Barkless [ED.250+]"
.. "\n-----------------------"
.. "\n\nMain  = "..Main_BP..""
.. "\nE.Rings = "..A2_BP..""
.. "\nSSA     = "..A3_BP..""
.. "\nRunes   = "..A4_BP..""
.. "\nPotions = "..A5_BP.."")
wait (3000)

Self.Say (Self_Blesser_Spell)
wait (100)

print ("Auto { Self_Blessing }\nWas performed for first execution\nNow, You have got full blessing")
wait (4000)

print ("Registered.Hotkey:\n{ Gold_Changer } Enabled by default\nPress: INSERT.Key to control")
wait (4000)

print ("Registered.Hotkey:\n{ Next_Backpack_Opener }\nPress: DELETE.Key to control")
wait (4000)

print ("Anti Red-Skull System Notes\nPlease, Make Sure that\nYour current frags are lower than\nThe frags that you set in settings")
wait (500)

Self.Say (Frags_Checker)
wait (6500)

print ("Created By:  { Samoxx }")
wait (4000)

if  #Container.GetAll() >= Num_BPs
	then
	print ("Backpacks were opened Successfully")
else
end

print ("Starting Walker ..")
wait (1000)

Walker.Start()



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
		wait (1500)
------------~ P <--------------| Depot           |----------------------|
        elseif Label == "Depot"
        	then
        	print ("Trying to reach a depot")
            wait (1500)
------------> F ~--------------| Set_Backpacks   |----------------------|
        elseif Label == "Set_Backpacks"
        	then
        	Self.CloseContainers()
        	
        	print ("Resetting your Backpacks, Please wait..")
            wait (1500)
------------> F ~--------------| Soft Boots      |----------------------|
        elseif Label == "Soft Boots"
        	then
        	print ("Checking your Soft Boots")
        	wait (1500)

        	if Traveling_Repair
        		and Self.ItemCount (6530) > 0
        		then
                print ("Soft Boots is worn, Going to Recharge")
                wait (1500)

                gotoLabel ("Way to Boat")

                print ("On way to the Boat, Going ..")

            else
            	print ("Skipped Soft Boots Charging")
            	wait(1500)

            	gotoLabel ("CH Supplies")
            end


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

                elseif Self.ItemCount (Rune1_ID) < (Buy_Rune1 - 10)
                	or Self.ItemCount (Rune2_ID) < (Buy_Rune2 - 10)
                	then
                	print ("Low Runes, Going back to buy Runes")
                	wait (1500)

                	gotoLabel ("Way to NPC_R")

                	print ("On way to the NPC Runes, Going ..")

                	Walker.Start()

                	elseif Self.ItemCount (Ammo1_ID) < (Buy_Ammo1 - 10)
                		or Self.ItemCount (Ammo2_ID) < (Buy_Ammo2 - 10)
                		then
                		print ("Low Ammunition\nGoing back to buy Ammunition")
                		wait (1500)

                        gotoLabel ("Way to NPC_A")

                        print ("On way to the NPC Ammunition, Going ..")

                        Walker.Start()

                    else
                    	print ("Sufficient Supplies, Skipped Refilling")
                    	wait (1500)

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
------------> F ~--------------| CH Soft Boots   |----------------------|
        elseif Label == "CH Soft Boots"
        	then
        	print ("Checking for Another Soft Boots ..")
        	wait (1500)

        	Walker.Stop()

        	if Self.ItemCount (6530) > 0
        		then
        		print ("Found a worn Soft Boots, Recharging ..")
                wait (1500)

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

            local Items_List = {Vials= {"Empty Potion Flask"}}

            if (Self.ItemCount(283) > 0)
                or (Self.ItemCount(284) > 0)
                or (Self.ItemCount(285) > 0)
                then

                Self.SayToNpc ({"hi", "trade"}, 100)

                for i = 1, #Items_List.Vials
                    do
                    wait(150, 200)
                    Self.ShopSellAllItems(283)
                    wait(150, 200)
                    Self.ShopSellAllItems(284)
                    wait(150, 200)
                    Self.ShopSellAllItems(285)
                end
            end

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
                    Self.ShopBuyItem(Health_ID, 100)
                end

            end

            Walker.Start()
------------> F ~--------------| NPC_Runes     |----------------------|
        elseif Label == "NPC_Runes"
            then
            print ("Buying Runes now, Please wait..")

            Walker.Stop()

            if     (Self.ItemCount(Rune1_ID ) < Buy_Rune1)
                then
                Self.SayToNpc ({"hi", "trade"}, 100)
                

                if (Self.ItemCount(Rune1_ID) < Buy_Rune1)
                    then
                    Self.ShopBuyItem(Rune1_ID, 100)
                end
            end

            Walker.Start()
------------> F ~--------------| NPC_Soft_Boots  |----------------------|
        elseif Label == "NPC_Soft_Boots"
        	then
        	print ("Charging Soft Boots now, Please wait..")

        	Walker.Stop()
        	--Walker.Delay (10000)

        	Self.SayToNpc ({"hi", NPC_Reharge_Spell, "yes"}, 100)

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
            wait (1500)

            Walker.Stop()

            gotoLabel ("Start_Hunt")

            Walker.Start()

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
-----------------------------------------------------| Blesser              |---------------------------------------------|
Module.New ('Blesser',              function(Module)
    if Self_Blessing
        then
        Self.Say (Self_Blesser_Spell)
    end
    Module:Delay (Blesser_Time_Delay)
    end)
-----------------------------------------------------| Special VIP Boots    |---------------------------------------------|
Module.New ('VIP Boots',            function(Module)
    if VIP_Boots
        and Self.ItemCount (VIP_Boots_ID) > 0
        and Self.Feet().id ~= VIP_Boots_ID
        then
        Self.Equip (VIP_Boots_ID, "feet")

        print ("Special { VIP_Boots } was equipped Successfully")
        end
        end)
-----------------------------------------------------| Always Wearing       |---------------------------------------------|
Module.New ('Always Wearing',       function(Module)

    if Always_Wearing
        and not Self.isInPz()
        and Self.ItemCount (6529) > 0 -- OFF_ID
        and Self.Feet().id ~= 3549 -- ON_ID
        then
        Self.Dequip ("feet", Main_BP)

        wait (1000) --~ Dealy, Elasticity

        Self.Equip(6529, "feet") -- OFF_ID

        print ("The { Soft_Boots } was equipped Successfully")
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

        print ("The { Soft_Boots } was dequipped Successfully")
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
-----------------------------------------------------| Inside.SSA BP Opener |---------------------------------------------|
Module.New ('Inside.SSA BP Opener', function(Module)
	local SSA_Backpack = Container.New(A3_BP)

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
	local Rings_Backpack = Container.New(A2_BP)

	if Self.ItemCount(3051) < 1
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
            Main_Backpack:MoveItemToContainer(spot, Container.New(A5_BP):Index())
            break
        end
    end
    end)
-----------------------------------------------------| Runes Sorter         |---------------------------------------------|
Module.New ("Runes Sorter",         function(Module)
    local items = {Rune1_ID, Rune2_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A4_BP):Index())
            break
        end
    end
    end)
-----------------------------------------------------| Grovebeast           |---------------------------------------------|
Module.New ('Grovebeast',           function(Module)
    if Grovebeast
    	and not Self.isInPz()
        and Self.Mana() >= 3000
        and Self.CanCastSpell ("Utevo Gran Res Dru")
        then
        Self.Cast ("Utevo Gran Res Dru")
    end
    Module:Delay (10000)
    end)