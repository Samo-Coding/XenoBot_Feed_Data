--[[

Supplies Index:
__________________]]
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Mana   = 100                                                     --~ Amount of Manas to Buy
Mana_ID    = 23373                                                   --~ Ultimate Mana Potion

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Health = 0                                                       --~ Amount of Healths to Buy
Health_ID  = 00000                                                   --~ Undefined {Health_ID}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Rune (1)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Rune1  = 2000                                                    --~ Amount of First Type of Runes to Buy
Rune1_ID   = 3155                                                    --~ Sudden Death Rune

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
Looter.Start()                                                       --~ Set {Looter}    Option Enabled, else set to .Stop
-- - - - - - - - - -- ~--------------------: Registration :----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Various Inputs         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|

-- - - - - - - - - -- ~--------------------: Frags Speller :---------|-~__________________________________________________|
Frags_Checker   = "!Frags"                                           --~ Say This Spell to Check, How Many of Your Frags ?
-- - - - - - - - - -- ~--------------------: Teleporting :-----------|-~__________________________________________________|


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Spots & Directions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|

-- - - - - - - - - -- ~--------------------: Temple.Spot :-----------|-~__________________________________________________|
Temple_X_Axis = 32594                                                --~ {X-Point} of the Temple Teleport Position Spot
Temple_Y_Axis = 32745                                                --~ {Y-Point} of the Temple Teleport Position Spot
Temple_Z_Axis = 7                                                    --~ {Z-Point} of the Temple Teleport Position Spot
-- - - - - - - - - -- ~--------------------: Temple.Direction :------|-~__________________________________________________|
Temple_Step_Direction  = "SOUTH"                                     --~ Self.Step Direction {NORTH, SOUTH, EAST, WEST}
-- - - - - - - - - -- ~--------------------: Lose PZ :---------------|-~__________________________________________________|
Lose_PZ_Turn_Direction = "NORTH"                                     --~ Self.Turn Direction {NORTH, SOUTH, EAST, WEST}


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Auto Blesser          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Self_Blessing = true                                                 --~ Do {Self_Blesser_Spell} Every {Blesser_Time_Delay}
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Self_Blesser_Spell = "!bless"                                        --~ Perform Blessing by Casting This Spell
Blesser_Time_Delay = 60000                                           --~ 1 Minute
Cash_Withdrawing   = "50000"                                         --~ Amount of Cash Money to withdraw for Blessing


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Soft Boots           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Always_Wearing     = true                                            --~ Equip.Soft if {Not.in.PZ} / Equip.Normal if {In.PZ}
Normal_Boots_ID    = 3554                                            --~ Steel Boots.
-- - - - - - - - - -- ~--------------------: Method :----------------|-~__________________________________________________|
Traveling_Repair   = true                                            --~ Recharge Soft Boots by Travelling Through Boat
Self_Say_Repair    = false                                           --~ Recharge Soft Boots by Casting {Self_Repair_Spell}
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
Self_Repair_Spell  = "!SoftBoots"                                    --~ Recharge Soft Boots by Casting This Word
NPC_Reharge_Spell  = "soft"                                          --~ {NPC_Soft_Boots} Charging Conversation Word
Cash_Withdrawing_2 = "10000"                                         --~ Amount of Cash Money to withdraw for Charging


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Gold Changer          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Gold_Changer  = true                                                 --~ Perform Auto Gold Changer, Enabled By Default
Gold_Coins_ID = { [3031] = true, [3035] = true }                     --~ Is Set as Gold & Platinum Coins to Change
-- - - - - - - - - - - - - |                                         --~--------------------------------------------------|
Hotkey_1 = 45                                                        --~ {Insert.Button} NO.45 {Registered.Hotkey} Enabled

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Autoloot Sorter        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Autoloot_System = true                                               --~ Perform Autoloot Sorter System
-- - - - - - - - - -- ~--------------------: Items.Data :------------|-~__________________________________________________|
Loots_ID      = {812, 811, 3392, 3079, 8074, 3436, 814, 9302, 3428, 3381, 8052, 7386, 3369} --~ IDs of Loot items, It's Set to {A2_BP}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Those above lists are Unlimited inside its Modules, So you can add what ever you need.
--NOTE: The maximum number allowed for {Autoloo System} depend on the {OT-Server}, But normally it's set to be 20x.
--NOTE: Put an item as a reserved spot in every cascaded loots or stackables backpack, else it will moved inside the next.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Summon             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Thundergiant = true                                                  --~ Auto Summon Thundergiant for Sorcerers.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Wand of Darkness        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Wand_of_Darkness = true                                              --~ Auto Conjuring Wand of Darkness For Sorcerers.
Normal_Weapon_ID = 25700                                             --~ Dream Blossom Staff.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Rashid Checker        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=
Sample_Item_ID_1 = 811                                               --~ Terra Mantle.
Sample_Item_ID_2 = 812                                               --~ Terra Legs.
Sample_Item_ID_3 = 3436                                              --~ Medusa Shield.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Expedition Backpack"                                      --~ A1_:  Main
A2_BP   = "Orange Backpack"                                          --~ A2_:  Loot
A3_BP   = "Jewelled Backpack"                                        --~ A3_:  Rings
A4_BP   = "Backpack of Holding"                                      --~ A4_:  Supplies
Num_BPs = 4                                                          --~ Number of Backpacks
-- - - - - - - - - -- ~--------------------: Next.Backpack.Opener :--|-~__________________________________________________|
Next_Backpack_Opener = true                                          --~ Auto Open Next Backpacks {Loot, Stackable} ?
Next_Opener_In_PZ    = false                                         --~ Auto Open Next Backpack in Protection Zone Too ?
-- - - - - - - - - - - - - |                                         --~--------------------------------------------------|
Hotkey_2 = 46                                                        --~ {Delete.Button} NO.46 {Registered.Hotkey} Enabled
-- - - - - - - - - -- ~--------------------: Inside.BP.Opener     :--|-~__________________________________________________|
Inside_SSA_BP_Opener = false                                         --~ Auto Open Next.Inside SSA Backpack ? if Last
Inside_A_BP_Opener   = false                                         --~ Auto Open Next.Inside Amulets Backpack ? if Last
Inside_R_BP_Opener   = true                                          --~ Auto Open Next.Inside Rings Backpack ? if Last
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
        {A5_BP, true},
        {A6_BP, true},
        {A7_BP, true},
        {A8_BP, true},
        {A9_BP, true},
        {A10_BP, true},
        {A11_BP, true})

        wait (200, 500)

        elseif #Container.GetAll() >= Num_BPs
        	then
        	Module.Start ('Equipments')
        end
        end)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Intro Functions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
