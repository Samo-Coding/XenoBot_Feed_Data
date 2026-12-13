--[[

Supplies Index:
__________________]]
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Mana Potions ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Buy_Mana   = 200                                               --~ Amount of Manas to Buy
local Mana_ID    = 237                                               --~ Strong Mana Potion

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Health Potions ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Buy_Health = 100                                               --~ Amount of Healths to Buy
local Health_ID  = 23374                                             --~ Ultimate Spirit Potion

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Rune.1 ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Buy_Rune1  = 0                                                 --~ Amount of First Type of Runes to Buy
local Rune1_ID   = 00000                                             --~ Undefined Rune1_ID

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Rune.2 ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Buy_Rune2  = 0                                                 --~ Amount of Second Type of Runes to Buy
local Rune2_ID   = 00000                                             --~ Undefined Rune2_ID

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Ammunition.1 ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Buy_Ammo1  = 0                                                 --~ Amount of First Type of Ammunitions to Buy
local Ammo1_ID   = 7368                                              --~ Assassin Star

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Ammunition.2 ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Buy_Ammo2  = 1300                                              --~ Amount of Second Type of Ammunitions to Buy
local Ammo2_ID   = 16141                                             --~ Prismatic Bolt

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~-=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed Inputs ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Creature = Creature.GetByID(Self.ID())                         --~ Fixed Local Input, Not to Edit or Change
local Main_BP  = Container.GetFirst()                                --~ Fixed Local Input, Not to Edit or Change
local Soft_Boots_ID = Item.GetID(Soft_Boots)                         --~ Fixed Local Input, Not to Edit or Change
-- - - - - - - - - -- ~--------------------~ Settings ~--------------|-~__________________________________________________|
Targeting.Start()                                                    --~ Set Targeting Option Enabled, else set to .Stop
Walker.Start()                                                       --~ Set Walker    Option Enabled, else set to .Stop
Looter.Start()                                                       --~ Set Looter    Option Enabled, else set to .Stop
-- - - - - - - - - -- ~--------------------~ Registration ~----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Temple Spot ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Temple_X_Axis = 33194                                          --~ (X-Point) of the Temple Teleport Position Spot
local Temple_Y_Axis = 32853                                          --~ (Y-Point) of the Temple Teleport Position Spot
local Temple_Z_Axis = 8                                              --~ (Z-Point) of the Temple Teleport Position Spot


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Blesser ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Self_Blessing      = true                                      --~ Perform Self_Blesser_Spell Every 1 Minute 
local Self_Blesser_Spell = "!bless"                                  --~ Perform Blessing by Casting This Spell


--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Soft Boots ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Always_Wearing     = true                                      --~ Wear.Soft if (Not.in.PZ) / Wear.Normal if (In.PZ)
local Normal_Boots_ID    = 16112                                     --~ Prismatic Boots
local Inst_Soft_Dequiper = true                                      --~ Instantaneously E/Dequiper to Avoid -> Soft-Freeze
-- - - - - - - - - -- ~--------------------~ Method ~----------------|-~__________________________________________________|
local Traveling_Repair   = true                                      --~ Recharge Soft Boots by Travelling Through Boat
local Self_Say_Repair    = false                                     --~ Recharge Soft Boots by Casting Self_Repair_Spell
-- - - - - - - - - -- ~--------------------~ Spells ~----------------|-~__________________________________________________|
local Self_Repair_Spell  = "!SoftBoots"                              --~ Recharge Soft Boots by Casting This Spell
local NPC_Reharge_Spell  = "soft"                                    --~ NPC_Soft_Boots Charging Conservation Word


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Rings ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Equip_Ring  = true                                             --~ Use Rings ?
local Normal_R_ID = 25698                                            --~ Butterfly Ring
-- - - - - - - - - -- ~--------------------~ Name List ~-------------|-~__________________________________________________|
local Name_1, Name_2, Name_3 = "Verketta", "", ""                    --~ Chracters' Names of Ring_1_Equiper
local Name_4, Name_5, Name_6 = "", "", ""                            --~ Chracters' Names of Ring_2_Equiper
-- - - - - - - - - -- ~--------------------~ Ring (1) IDs ~----------|-~__________________________________________________|
local Ring_1_ID       = 00000                                        --~ Undefined Ring_1_ID
local Equipped_R_1_ID = 00000                                        --~ Undefined Equipped_R_1_ID
-- - - - - - - - - -- ~--------------------~ Energy Ring ~-----------|-~__________________________________________________|
local Energy_Ring = true                                             --~ Wear Energy Ring if HP% <= Safer_Energy_Ring_HP
-- - - - - - - - - ----~
local Safer_Energy_Ring_HP    = 50                                   --~ HP% Percent to Wear Energy Ring
local Dequiper_Energy_Ring_HP = 100                                  --~ HP% Percent to Un.Wear Energy Ring


