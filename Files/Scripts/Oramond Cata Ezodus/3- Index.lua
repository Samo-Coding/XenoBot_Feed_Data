--[[

Supplies Index:
__________________]]
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Mana   = 900                                                     --~ Amount of Manas to Buy
Mana_ID    = 237                                                     --~ Strong Mana Potion

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Health = 800                                                     --~ Amount of Healths to Buy
Health_ID  = 23375                                                   --~ Supreme Health Potion

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Rune (1)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Rune1  = 0                                                       --~ Amount of First Type of Runes to Buy
Rune1_ID   = 00000                                                   --~ Undefined {Rune1_ID}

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
Frags_Checker   = "!kills"                                           --~ Say This Spell to Check, How Many of Your Frags ?
-- - - - - - - - - -- ~--------------------: Teleporting :-----------|-~__________________________________________________|
Teleport_Scroll = 00000                                              --~ ID of Temple Teleportation Item to Use.
-- - - - - - - - - -- ~--------------------: Special NPC Dialogue :--|-~__________________________________________________|
W1, W2, W3, W4, W5, W6, w7, w8 = "", "", "", "", "", "", "", ""      --~ Words Conservation for {NPC_Dialogue}


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Spots & Directions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|

-- - - - - - - - - -- ~--------------------: Temple.Spot :-----------|-~__________________________________________________|
Temple_X_Axis = 33593                                                --~ {X-Point} of the Temple Teleport Position Spot
Temple_Y_Axis = 31899                                                --~ {Y-Point} of the Temple Teleport Position Spot
Temple_Z_Axis = 6                                                    --~ {Z-Point} of the Temple Teleport Position Spot
-- - - - - - - - - -- ~--------------------: Temple.Direction :------|-~__________________________________________________|
Temple_Step_Direction  = "EAST"                                      --~ Self.Step Direction {NORTH, SOUTH, EAST, WEST}
-- - - - - - - - - -- ~--------------------: Lose PZ :---------------|-~__________________________________________________|
Lose_PZ_Turn_Direction = "SOUTH"                                     --~ Self.Turn Direction {NORTH, SOUTH, EAST, WEST}


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Auto Blesser          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Self_Blessing = true                                                 --~ Do {Self_Blesser_Spell} Every {Blesser_Time_Delay}
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Self_Blesser_Spell = "!bless"                                        --~ Perform Blessing by Casting This Spell
Blesser_Time_Delay = 60000                                           --~ 1 Minute
Cash_Withdrawing   = "50000"                                         --~ Amount of Cash Money to withdraw for Blessing


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Special VIP Boots       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
VIP_Boots    = false                                                 --~ Permanent Equipping of {VIP_Boots_ID}
VIP_Boots_ID = 3246                                                  --~ Pair of Empiric Boots
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: If you turned this option true, Then you'll have to turn all the below {Soft Boots} options to OFFset {False}.


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|              Rings             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Equip_Ring  = true                                                   --~ Equip Rings ?
Normal_R_ID = 25698                                                  --~ Butterfly Ring
-- - - - - - - - - -- ~--------------------: Name.List :-------------|-~__________________________________________________|
Names_List ={                                                        --~ Chracters' Names List
{Ring_1_List = 'Samoxx', 'Don Sambo'}}                               --~ Chracters' Names of {Ring_1_Equiper}
-- - - - - - - - - -- ~--------------------: Rings'.IDs :------------|-~__________________________________________________|
Ring_1_ID = 3091                                                     --~ Sword Ring
-- - - - - - - - - -- ~--------------------: Special.Rings :---------|-~__________________________________________________|
Energy_Ring  = false                                                 --~ Equip Energy Ring if HP% <= {Safer_Energy_Ring_HP}
Dwarven_Ring = false                                                 --~ Equip Dwarven Ring while Leaving Hunt
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
Safer_Energy_Ring_HP    = 40                                         --~ HP% Percent to Equip Energy Ring
Dequiper_Energy_Ring_HP = 70                                         --~ HP% Percent to Unequip Energy Ring
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Without setting {Energy_Ring_HP [Safer, Dequiper]} limits numbers, BOTH {Special_Rings} module won't be performed.
--NOTE: Even if you won't use {Energy_Ring}, you'll also have to set the HP {Percent_Edge} of rings, for {Dwarven_Ring}.
--NOTE: Don't let any those above IDs are empty, you if you don't have a specific item, just put NINEs -> 99999 (Infinity).
--NOTE: Remove its module if you won't use rings.




