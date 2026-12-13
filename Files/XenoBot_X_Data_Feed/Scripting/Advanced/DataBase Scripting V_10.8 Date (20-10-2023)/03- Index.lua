--[[

Supplies Index:
__________________]]
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Mana Potions          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Mana   = 0                                                       --~ Amount of Manas to Buy
Mana_ID    = 00000                                                   --~ Undefined {Mana_ID}

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Health Potions         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Buy_Health = 0                                                       --~ Amount of Healths to Buy
Health_ID  = 00000                                                   --~ Undefined {Health_ID}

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
Frags_Checker   = "!frags"                                           --~ Say This Spell to Check, How Many of Your Frags ?
-- - - - - - - - - -- ~--------------------: Teleporting :-----------|-~__________________________________________________|
Teleport_Scroll = 00000                                              --~ ID of Temple Teleportation Item to Use.
-- - - - - - - - - -- ~--------------------: Special NPC Dialogue :--|-~__________________________________________________|
NPC_Dialogue = false                                                 --~ NPC_Dialogue Functionality Performance
W1, W2, W3, W4, W5, W6, w7, w8 = "", "", "", "", "", "", "", ""      --~ Words Conservation for {NPC_Dialogue}


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Spots & Directions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|

-- - - - - - - - - -- ~--------------------: Temple.Spot :-----------|-~__________________________________________________|
Temple_X_Axis = 00000                                                --~ {X-Point} of the Temple Teleport Position Spot
Temple_Y_Axis = 00000                                                --~ {Y-Point} of the Temple Teleport Position Spot
Temple_Z_Axis = 0                                                    --~ {Z-Point} of the Temple Teleport Position Spot
-- - - - - - - - - -- ~--------------------: Temple.Direction :------|-~__________________________________________________|
Temple_Step_Direction  = "Undefined"                                 --~ Self.Step Direction {NORTH, SOUTH, EAST, WEST}
-- - - - - - - - - -- ~--------------------: Lose PZ :---------------|-~__________________________________________________|
Lose_PZ_Turn_Direction = "Undefined"                                 --~ Self.Turn Direction {NORTH, SOUTH, EAST, WEST}


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Auto Blesser          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Self_Blessing = false                                                --~ Do {Self_Blesser_Spell} Every {Blesser_Time_Delay}
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Self_Blesser_Spell = "!bless"                                        --~ Perform Blessing by Casting This Spell
Blesser_Time_Delay = 00000                                           --~ Undefined {Blesser_Time_Delay} milliseconds
Cash_Withdrawing   = "50000"                                         --~ Amount of Cash Money to withdraw for Blessing


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Special VIP Boots       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
VIP_Boots    = false                                                 --~ Permanent Equipping of {VIP_Boots_ID}
VIP_Boots_ID = 00000                                                 --~ Undefined Boots
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: If you turned this option true, Then you'll have to turn all the below {Soft Boots} options to OFFset {False}.


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Soft Boots           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Always_Wearing     = false                                           --~ Equip.Soft if {Not.in.PZ} / Equip.Normal if {In.PZ}
Normal_Boots_ID    = 00000                                           --~ Undefined Boots
Inst_Soft_Dequiper = false                                           --~ Instantaneously E/Dequiper to Avoid -> Soft-Freeze
-- - - - - - - - - -- ~--------------------: Method :----------------|-~__________________________________________________|
Traveling_Repair   = false                                           --~ Recharge Soft Boots by Travelling Through Boat
Self_Say_Repair    = false                                           --~ Recharge Soft Boots by Casting {Self_Repair_Spell}
-- - - - - - - - - -- ~--------------------: Spells :----------------|-~__________________________________________________|
Self_Repair_Spell  = "!SoftBoots"                                    --~ Recharge Soft Boots by Casting This Word
NPC_Reharge_Spell  = "soft"                                          --~ {NPC_Soft_Boots} Charging Conversation Word
Cash_Withdrawing_2 = "10000"                                         --~ Amount of Cash Money to withdraw for Charging


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Amulets & Necklaces      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Equip_Amulet  = false                                                --~ Equip Amulets ?
Normal_A_ID   = 00000                                                --~ Undefined {Normal_A_ID}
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
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|              Rings             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Equip_Ring  = false                                                  --~ Equip Rings ?
Normal_R_ID = 00000                                                  --~ Undefined {Normal_R_ID}
-- - - - - - - - - -- ~--------------------: Name.List :-------------|-~__________________________________________________|
Names_List ={                                                        --~ Chracters' Names List
{Ring_1_List = '', '', '',},                                         --~ Chracters' Names of {Ring_1_Equiper}
{Ring_2_List = '', '', '',}}                                         --~ Chracters' Names of {Ring_2_Equiper}
-- - - - - - - - - -- ~--------------------: Rings'.IDs :------------|-~__________________________________________________|
Ring_1_ID = 99999                                                    --~ Undefined {Ring_1_ID}
Ring_2_ID = 99999                                                    --~ Undefined {Ring_2_ID}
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
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|    Imbued Items & Equipments   |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Show_Equipments   = false                                            --~ Always Show Inventory Staff Equipments
Hide_Equipments   = false                                            --~ Always Hide Inventory Staff Equipments
Imbued_Equipments = false                                            --~ Equip    if {In.Fight} |OR| {Not-in.PZ}
--                                                                   --> Unequip if {In.PZ}    |OR| {Not-In.Fight}
-- - - - - - - - - -- ~--------------------: Presets.Setup :---------|-~__________________________________________________|
Preset_1 = false                                                     --~ Execute Preset (1) Items Equipments
Preset_2 = false                                                     --~ Execute Preset (2) Items Equipments
Preset_3 = false                                                     --~ Execute Preset (3) Items Equipments
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Weapon_ID_1 = 99999                                                  --~ Undefined {Weapon_ID_1}
Shield_ID_1 = 99999                                                  --~ Undefined {Shield_ID_1}
Armor_ID_1  = 99999                                                  --~ Undefined {Armor_ID_1}
Helmet_ID_1 = 99999                                                  --~ Undefined {Helmet_ID_1}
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
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Don't let any those above IDs are empty, you if you don't have a specific item, just put NINEs -> 99999 (Infinity).
--NOTE: There are 3 presets, So you can use specify them if you are using this script for multiple MCs.
--NOTE: At least there is must be a one preset enabled for script works.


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
Loots_ID      = {, , , , , , , , , , , , , , , , , , ,}              --~ IDs of Loot items, It's Set to {A2_BP}
Stackables_ID = {, , , , , , , , , , , , , , , , , , ,}              --~ IDs of Stackable items, It's Set to {A3_BP}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Those above lists are Unlimited inside its Modules, So you can add what ever you need.
--NOTE: The maximum number allowed for {Autoloo System} depend on the {OT-Server}, But normally it's set to be 20x.
--NOTE: Put an item as a reserved spot in every cascaded loots or stackables backpack, else it will moved inside the next.


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Summon             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Skullfrost   = false                                                 --~ Auto Summon Skullfrost for Knight.
Emberwing    = false                                                 --~ Auto Summon Emberwing for Paladins.
Grovebeast   = false                                                 --~ Auto Summon Grovebeast for Druids.
Thundergiant = false                                                 --~ Auto Summon Thundergiant for Sorcerers.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Wand of Darkness        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Wand_of_Darkness = true                                              --~ Auto Conjuring Wand of Darkness For Sorcerers.
Normal_Weapon_ID = 00000                                             --~ The ID of The Normal Wand or Rod.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Utura Gran           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Utura_Gran = false                                                   --~ Auto Casting {Intense Recovery} Spell

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Dynamic Lure          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
File_Name_1 = "Name"                                                 --~ File Name to Start Dynamic Luring (XBST Name_1)
File_Name_2 = "Name"                                                 --~ File Name to Stop Dynamic Luring (XBST Name_2)

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Rashid Checker        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Sample_Item_ID_1 = 00000                                             --~ A Sample_1 of Item to Check Rashid Seller.
Sample_Item_ID_2 = 00000                                             --~ A Sample_2 of Item to Check Rashid Seller.
Sample_Item_ID_3 = 00000                                             --~ A Sample_3 of Item to Check Rashid Seller.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Sheck Spot           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Spot_X_Axis = 00000                                                  --~ {X-Point} of the Spot Position.
Spot_Y_Axis = 00000                                                  --~ {Y-Point} of the Spot Position.
Spot_Z_Axis = 0                                                      --~ {Z-Point} of the Spot Position.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Pathfinder           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Pathfinder = false                                                   --~ Changing Pathfinder While Hunting & Leaving.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Stamina Refiller      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Stamina_Refiller = false                                             --~ Enable or Disable Function Execution.
Stamina_Refil_ID = 20138                                             --~ The Stamina Refil Item ID to be used.
Current_Stamina  = 15 * 60                                           --~ Amount of Stamina to use Stamina_Refil_ID Item.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Backpack"                                                 --~ A1_:  Main
A2_BP   = "Backpack"                                                 --~ A2_:  Loot
A3_BP   = "Backpack"                                                 --~ A3_:  Stackable
A4_BP   = "Backpack"                                                 --~ A4_:  Rings
A5_BP   = "Backpack"                                                 --~ A5_:  Dwarven Rings
A6_BP   = "Backpack"                                                 --~ A6_:  SSA
A7_BP   = "Backpack"                                                 --~ A7_:  Amulets
A8_BP   = "Backpack"                                                 --~ A8_:  Runes
A9_BP   = "Backpack"                                                 --~ A9_:  Ammunition
A10_BP  = "Backpack"                                                 --~ A10_: Potions
A11_BP  = "Backpack"                                                 --~ A11_: Tools
Num_BPs = 11                                                         --~ Number of Backpacks
-- - - - - - - - - -- ~--------------------: Next.Backpack.Opener :--|-~__________________________________________________|
Next_Backpack_Opener = false                                         --~ Auto Open Next Backpacks {Loot, Stackable} ?
Next_Opener_In_PZ    = false                                         --~ Auto Open Next Backpack in Protection Zone Too ?
-- - - - - - - - - - - - - |                                         --~--------------------------------------------------|
Hotkey_2 = 46                                                        --~ {Delete.Button} NO.46 {Registered.Hotkey} Enabled
-- - - - - - - - - -- ~--------------------: Inside.BP.Opener     :--|-~__________________________________________________|
Inside_SSA_BP_Opener = false                                         --~ Auto Open Next.Inside SSA Backpack ? if Last
Inside_A_BP_Opener   = false                                         --~ Auto Open Next.Inside Amulets Backpack ? if Last
Inside_R_BP_Opener   = false                                         --~ Auto Open Next.Inside Rings Backpack ? if Last
-- - - - - - - - - -- ~--------------------: Inside.Runes.BP.Opener  :--|-~_______________________________________________|
local To_Next_Backpack = Container.New(0)                            --~ Fixed Local Input, Not to Edit or Change
local Next_R_BP_Sorter = false                                       --~ Stopping 'Rune Sorter'_M and Start its_'2'_M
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
print("Hunting Place [Vocation.Level+]"
.. "\n-----------------------"
.. "\n\nMain     = "..Main_BP..""
.. "\nLoot       = "..A2_BP..""
.. "\nStackable  = "..A3_BP..""
.. "\nRings      = "..A4_BP..""
.. "\nD.Rings    = "..A5_BP..""
.. "\nSSA        = "..A6_BP..""
.. "\nAmulets    = "..A7_BP..""
.. "\nRunes      = "..A8_BP..""
.. "\nAmmunition = "..A9_BP..""
.. "\nPotions    = "..A10_BP..""
.. "\nTools      = "..A11_BP.."")
wait (500)