print("Banuta Surface [MS.250+]"
.. "\n-----------------------"
.. "\n\nMain     = "..Main_BP..""
.. "\nLoot       = "..A2_BP..""
.. "\nRings      = "..A3_BP..""
.. "\nSupplies   = "..A4_BP.."")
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
            --Walker.Delay (40000)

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
------------> F ~--------------| NPC_Runes       |----------------------|
        elseif Label == "NPC_Runes"
        	then
        	print ("Buying Runes now, Please wait..")

        	Walker.Stop()
        	--Walker.Delay (40000)

        	if     (Self.ItemCount(Rune1_ID) < Buy_Rune1)
        		or (Self.ItemCount(Rune2_ID) < Buy_Rune2)
        		then
        		Self.SayToNpc ({"hi", "trade"}, 100)
                
                wait(2000)

                while (Self.ItemCount(Rune1_ID) < Buy_Rune1)
                	do
                	Self.ShopBuyItemsUpTo(Rune1_ID, Buy_Rune1)

                	wait(500,800)
                end

                while (Self.ItemCount(Rune2_ID) < Buy_Rune2)
                	do
                	Self.ShopBuyItemsUpTo(Rune2_ID, Buy_Rune2)

                	wait(500,800)
                end

                wait(200, 500)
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
------------> F ~--------------| CH Rashid       |----------------------|
        elseif Label == "CH Rashid"
            then
            if Self.ItemCount (Sample_Item_ID_1) >= 1
                or Self.ItemCount (Sample_Item_ID_2) >= 1
                or Self.ItemCount (Sample_Item_ID_3) >= 1
                then
                gotoLabel("Rashid")
            end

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
-----------------------------------------------------| Blesser              |---------------------------------------------|
Module.New ('Blesser',              function(Module)
    if Self_Blessing
        then
        Self.Say (Self_Blesser_Spell)
    end
    Module:Delay (Blesser_Time_Delay)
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
-----------------------------------------------------| Loot Sorter          |---------------------------------------------|
Module.New ("Loots Sorter",         function(Module)
    local items = Loots_ID
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if Autoloot_System and (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A2_BP):Index())
            break
        end
    end
    Module:Delay (1000) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| Potions Sorter       |---------------------------------------------|
Module.New ("Potions Sorter",       function(Module)
    local items = {Mana_ID, Health_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A4_BP):Index())
            break
        end
    end
    Module:Delay (1000) --~ Dealy, Elasticity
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
    Module:Delay (1000) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| Thundergiant         |---------------------------------------------|
Module.New ('Thundergiant',         function(Module)
    if Thundergiant
    	and not Self.isInPz()
        and Self.Mana() >= 3000
        and Self.CanCastSpell ("Utevo Gran Res Ven")
        then
        Self.Cast ("Utevo Gran Res Ven")
    end
    Module:Delay (10000)
    end)
-----------------------------------------------------| Wand of Darkness     |---------------------------------------------|
Module.New ('Wand of Darkness',     function(Module)
    if Wand_of_Darkness
        and Self.Weapon().id ~= 25760
        and Self.ItemCount (25760) >= 1
        then 
        print ("Equip Wand of Darkness ..")

        Self.Equip (25760, "weapon")
        end

    if Wand_of_Darkness
        and Self.Weapon().id ~= Normal_Weapon_ID
        and Self.ItemCount (25760) ~= 1
        then
        print ("Equip Normal Weapon ..\n{ Wand or Rod }")

        Self.Equip (Normal_Weapon_ID, "weapon")
    end

    if Wand_of_Darkness
        and not Self.isInPz()
        and Self.Mana() >= 250
        and Self.Weapon().id ~= 25760
        and Self.ItemCount (25760) ~= 1
        and Self.CanCastSpell ("Exevo Gran Mort")
        then
        print ("Conjuring Wand of Darkness ..")

        Self.Cast ("Exevo Gran Mort", 250)
        end
        Module:Delay (10000) -- 10 Seconds
        end)
--________________________________________________________________________________________________________________________|
