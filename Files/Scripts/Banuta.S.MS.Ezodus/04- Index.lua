--[[

Supplies Index:
__________________]]
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Mana   = 300                                                     --~ Amount of Manas to Buy
Mana_ID    = 23373                                                   --~ Ultimate Mana Potion
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|            Rune (1)            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Rune1  = 3000                                                    --~ Amount of First Type of Runes to Buy
Rune1_ID   = 3155                                                    --~ Sudden Death Rune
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
Frags_Checker   = "!Kills"                                           --~ Say This Spell to Check, How Many of Your Frags ?
-- - - - - - - - - -- ~--------------------: Special NPC Dialogue :--|-~__________________________________________________|
NPC_Dialogue = false                                                 --~ NPC_Dialogue Functionality Performance
W1, W2, W3, W4, W5, W6, w7, w8 = "hi", "Report", "Medusas", "yes", "Serpent Spawns", "yes", "Hydras", "yes" --~ Words Conservation for {NPC_Dialogue}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Spots & Directions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~--------------------: Temple.Spot :-----------|-~__________________________________________________|
Temple_X_Axis = 32594                                                --~ {X-Point} of the Temple Teleport Position Spot
Temple_Y_Axis = 32745                                                --~ {Y-Point} of the Temple Teleport Position Spot
Temple_Z_Axis = 7 --~ Port Hope                                      --~ {Z-Point} of the Temple Teleport Position Spot
-- - - - - - - - - -- ~--------------------: Temple.Direction :------|-~__________________________________________________|
Temple_Step_Direction  = "SOUTH"                                     --~ Self.Step Direction {NORTH, SOUTH, EAST, WEST}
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
Always_Wearing     = true                                            --~ Equip.Soft if {Not.in.PZ} / Equip.Normal if {In.PZ}
Normal_Boots_ID    = 21981                                           --~ Oriental Shoes
-- - - - - - - - - -- ~--------------------: Method :----------------|-~__________________________________________________|
Traveling_Repair   = true                                            --~ Recharge Soft Boots by Travelling Through Boat
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
NPC_Reharge_Spell  = "soft"                                          --~ {NPC_Soft_Boots} Charging Conversation Word
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Gold Changer          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Gold_Changer  = true                                                 --~ Perform Auto Gold Changer, Enabled By Default
Gold_Coins_ID = { [3031] = true, [3035] = true }                     --~ Is Set as Gold & Platinum Coins to Change
-- - - - - - - - - - - - - |                                         --~--------------------------------------------------|
Hotkey_1 = 45                                                        --~ {Insert.Button} NO.45 {Registered.Hotkey} Enabled
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Summon             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Thundergiant = true                                                  --~ Auto Summon Thundergiant for Sorcerers.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Expedition Backpack"                                      --~ A1_:  Main
A2_BP   = "Red Backpack"                                             --~ A2_:  Runes
A3_BP   = "Grey Backpack"                                            --~ A3_:  Runes
A4_BP   = "Purple Backpack"                                          --~ A4_:  Potions
Num_BPs = 4                                                          --~ Number of Backpacks
-- - - - - - - - - -- ~--------------------: Next.Backpack.Opener :--|-~__________________________________________________|
Next_Backpack_Opener = true                                          --~ Auto Open Next Backpacks {Loot, Stackable} ?
Next_Opener_In_PZ    = false                                         --~ Auto Open Next Backpack in Protection Zone Too ?
-- - - - - - - - - - - - - |                     Hotkey              --~--------------------------------------------------|
Hotkey_2 = 46                                                        --~ {Delete.Button} NO.46 {Registered.Hotkey} Enabled
-- - - - - - - - - - - - - |              Next Runes BP Sorter       --~--------------------------------------------------|
local To_Next_Backpack = Container.New(0)
local Next_R_BP_Sorter = true       --~ Auto Open Next Inside Backpacks
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Backpacks Configuration   |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Module.New ('Backpacks Configuration', function(Module)
	if #Container.GetAll() < Num_BPs
		then
        Walker.Delay (1700 * Num_BPs)

        print ("Opening your Backpacks, Please wait..")

        Self.CloseContainers()
        Self.OpenMainBackpack(true):OpenChildren(
        {A2_BP, true},
        {A3_BP, true},
        {A4_BP, true})

        wait (200, 500)

        elseif #Container.GetAll() >= Num_BPs
        	then
        end
        end)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Intro Functions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