Self.Say (Self_Blesser_Spell)

print ("Auto { Self_Blessing }\nWas performed for first execution\nNow, You have got full blessing")
wait (500)

print ("Registered.Hotkey:\n{ Gold_Changer } Enabled by default\nPress: INSERT.Key to control")
wait (500)

print ("Registered.Hotkey:\n{ Next_Backpack_Opener }\nPress: DELETE.Key to control")
wait (500)

print ("Anti Red-Skull System Notes\nPlease, Make Sure that\nYour current frags are lower than\nThe frags that you set in settings")
wait (500)

Self.Say (Frags_Checker)
wait (500)

print ("Created By:  { Samoxx }")
wait (500)

if  #Container.GetAll() >= Num_BPs
	then
	print ("Backpacks were opened Successfully")
else
end

print ("Starting Walker ..")
wait (500)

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
		wait (500)
------------~ P <--------------| Depot           |----------------------|
        elseif Label == "Depot"
        	then
        	print ("Trying to reach a depot")
            wait (500)
------------~ P <--------------| Reach_Depot     |----------------------|
        elseif Label == "Reach_Depot"
        	then
        	print ("Attempt to Reach a Depot\nSuccessfully ..")
            wait (500)
------------> F ~--------------| Set_Backpacks   |----------------------|
        elseif Label == "Set_Backpacks"
        	then
        	Self.CloseContainers()
        	
        	print ("Resetting your Backpacks, Please wait..")
            wait (500)