--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Amulets & Necklaces      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Normal_A_ID = 21170                                                  --~ Gearwheel Chain 
-- - - - - - - - - -- ~--------------------: Stone.Skin.Amulet :-----|-~__________________________________________________|
Auto_SSA = true                                                      --~ Equip SSA if HP% <= {Equiper_SSA_HP}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
Equiper_SSA_HP  = 55                                                 --~ HP% Percent to Equip {SSA} {Stone Skin Amulet}
Dequiper_SSA_HP = 70                                                 --~ HP% Percent to Equip {Normal_A_ID}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Don't let any those above IDs are empty, you if you don't have a specific item, just put NINEs -> 99999 (Infinity).
--NOTE: Remove its module if you won't use amulets.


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
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Dynamic Lure          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
File_Name_1 = "Start Catacombs Dynamic Lure"                         --~ File Name to Start Dynamic Luring (XBST Name_1)
File_Name_2 = "Stop Catacombs Dynamic Lure"                          --~ File Name to Stop Dynamic Luring (XBST Name_2)

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        NPC Rashid Checker      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Sample_Item_ID = 3554                                                --~ Steel Boots {Sample_Item_ID}.


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Sheck Spot           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Spot_X_Axis = 33491                                                  --~ {X-Point} of the Spot Position.
Spot_Y_Axis = 31985                                                  --~ {Y-Point} of the Spot Position.
Spot_Z_Axis = 7                                                      --~ {Z-Point} of the Spot Position.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Expedition Backpack"                                      --~ A1_:  Main
A2_BP   = "Glooth Backpack"                                          --~ A2_:  Loot
A3_BP   = "Camouflage Backpack"                                      --~ A3_:  Stackable
A4_BP   = "Orange Backpack"                                          --~ A4_:  Rings
A5_BP   = "Pirate Backpack"                                          --~ A5_:  SSA
A6_BP   = "Beach Backpack"                                           --~ A6_:  Potions
Num_BPs = 6                                                          --~ Number of Backpacks
-- - - - - - - - - -- ~--------------------: Next.Backpack.Opener :--|-~__________________________________________________|
Next_Backpack_Opener = true                                          --~ Auto Open Next Backpacks {Loot, Stackable} ?
Next_Opener_In_PZ    = false                                         --~ Auto Open Next Backpack in Protection Zone Too ?
-- - - - - - - - - - - - - |                                         --~--------------------------------------------------|
Hotkey_2 = 46                                                        --~ {Delete.Button} NO.46 {Registered.Hotkey} Enabled
-- - - - - - - - - -- ~--------------------: Inside.BP.Opener     :--|-~__________________________________________________|
Inside_SSA_BP_Opener = true                                          --~ Auto Open Next.Inside SSA Backpack ? if Last
Inside_A_BP_Opener   = false                                         --~ Auto Open Next.Inside Amulets Backpack ? if Last
Inside_R_BP_Opener   = false                                         --~ Auto Open Next.Inside Rings Backpack ? if Last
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
        {A6_BP, true})

        wait (200, 500)

        elseif #Container.GetAll() >= Num_BPs
        	then
        	Module.Start ('Equipments')
        end
        end)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Intro Functions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
print("Oramond Catacombs [EK.400+]"
.. "\n-----------------------"
.. "\n\nMain     = "..Main_BP..""
.. "\nLoot       = "..A2_BP..""
.. "\nStackable  = "..A3_BP..""
.. "\nRings      = "..A4_BP..""
.. "\nSSA        = "..A5_BP..""
.. "\nPotions    = "..A6_BP.."")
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
------------> F ~--------------| NPC_Bank_W      |----------------------|
        elseif Label == "NPC_Bank_W"
            then
            print ("Withdrawing Gold now, Please wait..")

            Walker.Stop()
            --Walker.Delay (10000)

            Self.SayToNpc ({"hi", "Withdraw", Cash_Withdrawing, "yes"}, 100)
            
            Self.Say (Self_Blesser_Spell)

            Walker.Start()