--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Backpacks  ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Main_BP = "Backpack of Holding"                                --~ A1_: Main
local A2_BP   = "Orange Backpack"                                    --~ A2_: Loot
local A3_BP   = "Deepling Backpack"                                  --~ A3_: Stackable
local A4_BP   = "Jewelled Backpack"                                  --~ A4_: Rings
local A5_BP   = "Beach Backpack"                                     --~ A5_: Potions
local A6_BP   = "Red Backpack"                                       --~ A6_: Ammunitions
local A7_BP   = "Camouflage Bag"                                     --~ A6_: Tools
local Num_BPs = 7                                                    --~ Number of Backpacks
-- - - - - - - -- ~-------------------~ Backpack Opener ~------------|-~__________________________________________________|
local Open_Next_BP = true                                            --~ Auto Open Next Backpack ?
local Open_In_PZ   = false                                           --~ Auto Open Next Backpack in Protection Zone Too ?
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: You can disable a local input backpack by making it like a comment or delete it.
--NOTE: You have to edit the below { Backpacks Configuration } script too.


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Backpacks Configuration ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
Module.New ('Backpacks Configuration', function(Module)
    if #Container.GetAll() < Num_BPs
        then

        Targeting.Stop()
        Walker.Stop()
        Looter.Stop()

        print ("Opening your Backpacks, Please wait..")
        wait (1500)

        Self.CloseContainers()
        Self.OpenMainBackpack(true):OpenChildren(
        {A2_BP, true},
        {A3_BP, true},
        {A4_BP, true},
        {A5_BP, true},
        {A6_BP, true},
        {A7_BP, true})

        wait (200, 500)

        Targeting.Start()
        Walker.Start()
        Looter.Start()
    end
    Module:Delay (1000)
end)


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Intro Functions ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
print("Ankrahmun F.Dragon Lair [RP.200+]"
.. "\n-----------------------"
.. "\n\nMain      = "..Main_BP..""
.. "\nLoot        = "..A2_BP..""
.. "\nStackable   = "..A3_BP..""
.. "\nRings       = "..A4_BP..""
.. "\nPotions     = "..A5_BP..""
.. "\nAmmunitions = "..A6_BP..""
.. "\nTools       = "..A7_BP.."")

wait (1500)


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
------------> F ~-------------------------------------------->[ F ]~-----
------------~ P <--------------------------------------------~( P )<-----


--_______________________________________________________________________--
------------~ P <--------------~ Start ~---------------------------------
    if Label == "Start" then

        Self.Say (Self_Blesser_Spell)

        print ("Loading Script, Please wait ..")
        wait (1500)
------------> F ~--------------~ Temple ~--------------------------------
        elseif Label == "Temple" then

        Self.Say (Self_Blesser_Spell)

        print ("You have got full blessing")
        wait (1500)

        print ("Script was Loaded Successfully")
        wait (1500)

