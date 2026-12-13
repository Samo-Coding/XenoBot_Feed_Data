--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Main_BP  = Container.GetFirst()                                --~ Fixed Local Input, Not to Edit or Change
-- - - - - - - - - -- ~--------------------: Intro.Settings :--------|-~__________________________________________________|
Targeting.Start()                                                    --~ Set {Targeting} Option Enabled, else set to .Stop
Walker.Start()                                                       --~ Set {Walker}    Option Enabled, else set to .Stop
Looter.Stop()                                                        --~ Set {Looter}    Option Enabled, else set to .Stop
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Auto Blesser          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Self_Blessing = true                                                 --~ Do {Self_Blesser_Spell} Every {Blesser_Time_Delay}
-- - - - - - - - - -- ~--------------------: Settings :--------------|-~__________________________________________________|
Self_Blesser_Spell = "!bless"                                        --~ Perform Blessing by Casting This Spell
Blesser_Time_Delay = 60000                                           --~ Every 1 Minute
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Autoloot Sorter        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Autoloot_System = true                                               --~ Perform Autoloot Sorter System
-- - - - - - - - - -- ~--------------------: Items.Data :------------|-~__________________________________________________|
Loots_ID = {27509}                                                   --~ IDs of Loot items, It's Set to {A2_BP}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Utura Gran           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Utura_Gran = true                                                    --~ Auto Casting {Intense Recovery} Spell
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Backpacks Setup        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Main_BP = "Backpack of Holding"                                      --~ A1_:  Main
A2_BP   = "Orange Backpack"                                          --~ A2_:  Loot
A3_BP   = "Red Backpack"                                             --~ A3_:  Health Potions
A4_BP   = "Purple Backpack"                                          --~ A4_:  Mana Potions
Num_BPs = 4                                                          --~ Number of Backpacks
-- - - - - - - - - -- ~--------------------: Next.Backpack.Opener :--|-~__________________________________________________|
Next_Backpack_Opener = true                                          --~ Auto Open Next Backpacks {Loot, Stackable} ?
-- - - - - - - - - - - - - |                                         --~--------------------------------------------------|
Hotkey_2 = 46                                                        --~ {Delete.Button} NO.46 {Registered.Hotkey} Enabled
-- - - - - - - - - -- ~--------------------: Inside.Runes.BP.Opener  :--|-~_______________________________________________|
local To_Next_Backpack = Container.New(0)                            --~ Fixed Local Input, Not to Edit or Change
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
        Walker.Delay (1700 * Num_BPs)

        print ("Opening your Backpacks, Please wait..")

        Self.CloseContainers()
        Self.OpenMainBackpack(true):OpenChildren(
        {A2_BP, true},
        {A3_BP, true},
        {A4_BP, true})

        wait (200, 500)
    end
end)
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Intro Functions       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
print("Hunting Place [Vocation.Level+]"
.. "\n-----------------------"
.. "\n\nMain   = "..Main_BP..""
.. "\nLoot     = "..A2_BP..""
.. "\nHealth.P = "..A3_BP..""
.. "\nMana.P   = "..A4_BP.."")
wait (500)
Self.Say (Self_Blesser_Spell)
if  #Container.GetAll() >= Num_BPs
	then
	print ("Backpacks were opened Successfully")
else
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
--________________________________________________________________________________________________________________________|
Module.New("C.Rubbish Dropper",     function(mod)
    local pos = Self.Position()
    Self.DropItem(pos.x, pos.y, pos.z, 20131)
end)
--________________________________________________________________________________________________________________________|