------------> F ~--------------| NPC_Bank_W_2    |----------------------|
        elseif Label == "NPC_Bank_W_2"
            then
            print ("Withdrawing Gold now, Please wait..")

            Walker.Stop()
            --Walker.Delay (10000)

            Self.SayToNpc ({"hi", "Withdraw", Cash_Withdrawing_2, "yes"}, 100)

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
------------> F ~--------------| End_Reverse     |----------------------|
        elseif Label == "End_Reverse"
        	then
        	print ("End point of the Reverse Hunting Cave, Rounding..")
            wait (1500)

            Walker.Stop()

            gotoLabel ("Reverse_Hunt")

            Walker.Start()


--_______________________________________________________________________--
------------~ P <--------------| Way to Bank     |----------------------|
        elseif Label == "Way to Bank"
        	then
        	print ("On way to the Bank, Going ..")


--_______________________________________________________________________--
------------> F ~--------------| Start_Lure     |-----------------------|
        elseif Label == "Start_Lure"
            then
            loadSettings (File_Name_1, "Dynamic Lure")
------------> F ~--------------| Stop_Lure      |-----------------------|
        elseif Label == "Stop_Lure"
            then
            loadSettings (File_Name_2, "Dynamic Lure")


--_______________________________________________________________________--
------------> F ~--------------| CH Rashid      |-----------------------|
        elseif Label == "CH Rashid"
            then
            if Self.ItemCount (Sample_Item_ID) >= 1
            	then
            	gotoLabel("Rashid")
            end


--_______________________________________________________________________--
------------~ P <--------------| CH Spot        |-----------------------|
        elseif Label == "CH Spot"
            then
            print ("Passing Spot, Going ..")   
------------> F ~--------------| Spot Function  |-----------------------|
        elseif Label == "Spot Function"
            then

            if      Self.Position().x == Spot_X_Axis
            	and Self.Position().y == Spot_Y_Axis
            	and Self.Position().z == Spot_Z_Axis
            	then
            	print ("Retrying to Pass Spot ..")   

            	gotoLabel ("CH Spot")
            end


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

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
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
	local Rings_Backpack = Container.New(A4_BP)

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
	local SSA_Backpack = Container.New(A5_BP)

	if Self.ItemCount(3081) < 1
		and Inside_SSA_BP_Opener
		then
		print("SSA were not found to Equip,\nOpening the next backpack inside ..")
		
		SSA_Backpack:UseItem(SSA_Backpack:ItemCount()-1, true)
	end
	Module:Delay (1000)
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
-----------------------------------------------------| Stackable Sorter     |---------------------------------------------|
Module.New ("Stackables Sorter",    function(Module)
    local items = Stackables_ID
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if Autoloot_System and (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A3_BP):Index())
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
--________________________________________________________________________________________________________________________|