------------~ P <--------------~ Depot ~---------------------------------
        elseif Label == "Depot" then
            print ("Trying to reach a depot")
            wait (1500)
------------> F ~--------------~ Set_Backpacks ~-------------------------
        elseif Label == "Set_Backpacks" then

            print ("Resetting your Backpacks, Please wait..")
            wait (1500)

            Self.CloseContainers()

            Walker.Delay (1000)
------------~ P <--------------~ Deposit_Items ~-------------------------
        elseif Label == "Deposit_Items" then
            print ("Depositing your items, Please wait..")
            wait (1500)

------------> F ~--------------~ Soft Boots ~----------------------------
        elseif Label == "Soft Boots" then
        print ("Checking your Soft Boots")
        wait (1500)

        if Traveling_Repair
            and Self.ItemCount (6530) > 0 then

                print ("Soft Boots is worn, Going to Recharge")
                wait (1500)

                gotoLabel ("Way to Boat")
                print ("On way to the Boat, Going..")

            else
                print ("Skipped Soft Boots Charging")
                wait(1500)

                gotoLabel ("CH Supplies")
            end


--_______________________________________________________________________--
------------> F ~--------------~ CH Supplies /&/ X_2 ~-------------------
        elseif Label == "CH Supplies"
            or Label == "CH Supplies_2"
            then

            print ("Checking all your Supplies, Please wait..")
            wait (1500)

            Walker.Stop()


            if Self.ItemCount (Mana_ID) < (Buy_Mana - 10)
                or Self.ItemCount (Health_ID) < (Buy_Health - 10)
                then

                print ("Low Potions, Going Back to Buy Potions")
                wait (1500)

                gotoLabel ("Way to NPC_P")

                print ("On way to the NPC Potions, Going..")

                Walker.Start()


                elseif Self.ItemCount (Rune1_ID) < (Buy_Rune1 - 10)
                    or Self.ItemCount (Rune2_ID) < (Buy_Rune2 - 10)
                    then

                        print ("Low Runes, Going Back to Buy Runes")
                        wait (1500)

                        gotoLabel ("Way to NPC_R")

                        print ("On way to the NPC Runes, Going..")

                        Walker.Start()


                elseif Self.ItemCount (Ammo1_ID) < (Buy_Ammo1 - 10)
                    or Self.ItemCount (Ammo2_ID) < (Buy_Ammo2 - 10)
                    then

                        print ("Low Ammunition, Going Back to Buy Ammunitions")
                        wait (1500)

                        gotoLabel ("Way to NPC_A")

                        print ("On way to the NPC Ammunitions, Going..")

                        Walker.Start()

                else
                    print ("Sufficient Supplies, Skipped Refilling")
                    wait (1500)

                    gotoLabel("Way to Hunt")

                    Walker.Start()

                end
------------> F ~--------------~ CH Soft Boots ~-------------------------
        elseif Label == "CH Soft Boots"
            then

            print ("Checking for Another Soft Boots..")
            wait (1500)

            Walker.Stop()


            if Self.ItemCount (6530) > 0
                then

                print ("Found a Worn Soft Boots, Recharging..")
                wait (1500)

                gotoLabel ("NPC_Soft_Boots")

            else

                print ("Done Charging, On way Back to the Boat, Going.. ")

            end

            Walker.Start() 


--_______________________________________________________________________--
------------> F ~--------------~ NPC_Potions ~---------------------------
        elseif Label == "NPC_Potions" then
            print ("Buying Potions Now, Please wait..")

            Walker.Delay (40000)

            if     (Self.ItemCount(Mana_ID)   < Buy_Mana)
                or (Self.ItemCount(Health_ID) < Buy_Health)
                then

                Self.SayToNpc ({"hi", "trade"}, 300)
                wait(2000)


                while (Self.ItemCount(Mana_ID) < Buy_Mana) do
                    Self.ShopBuyItemsUpTo(Mana_ID, Buy_Mana)
                    wait(500,800)
                end

                while (Self.ItemCount(Health_ID) < Buy_Health) do
                    Self.ShopBuyItemsUpTo(Health_ID, Buy_Health)
                    wait(500,800)
                end


                wait(200, 500)

            end