print("Banuta Surface Ezodus [MS.200+]"
.. "\n-----------------------"
.. "\n\nMain  = "..Main_BP..""
.. "\nLoot    = "..A2_BP..""
.. "\nRunes   = "..A3_BP..""
.. "\nPotions = "..A4_BP.."")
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
		wait (500)
------------~ P <--------------| Depot           |----------------------|
        elseif Label == "Depot"
        	then
        	print ("Trying to reach a depot")
            wait (500)
------------> F ~--------------| Soft Boots      |----------------------|
        elseif Label == "Soft Boots"
        	then
        	print ("Checking your Soft Boots")
        	wait (500)

        	if Traveling_Repair
        		and Self.ItemCount (6530) > 0
        		then
                print ("Soft Boots is worn, Going to Recharge")
                wait (500)

                gotoLabel ("Way to Boat")

                print ("On way to the Boat, Going ..")

            else
            	print ("Skipped Soft Boots Charging")
            	wait(500)

            	gotoLabel ("CH Supplies")
            end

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
                	wait (500)

                	gotoLabel ("Way to NPC_R")

                	print ("On way to the NPC Runes, Going ..")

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
------------> F ~--------------| CH Soft Boots   |----------------------|
        elseif Label == "CH Soft Boots"
        	then
        	print ("Checking for Another Soft Boots ..")
        	wait (500)

        	Walker.Stop()

        	if Self.ItemCount (6530) > 0
        		then
        		print ("Found a worn Soft Boots, Recharging ..")
                wait (500)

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
                    Self.ShopBuyItem(Mana_ID, 25)
                end
            end

            Walker.Start()
------------> F ~--------------| NPC_Runes       |----------------------|
        elseif Label == "NPC_Runes"
            then
            print ("Buying Runes now, Please wait..")

            Walker.Stop()

            if     (Self.ItemCount(Rune1_ID) < Buy_Rune1)
                or (Self.ItemCount(Rune2_ID) < Buy_Rune2)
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
------------> F ~--------------| NPC_Dialogue    |----------------------|
        elseif Label == "NPC_Dialogue"
            then
                if NPC_Dialogue
                then
                    print ("Talking a Special Dialogue now,\nPlease wait..")
                    Walker.Stop()
                    Self.SayToNpc ({W1, W2, W3, W4, W5, W6, w7, w8}, 300)
                    Walker.Start()
                end
------------> F ~--------------| NPC_Bank        |----------------------|
        elseif Label == "NPC_Bank"
        	then
        	print ("Depositing Gold now, Please wait..")

        	Walker.Stop()
        	--Walker.Delay (10000)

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
            wait (500)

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
    Module:Delay (500) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| Runes Sorter         |---------------------------------------------|
Module.New ("Runes Sorter",         function(Module)
    local items = {Rune1_ID, Rune2_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A2_BP):Index())
            break
        end
    end
    Module:Delay (500) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| Runes Sorter_2       |---------------------------------------------|
Module.New ("Runes Sorter_2",       function(Module)
    local items = {Rune1_ID, Rune2_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
        do

        if (table.contains(items, item.id))
            then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A3_BP):Index())
            break
        end
    end
    Module:Delay (500) --~ Dealy, Elasticity
    end)
-----------------------------------------------------| Next R.BP Sorter     |---------------------------------------------|
Module.New ('Next R.BP Sorter',     function(Module)
    Container.New("0")

    local To_Next_Backpack = Container.New(0)

    if Next_R_BP_Sorter
        and To_Next_Backpack:EmptySlots() == 0
        and Item.isContainer(To_Next_Backpack:GetItemData(To_Next_Backpack:ItemCapacity()-1).id)
        then
        Module.Stop ('Runes Sorter')
        Module.Start ('Runes Sorter_2')
    end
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
--________________________________________________________________________________________________________________________|