------------~ P <--------------| Deposit_Items   |----------------------|
        elseif Label == "Deposit_Items"
        	then
            print ("Depositing your items, Please wait..")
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
            	or Self.ItemCount (Health_ID) < (Buy_Health - 10)
            	then
            	print ("Low Potions, Going back to buy Potions")
                wait (500)

                gotoLabel ("Way to NPC_P")

                print ("On way to the NPC Potions, Going ..")

                Walker.Start()

                elseif Self.ItemCount (Rune1_ID) < (Buy_Rune1 - 10)
                	or Self.ItemCount (Rune2_ID) < (Buy_Rune2 - 10)
                	then
                	print ("Low Runes, Going back to buy Runes")
                	wait (500)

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
        		or (Self.ItemCount(Rune2_ID)   < Buy_Rune2)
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
                    Self.ShopBuyItem(Mana_ID, 100)
                end

                if (Self.ItemCount(Health_ID) < Buy_Health)
                    then
                    Self.ShopBuyItem(Health_ID, 100)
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

                if (Self.ItemCount(Rune2_ID) < Buy_Rune2)
                    then
                    Self.ShopBuyItem(Rune2_ID, 100)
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

            Module.Stop  ('Dwarven Ring')
            Module.Start ('Executor')
            Module.Start ('Safer Energy Ring')