------------> F ~--------------~ NPC_Ammunition ~------------------------
        elseif Label == "NPC_Ammunition" then
            print ("Buying Ammunitions Now, Please wait..")

            Walker.Delay (40000)

            if     (Self.ItemCount(Ammo1_ID) < Buy_Ammo1)
                or (Self.ItemCount(Ammo2_ID) < Buy_Ammo2)
                then

                Self.SayToNpc ({"hi", "trade"}, 300)
                wait(2000)


                while (Self.ItemCount(Ammo1_ID) < Buy_Ammo1) do
                    Self.ShopBuyItemsUpTo(Ammo1_ID, Buy_Ammo1)
                    wait(500,800)
                end

                while (Self.ItemCount(Ammo2_ID) < Buy_Ammo2) do
                    Self.ShopBuyItemsUpTo(Ammo2_ID, Buy_Ammo2)
                    wait(500,800)
                end


                wait(200, 500)

            end
------------> F ~--------------~ NPC_Soft_Boots ~------------------------
        elseif Label == "NPC_Soft_Boots" then
            print ("Charging Soft Boots, Please wait..")

            Walker.Stop()
            --Walker.Delay (10000)

            Self.SayToNpc ({"hi", NPC_Reharge_Spell, "yes"}, 300)

            Walker.Start()
------------> F ~--------------~ NPC_Bank ~------------------------------
        elseif Label == "NPC_Bank" then
            print ("Depositing Gold, Please wait..")

            Walker.Stop()
            --Walker.Delay (10000)

            Self.SayToNpc ({"hi", "Deposit All", "yes"}, 300)

            Targeting.Start()
            Walker.Start()
            Looter.Start()
--_______________________________________________________________________--
------------~ P <--------------~ Entering Spawn ~------------------------
        elseif Label == "Entering Spawn" then
            print ("Entering Hunt Spawn")
------------~ P <--------------~ Exiting Spawn ~-------------------------
        elseif Label == "Exiting Spawn" then
            print ("Leaving Hunt Spawn")


--_______________________________________________________________________--
------------> F ~--------------~ Delay ~---------------------------------

        elseif Label == "Delay" then
            print ("Anti Deviation, Delay Bot for 1 Second ..")
            wait (10)

            Targeting.Stop()
            wait (10)
            Looter.Stop()
            wait (10)
            Walker.Stop()

            wait (1000)

            Targeting.Start()
            wait (10)
            Looter.Start()
            wait (10)
            Walker.Start()


--_______________________________________________________________________--
------------~ P <--------------~ Way to Bank ~---------------------------
        elseif Label == "Way to Bank" then
            print ("On way to the Bank, Going..")


--_______________________________________________________________________--
------------> F ~--------------~ Lose PZ ~-------------------------------
        elseif Label == "Lose PZ" then
            print ("Losing PZ, Please wait..")
            wait (1500)

            if Self.isPzLocked()
                then

                Targeting.Stop()
                Looter.Stop()
                Walker.Stop()

                Self.Turn(SOUTH)

                Self.Dequip ("weapon", Main_BP)
                wait(10)
                Self.Dequip ("shield", Main_BP)
                wait(10)
                Self.Dequip ("armor",  Main_BP)
                wait(10)
                Self.Dequip ("head",   Main_BP)


            if Self.isPoisoned() and Self.CanCastSpell ("Exana Pox") then
                Self.Cast ("Exana Pox", 30) end

            wait (2000)

            if Self.isBleeding() and Self.CanCastSpell ("Exana Kor") then
                Self.Cast ("Exana Kor", 30) end

            wait (5000)

            if Self.isCursed() and Self.CanCastSpell ("Exana Mort") then
                Self.Cast ("Exana Mort", 40) end

            wait (5000)

            if Self.isBurning() and Self.CanCastSpell ("Exana Flam") then
                Self.Cast ("Exana Flam", 30) end

            wait (5000)

            if Self.isElectrified() and Self.CanCastSpell ("Exana ViS") then
                Self.Cast ("Exana Vis", 30) end

            wait (80000)


                if (Self.isPzLocked() )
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

                print ("Skipped Losing PZ, Going..")
                wait (1500)

                gotoLabel ("Lost")

                print ("Lost PZ Successfully, Going ..")

                Walker.Start()

            end