--[[
__________________________________________________________________________________________________________________________|

_--------------------------------------------------| Index Labels list |--------------------------------------------------|
__________________________________________________________________________________________________________________________|

Here is a list with (ALL) available Labels that can be used:
___________________________________________________________|


___________________
Temple
Teleporting
-------------------
CH Stamina
-------------------
Training Axe
Training Club
Training Sword
-------------------
Depot
-------------------
Reach_Depot
Set_Backpacks
Deposit_Items
-------------------
Soft Boots


___________________
CH Supplies
CH Supplies_2
-------------------
CH Stamina
CH Soft Boots
-------------------
CH Modules
CH Modules_2


___________________
Checker_1
Checker_2
Checker_3
Checker_4
Checker_5
-------------------
Leaving_1
Leaving_2
Leaving_3
Leaving_4
Leaving_5
-------------------
Leaving_1_Func
Leaving_2_Func
Leaving_3_Func
Leaving_4_Func
Leaving_5_Func


___________________
Entering Spawn
Exiting Spawn
-------------------
Delay


___________________
Start_Hunt
End_Hunt
-------------------
Reverse_Hunt
End_Reverse
-------------------
Switch_Hunt_1
Switch_Hunt_2
Switch_Hunt_3
Switch_Hunt_4
Switch_Hunt_5
-------------------
Leave_Hunt


___________________
NPC_Potions   
NPC_Runes
NPC_Ammunition
-------------------
NPC_Soft_Boots
NPC_Dialogue
NPC_Bank_W
NPC_Bank_W_2
NPC_Bank


___________________
Way to NPC_P   <--- (Internal)
Way to NPC_R   <--- (Internal)
Way to NPC_A   <--- (Internal)
-------------------
Way to NPC_P_2 <--- (Internal)
Way to NPC_P_2 <--- (Internal)
Way to NPC_P_2 <--- (Internal)
-------------------
Way to Bank
Way to Boat    <--- (Internal)
Way to City    <--- (Internal)
Way to Hunt    <--- (Internal)
Way to Hunt_2  <--- (Internal)


___________________
Lose PZ
Lose PZ_2
Lost           <--- (Internal)

___________________
Training Axe   <--- (Internal)
Training Sword <--- (Internal)
Training Club  <--- (Internal)
Training Pally <--- (Internal)
Training Magic <--- (Internal)


___________________
Travel to X
Travel to X_2
Travel to X_3

CH Travel to X
CH T to X_2
CH T to X_3


---------------------------------------------------| XBST Label Modification |--------------------------------------------|
XBST_Edition:
---------------------------------------------------|
        <item text="Reach Depot" tag="253"/>
        <item text="Reach_Depot:" tag="255"/>
        <item text="Set_Backpacks:" tag="255"/>
        <item text="Deposit_Items:" tag="255"/>
        <item text="Deposit Items" tag="252"/>
__________________________________________________________________________________________________________________________|
Walker Sequence :
________________|

Temple
NPC_Bank_W
CH Stamina
- - - - - - - - - -
Training Axe
Training Sword
Training Club
Training Pally
Training Magic

-------------------
Way to Bank
NPC Bank
-------------------
Depot
Reach Depot
Reach_Depot
Set_Backpacks
Deposit_Items
Deposit Items
-------------------
Soft Boots
Way to Boat
Travel to V
CH Travel to V
NPC_Bank_W_2
NPC_Soft_Boots
CH Soft Boots
Travel to C
CH Travel to C
CH Supplies
-------------------
Way to NPC_P
Way to NPC_R
Way to NPC_A
- - - - - - - - - -
NPC_Potions
NPC_Runes
NPC_Ammunition
-------------------
CH Supplies_2
Way to Hunt
-------------------
Entering Spawn
Start_Hunt
-------------------
CH Modules
CH Modules_2
Way to City
Way to NPC_P_2
Way to NPC_R_2
Way to NPC_A_2
Way to Hunt_2
-------------------
Checker_1
Checker_2
Checker_3
Checker_4
Checker_5
Leaving_1
Leaving_2
Leaving_3
Leaving_4
Leaving_5
-------------------
Leaving_1_Func
Leaving_2_Func
Leaving_3_Func
Leaving_4_Func
Leaving_5_Func
- - - - - - - - - -
Leave_Hunt
Exiting Spawn
-------------------
CH Supplies_2
Way to Hunt_2
-------------------
Lose PZ
Lose PZ_2
Lost
Teleporting
-------------------
Travel to T
CH Travel to T
Alesar
Nah_Bob
Yaman
Haroun
Rashid
Travel to C
CH Travel to C
Yasir
Travel to T_2
CH T to T_2
Travel to O
CH T to O
Edmund
NPC_Bank
Set_Backpacks
CH Stamina
-------------------
NPC_Dialogue
-------------------
NPC_Bank
CH Stamina


______________________________________________________________|
Special Cases :
______________|

Delay
-------------------
End_Hunt
-------------------
Reverse_Hunt
End_Reverse
-------------------
Switch_Hunt_1
Switch_Hunt_2
Switch_Hunt_3
Switch_Hunt_4
Switch_Hunt_5
-------------------
Start_Lure
Stop_Lure
-------------------
CH Spot
Spot Function


______________________________________________________________|
Registered Hotkeys:
__________________|
35 _End
36 _Home
33 _PageUp
34 _PageDown
45 _Insert
46 _Delete


______________________________________________________________|
Modification Date :
__________________|

XenoBot DataBase Scripting..

Editied on:
-----------
Sunday, November 24, 2019 8:00 AM

Version_Code: 8.1 Parallel_ADVANCED Modulation.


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