------------> F ~--------------| NPC_Bank_W      |----------------------|
        elseif Label == "NPC_Bank_W"
            then
            print ("Withdrawing Gold now, Please wait..")

            Walker.Stop()

            Self.SayToNpc ({"hi", "Withdraw", Cash_Withdrawing, "yes"}, 100)
            
            Self.Say (Self_Blesser_Spell)

            Walker.Start()
------------> F ~--------------| NPC_Bank_W_2    |----------------------|
        elseif Label == "NPC_Bank_W_2"
            then
            print ("Withdrawing Gold now, Please wait..")

            Walker.Stop()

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
            wait (500)

            Walker.Stop()

            gotoLabel ("Start_Hunt")

            Walker.Start()
------------> F ~--------------| End_Reverse     |----------------------|
        elseif Label == "End_Reverse"
        	then
        	print ("End point of the Reverse Hunting Cave, Rounding..")
            wait (500)

            Walker.Stop()

            gotoLabel ("Start_Reverse")

            Walker.Start()

--_______________________________________________________________________--
------------~ P <--------------| Switch_Hunt_X   |----------------------|
        elseif Label == "Switch_Hunt_1"
            or Label == "Switch_Hunt_2"
            or Label == "Switch_Hunt_3"
            or Label == "Switch_Hunt_4"
            or Label == "Switch_Hunt_5"
            then
            print ("Switch Hunting other side ..")
------------> F ~--------------| Delay           |----------------------|

        elseif Label == "Delay"
        	then
            print ("Anti-Deviation\nDelay the Bot for 1 Second ..")

            Targeting.Stop()
            Looter.Stop()
            Walker.Stop()

            wait (1000)

            Targeting.Start()
            Looter.Start()
            Walker.Start()

--_______________________________________________________________________--
------------~ P <--------------| Way to Bank     |----------------------|
        elseif Label == "Way to Bank"
        	then
        	print ("On way to the Bank, Going ..")

--_______________________________________________________________________--
------------~ F <--------------| Executor Labels |----------------------|
        elseif Label == "Leaving_1"
        	or Label == "Leaving_2"
        	or Label == "Leaving_3"
        	or Label == "Leaving_4"
        	or Label == "Leaving_5"
        	or Label == "Leave_Hunt"
        	or Label == "Way to City"
        	then
        	if Dwarven_Ring
        		and Self.ItemCount (3097) > 0
        		then
        		print ("Anti { Hicks-Drunk } System Enabled\nEquipping Dwarven Ring ..")

        		Module.Stop  ('Safer Energy Ring')
        		Module.Stop  ('Executor')
        		Module.Stop  ('Ring_1 Equiper')
        		Module.Stop  ('Ring_2 Equiper')
        		Module.Start ('Dwarven Ring')
        	end