------------> F ~--------------~ Lose PZ_2 ~-----------------------------
        elseif Label == "Lose PZ_2" then
            print ("Retrying to lose PZ, Please wait..")
            wait (1500)

            Walker.Stop()

            Self.Turn(SOUTH)

            Self.Dequip ("weapon", Main_BP)
            wait(10)
            Self.Dequip ("shield", Main_BP)
            wait(10)
            Self.Dequip ("armor",  Main_BP)
            wait(10)
            Self.Dequip ("head",   Main_BP)


            if Self.isPoisoned() and Self.CanCastSpell ("Exana Pox") then
                Self.Cast ("Exana Pox", 30) end

            wait (2000)

            if Self.isBleeding() and Self.CanCastSpell ("Exana Kor") then
                Self.Cast ("Exana Kor", 30) end

            wait (5000)

            if Self.isCursed() and Self.CanCastSpell ("Exana Mort") then
                Self.Cast ("Exana Mort", 40) end

            wait (5000)

            if Self.isBurning() and Self.CanCastSpell ("Exana Flam") then
                Self.Cast ("Exana Flam", 30) end

            wait (5000)

            if Self.isElectrified() and Self.CanCastSpell ("Exana ViS") then
                Self.Cast ("Exana Vis", 30) end

            wait (80000)

            if (Self.isPzLocked() )
                then

                print ("Failed to lose PZ, Retrying Again ..")
                wait (1500)

                gotoLabel ("Lose PZ")

                Walker.Start()

            else

                gotoLabel ("Lost")

                print ("Lost PZ Successfully, Going ..")

                Walker.Start()

            end
        end
    end



--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|


