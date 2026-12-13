--[[

Loot Withdrowing:
__________________]]
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Configuration         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|

items = { 3061, 4839, 9667, 10282 }                                  --~ Items_IDs to be picked up
Next_Backpack_Opner = true                                           --~ Auto Open Next Inside Backpacks
Backpack_Checker    = true                                           --~ Check if Backpack has Empty Slots


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

-----------------------------------------------------| Next Backpack Opener |---------------------------------------------|
Module.New ('Next Backpack Opener', function(Module)
	Container.New("0")

	local To_Next_Backpack = Container.New(0)

	if Next_Backpack_Opner
		and To_Next_Backpack:EmptySlots() == 0
		and Item.isContainer(To_Next_Backpack:GetItemData(To_Next_Backpack:ItemCapacity()-1).id)
		then
		To_Next_Backpack:UseItem(To_Next_Backpack:ItemCapacity()-1, true)
	end
end)
-----------------------------------------------------| Depot Withdrawing    |---------------------------------------------|
Module.New("Depot Withdrawing",     function()
	Container.New("0")
	Container.New("1")

	local bpto = Container.New(0)
	local depo = Container.New(1)

	if depo:isOpen()
		then
		for spot, item in depo:iItems()
			do

			if table.contains(items, item.id)
				then
				depo:MoveItemToContainer(spot, bpto, Spot_Checker)
				break
			end
		end
	end
	end)
-----------------------------------------------------| Backpack Checker     |---------------------------------------------|
Module.New("Backpack Checker",      function()
	Container.New("0")

	local Backpack_To_Check = Container.New(0)

	if Backpack_Checker
		then

		if Backpack_To_Check:isOpen()
			then

			if Backpack_To_Check:EmptySlots() > 15
				then
				Check_Backpack = true
			else
				Check_Backpack = false
			end
		end
	end
	end)
-----------------------------------------------------| Spot Checker         |---------------------------------------------|
Module.New("Spot Checker",          function()
	if Check_Backpack
		then
		Spot_Checker = 17
		else
			Spot_Checker = 0
		end
		end)