--_______________________________________________________________________--
------------~ F <--------------| Start_Lure      |----------------------|
        elseif Label == "Start_Lure"
            then
            loadSettings (File_Name_1, "Dynamic Lure")
------------~ F <--------------| Stop_Lure       |----------------------|
        elseif Label == "Stop_Lure"
            then
            loadSettings (File_Name_2, "Dynamic Lure")

--_______________________________________________________________________--
------------> F ~--------------| CH Rashid       |----------------------|
        elseif Label == "CH Rashid"
            then
            print ("Items Has Been Detected\nRetrying to Trade Again ..") 

            if Self.ItemCount (Sample_Item_ID_1) >= 1
            	or Self.ItemCount (Sample_Item_ID_2) >= 1
            	or Self.ItemCount (Sample_Item_ID_3) >= 1
            	then
            	gotoLabel("Rashid")
            end

--_______________________________________________________________________--
------------~ P <--------------| CH Spot         |----------------------|
        elseif Label == "CH Spot"
            then
            print ("Passing Spot, Going ..")   
------------> F ~--------------| Spot Function   |----------------------|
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
------------> F ~--------------| Load Field P    |----------------------|
        elseif Label == "Start_Hunt"
        	or Label == "Start_Reverse"
            then

            if Pathfinder
                then
                loadSettings ("Pathfinder Clear", "Pathfinder")
                loadSettings ("Pathfinder Field", "Pathfinder")
            end
------------> F ~--------------| Load Map P      |----------------------|
        elseif Label == "Leaving_1"
            or Label == "Leaving_2"
            or Label == "Leaving_3"
            or Label == "Leaving_4"
            or Label == "Leaving_5"
            or Label == "Leave_Hunt"
            then

            if Pathfinder
                then
                loadSettings ("Pathfinder Clear", "Pathfinder")
                loadSettings ("Pathfinder Map", "Pathfinder")
            end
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
------------> F ~--------------| Teleporting     |----------------------|
        elseif Label == "Teleporting"
        	then

        	if Self.ItemCount (Teleport_Scroll) > 0
        		then
        		print ("Temple teleport scroll was found\nUsing it to TP now")
        		wait (500)

        		Self.UseItem(Teleport_Scroll)

        	else
        		print ("Failed to Teleporting: Mode is\nDisabled or Item was not found")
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
-----------------------------------------------------| Self Say Repair      |---------------------------------------------|
Module.New ('Self Say Repair',      function(Module)
    if Self_Say_Repair
    	and Self.ItemCount (6530) > 0
        then
        print ("{ Soft_Boots } is worn, Self-Repairing..")
        wait (500)
        
        Self.Say (Self_Repair_Spell)

        print ("{ Soft_Boots } was repaired Successfully")
    end
    end)
-----------------------------------------------------| Inst Soft Dequiper   |---------------------------------------------|
Module.New ('Inst Soft Dequiper',   function(Module)
    if Inst_Soft_Dequiper
        and Self.ItemCount (6529) > 0
        and Self.Feet().id ~= 3549
        then
        Self.Dequip ("feet", Main_BP)

        print ("{ Soft_Boots }, Instantaneous Dequiper ..")
        
        Self.Equip (6529, "feet")
    end
    Module:Delay (120000)
    end)
-----------------------------------------------------| Executor             |---------------------------------------------|
Module.New ('Executor',             function(Module)
        for _, name in ipairs(Names_List)
                do

                if Self.Name() == name.Ring_1_List
                        then
                        Module.Start ('Ring_1 Equiper')
                        Module.Stop ('Ring_2 Equiper')

                        elseif Self.Name() == name.Ring_2_List
                                then
                                Module.Start ('Ring_2 Equiper')
                                Module.Stop ('Ring_1 Equiper')
                        end
                end
                end)