---------------------------------------------------~ Blesser ~------------------------------------------------------------|
Module.New ('Blesser',            function(Module)
    if Self_Blessing
        then
        Self.Say (Self_Blesser_Spell)
    end
    Module:Delay (60000)
end)
---------------------------------------------------~ Always Wearing ~-----------------------------------------------------|
Module.New ('Always Wearing',     function(Module)

    if Always_Wearing
        and not Self.isInPz()
        and Self.ItemCount (6529) > 0 -- OFF_ID
        and Self.Feet().id ~= 3549 -- ON_ID

        then
        Self.Equip(6529, "feet") -- OFF_ID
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
        and Self.Feet().id == 3549 -- OFF_ID

        then
        Self.Dequip ("feet", Main_BP)
    end
end)
--[[-------------------------------------------------~ Self Say Repair ~----------------------------------------------------|
Module.New ('Self Say Repair',    function(Module)
    if Self_Say_Repair and Self.ItemCount (6530) > 0
        then
        print ("Soft Boots is Worn, Self-Repairing..")
        wait (1500)
        
        Self.Say (Self_Repair_Spell)

        print ("Soft Boots was Repaired Successfully")
    end
end)]]
---------------------------------------------------~ Inst Soft Dequiper ~-------------------------------------------------|
Module.New ('Inst Soft Dequiper', function(Module)
    if Inst_Soft_Dequiper
        and Self.ItemCount (6529) > 0
        and Self.Feet().id ~= 3549
        then
        Self.Dequip ("feet", Main_BP)

        print ("Soft Boots, Instantaneously Dequiper")
        wait (1500)
        
        Self.Equip (6529, "feet")
    end
    Module:Delay (120000)
end)
---------------------------------------------------~ Executor ~-----------------------------------------------------------|
Module.New ('Executor',           function(Module)
    if Self.Name() == Name_1 or Self.Name() == Name_2 or Self.Name() == Name_3
        then Module.Start ('Ring_1 Equiper') wait (200) Module.Stop ('Ring_2 Equiper') end

    if Self.Name() == Name_4 or Self.Name() == Name_5 or Self.Name() == Name_6
        then Module.Start ('Ring_2 Equiper') wait (200) Module.Stop ('Ring_1 Equiper') end
end)
---------------------------------------------------~ Ring_1 Equiper ~-----------------------------------------------------|
Module.New ('Ring_1 Equiper',     function(Module)
    if Equip_Ring and Self.ItemCount (Ring_1_ID) > 0 and Self.Ring().id ~= Equipped_R_1_ID and not Self.isInPz()
        then
        Self.Equip (Ring_1_ID, "ring")

    elseif Equip_Ring and Self.ItemCount (Ring_1_ID) <= 0 and Self.Ring().id ~= Equipped_R_1_ID or Self.isInPz()
        then
        Self.Equip (Normal_R_ID, "ring")
    end
end, false)
---------------------------------------------------~ Energy Ring Safer ~--------------------------------------------------|
Module.New ('Energy Ring Safer',  function(Module)
    if Energy_Ring and Creature:HealthPercent() <= Safer_Energy_Ring_HP and Self.ItemCount (3051) > 0 and Self.Ring().id ~= 3088
        then

        Module.Stop ('Executor')
        Module.Stop ('Ring_1 Equiper')
        Module.Stop ('Ring_2 Equiper')
        Self.Equip (3051, "ring")

    elseif Energy_Ring and Creature:HealthPercent() >= Dequiper_Energy_Ring_HP
        then
        Module.Start ('Executor')
    end
end)
---------------------------------------------------~ Temple Spot ~--------------------------------------------------------|
Module.New ('Temple Spot',        function(Module)
    if (Self.Position().x == Temple_X_Axis and Self.Position().y == Temple_Y_Axis and Self.Position().z == Temple_Z_Axis) then
        gotoLabel("Start")
        wait (1000)
        Self.Step("NORTH")
    end
end)
---------------------------------------------------~ Backpack Opener ~----------------------------------------------------|
Module.New ('Backpack Opener',    function(Module)
    for c = 0, #Container.GetAll()-1 do
        cont = Container.New(c)
        
        if Open_Next_BP
            and Open_In_PZ
            and Self.isInPz()
            and (cont:EmptySlots() == 0
            and Item.isContainer(cont:GetItemData(cont:ItemCapacity()-1).id))
            
            then
            cont:UseItem(cont:ItemCapacity()-1, true)
            print("Opening Next Backpack in Container #" .. c .. ".")

        elseif  Open_Next_BP
            and not Self.isInPz()
            and (cont:EmptySlots() == 0
            and Item.isContainer(cont:GetItemData(cont:ItemCapacity()-1).id))
            
            then
            cont:UseItem(cont:ItemCapacity()-1, true)
            print("Opening Next Backpack in Container #" .. c .. ".")
        end
    end
end)
---------------------------------------------------~ Potions Sorter  ~----------------------------------------------------|
Module.New ('Potions Sorter',     function(Module)
local items = {Mana_ID, Health_ID}
    local bp1 = Container(Main_BP)
    for spot, item in bp1:iItems() do
        if (table.contains(items, item.id)) then
            bp1:MoveItemToContainer(spot, Container.New(A5_BP):Index())
            break
        end
    end
end)
---------------------------------------------------~ Ammunitions Sorter ~-------------------------------------------------|
Module.New ("Ammunitions Sorter",  function(Module)
local items = {Ammo1_ID, Ammo2_ID}
    local bp1 = Container(Main_BP)
    for spot, item in bp1:iItems() do
        if (table.contains(items, item.id)) then
            bp1:MoveItemToContainer(spot, Container.New(A6_BP):Index())
            break
        end
    end
end)
---------------------------------------------------~ Open Door ~----------------------------------------------------------|
--[[Self.UselvlDoor = function(x, y, z, itemid)
    local used = Self.UseItemFromGround(x, y, z)
    wait(700, 1000)
    if(math.abs(itemid - used) == 1)then
        used = Self.UseItemFromGround(x, y, z)
        wait(700, 1000)
    end
    return itemid == used
end]]