-----------------------------------------------------| Amulet Equiper       |---------------------------------------------|
Module.New ('Amulet Equiper',       function(Module)
    if Equip_Amulet
    	and Self.ItemCount (Amulet_ID) > 0
    	and Self.Amulet().id ~= Equipped_A_ID
        then
        Self.Equip (Amulet_ID, "amulet")

        print ("The { Amulet_ID } was equipped Successfully")

    elseif Equip_Amulet
    	and Self.ItemCount (Amulet_ID) <= 0
    	and Self.Amulet().id ~= Equipped_A_ID
        then
        Self.Equip (Normal_A_ID, "amulet")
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
Module.New ('Ring_1 Equiper',       function(Module)
    if Equip_Ring
    	and Self.ItemCount (Ring_1_ID) > 0
    	and Self.Ring().id ~= Item.GetRingActiveID (Ring_1_ID)
    	and not Self.isInPz()
        then
        Self.Equip (Ring_1_ID, "ring")

        print ("The { Ring_1_ID } was equipped Successfully")

    elseif Equip_Ring
    	and Self.ItemCount (Ring_1_ID) <= 0
    	and Self.Ring().id ~= Item.GetRingActiveID (Ring_1_ID)
    	or  Self.isInPz()
        then
        Self.Equip (Normal_R_ID, "ring")
        end
end, false)
-----------------------------------------------------| Ring_2 Equiper       |---------------------------------------------|
Module.New ('Ring_2 Equiper',       function(Module)
    if Equip_Ring
    	and Self.ItemCount (Ring_2_ID) > 0
    	and Self.Ring().id ~= Item.GetRingActiveID (Ring_2_ID)
    	and not Self.isInPz()
        then
        Self.Equip (Ring_2_ID, "ring")

        print ("The { Ring_2_ID } was equipped Successfully")

    elseif Equip_Ring
    	and Self.ItemCount (Ring_2_ID) <= 0
    	and Self.Ring().id ~= Item.GetRingActiveID (Ring_2_ID)
    	or  Self.isInPz()
        then
        Self.Equip (Normal_R_ID, "ring")
    end
end, false)
-----------------------------------------------------| Dwarven Ring         |---------------------------------------------|
Module.New ('Dwarven Ring',         function(Module)
	if Self.isDrunk()
		then

		if Creature:HealthPercent() >= Dequiper_Energy_Ring_HP
			and Self.Ring().id ~= Item.GetRingActiveID (3097)
			then
			Self.Equip(3097, "ring")

			elseif Energy_Ring
				and Creature:HealthPercent() <= Safer_Energy_Ring_HP
				and Self.Ring().id ~= Item.GetRingActiveID (3051)
				then
				Self.Equip(3051, "ring")
			end
		end
end, false)
-----------------------------------------------------| Energy Ring Safer    |---------------------------------------------|
Module.New ('Safer Energy Ring',    function(Module)
    if Energy_Ring
    	and Creature:HealthPercent() <= Safer_Energy_Ring_HP
    	and Self.ItemCount (3051) > 0
    	and Self.Ring().id ~= 3088
        then
        Module.Stop ('Executor')
        Module.Stop ('Ring_1 Equiper')
        Module.Stop ('Ring_2 Equiper')

        Self.Equip (3051, "ring")

        print ("Safer { Energy Ring } Enabled ..")

    elseif Energy_Ring
    	and Creature:HealthPercent() >= Dequiper_Energy_Ring_HP
        then
        Module.Start ('Executor')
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
	local SSA_Backpack = Container.New(A6_BP)

	if Self.ItemCount(3081) < 1
		and Inside_SSA_BP_Opener
		then
		print("SSA were not found to Equip,\nOpening the next backpack inside ..")
		
		SSA_Backpack:UseItem(SSA_Backpack:ItemCount()-1, true)
	end
	Module:Delay (1000)
	end)
-----------------------------------------------------| Inside.A BP Opener   |---------------------------------------------|
Module.New ('Inside.A BP Opener',   function(Module)
	local Amulets_Backpack = Container.New(A7_BP)

	if Self.ItemCount(Amulet_ID) < 1
		and Inside_A_BP_Opener
		then
		print("Amulets were not found to Equip,\nOpening the next backpack inside ..")
		
		Amulets_Backpack:UseItem(Amulets_Backpack:ItemCount()-1, true)
	end
	Module:Delay (1000)
	end)
-----------------------------------------------------| Inside.R BP Opener   |---------------------------------------------|
Module.New ('Inside.R BP Opener',   function(Module)
	local Rings_Backpack = Container.New(A4_BP)

	if Self.ItemCount(Ring_1_ID) < 1
		or Self.ItemCount(Ring_2_ID) < 1
		and Inside_R_BP_Opener
		then
		print("Rings were not found to Equip,\nOpening the next backpack inside ..")
		
		Rings_Backpack:UseItem(Rings_Backpack:ItemCount()-1, true)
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
    Module:Delay (500) --~ Dealy, Elasticity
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
    Module:Delay (500) --~ Dealy, Elasticity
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
            Main_Backpack:MoveItemToContainer(spot, Container.New(A6_BP):Index())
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
            Main_Backpack:MoveItemToContainer(spot, Container.New(A6_BP):Index())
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
-----------------------------------------------------| Ammunition Sorter    |---------------------------------------------|
Module.New ("Ammunition Sorter",    function(Module)
    local items = {Ammo1_ID, Ammo2_ID}
    local Main_Backpack = Container(Main_BP)

    for spot, item in Main_Backpack:iItems()
    	do

        if (table.contains(items, item.id))
        	then
            Main_Backpack:MoveItemToContainer(spot, Container.New(A7_BP):Index())
            break
        end
    end
    Module:Delay (500) --~ Dealy, Elasticity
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
-----------------------------------------------------| Skullfrost           |---------------------------------------------|
Module.New ('Skullfrost',           function(Module)
	if Skullfrost
		and not Self.isInPz()
		and Self.Mana() >= 1000
		and Self.CanCastSpell ("Utevo Gran Res Eq")
		then
		Self.Cast ("Utevo Gran Res Eq")
	end
    Module:Delay (10000)
    end)
-----------------------------------------------------| Emberwing            |---------------------------------------------|
Module.New ('Emberwing',            function(Module)
    if Emberwing
    	and not Self.isInPz()
        and Self.Mana() >= 2000
        and Self.CanCastSpell ("Utevo Gran Res Sac")
        then
        Self.Cast ("Utevo Gran Res Sac")
    end
    Module:Delay (10000)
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

        wait (10000) -- 10 Seconds

        Self.Cast ("Exevo Gran Mort", 250)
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
-----------------------------------------------------| Script Control       |---------------------------------------------|
Module.New('Script Control', function(Sender)
    if talk == true
        then
            Self.PrivateMessage("Samoxx", "Botting [Samoxx] Script Drakens Wall")
            wait (500)
            Self.PrivateMessage("Samox", "Botting [Samoxx] Script Drakens Wall")
            wait (500)
            Self.PrivateMessage("Mini Samoxx", "Botting [Samoxx] Script Drakens Wall")
            wait (500)
            Self.PrivateMessage("Samoxx Knight", "Botting [Samoxx] Script Drakens Wall")
            wait (500)
            Self.PrivateMessage("Samoxx Mort", "Botting [Samoxx] Script Drakens Wall")
        end
        Sender:Delay(20000)
    end)
-----------------------------------------------------| Script Control Func  |---------------------------------------------|
PrivateMessageProxy.OnReceive("Replier1", function (_, speaker, level, text)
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
Supplies C_1
Supplies C_2
Supplies C_3
CH Supplies_2
Supplies Count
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
Start_Reverse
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
Supplies C_1
NPC_Runes
Supplies C_2
NPC_Ammunition
Supplies C_3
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
Pathfinder F
Alesar
Nah_Bob
Yaman
Haroun
Rashid
Pathfinder M
Travel to C
CH Travel to C
Yasir
Travel to T_2
CH T to T_2
Travel to O
CH T to O
Edmund
Way to Bank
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
Start_Reverse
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
-------------------
Ghost Checker
Ghost Ship
Skipped Ghost
-------------------
Pathfinder F
Pathfinder M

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
Sunday, April 4, 2021 6:30 PM

Version_Code: 10.5 Parallel_ADVANCED Modulation.


______________________________________________________________|
Personal Contacts :
__________________|

Facebook : /Hassan.El3tar
Twitter  : /HassanEl3tar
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