--[[
__________________________________________________________________________________________________________________________|

_--------------------------------------------------~ Index Labels list ~--------------------------------------------------|
__________________________________________________________________________________________________________________________|

Here is a list with all available Labels that can be used:
_________________________________________________________|


___________________
Start
Temple
-------------------
Depot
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
CH Modules_3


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
Continue_Hunt  <--- (Internal)


___________________
NPC_Potions   
NPC_Runes
NPC_Ammunition
-------------------
NPC_Soft_Boots
NPC_Bank


___________________
Way to NPC_P   <--- (Internal)
Way to NPC_R   <--- (Internal)
Way to NPC_A   <--- (Internal)
-------------------
Way to Bank
Way to Boat    <--- (Internal)
Way to City    <--- (Internal)
Way to Hunt    <--- (Internal)

-------------------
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
Travel to A
Travel to B
Travel to C
Travel to D
Travel to E
Travel to F
Travel to G
Travel to H
Travel to I
Travel to J
Travel to K
Travel to L
Travel to M
Travel to N
Travel to O
Travel to P
Travel to Q
Travel to R
Travel to S
Travel to T
Travel to U
Travel to V
Travel to W
Travel to X
Travel to Y
Travel to Z


___________________
CH Travel to A
CH Travel to B
CH Travel to C
CH Travel to D
CH Travel to E
CH Travel to F
CH Travel to G
CH Travel to H
CH Travel to I
CH Travel to J
CH Travel to K
CH Travel to L
CH Travel to M
CH Travel to N
CH Travel to O
CH Travel to P
CH Travel to Q
CH Travel to R
CH Travel to S
CH Travel to T
CH Travel to U
CH Travel to V
CH Travel to W
CH Travel to X
CH Travel to Y
CH Travel to Z


-----------------------------------------------------~ Capacity Calculation  ~--------------------------------------------|

Mathematical Equations:
______________________|

Total   = N × Cap.Per.Supply
Average = Total × 1/2
Refill  = Total × 3/4

Leave   = (Total x Average) ÷ Refill ÷ 10


---------------------------------------------------~ XBST Label Modification ~--------------------------------------------|
Depot
Reach Depot
Reach_Depot:
Set_Backpacks
Deposit_Items:
Deposit Items

------------
XBST_Edition:
-----------------------------------------------
        <item text="Reach Depot" tag="253"/>
        <item text="Reach_Depot:" tag="255"/>
        <item text="Set_Backpacks:" tag="255"/>
        <item text="Deposit_Items:" tag="255"/>
        <item text="Deposit Items" tag="252"/>
__________________________________________________________________________________________________________________________|
Created.By :  Samoxx
____________________|

______________________________________________________________
Walker Sequence :
________________|

Start
Temple
CH Stamina
- - - - - - - - - -
Training Axe
Training Sword
Training Club
Training Pally
Training Magic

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
NPC_Soft Boots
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
CH Modules_3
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
Lose PZ
Lose PZ_2
Lost
-------------------
Way to City
Way to Bank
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
Switch_Hunt_X
Continue_Hunt

__________________________________________________________________________________________________________________________|
Created.By :  Samoxx
____________________|


--]]
