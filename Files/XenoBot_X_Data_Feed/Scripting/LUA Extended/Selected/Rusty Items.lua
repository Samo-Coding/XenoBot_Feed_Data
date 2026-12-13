
local indexOfMainBackpack = 0 -- Name, index or id of container

local indexOfLootBackpack = 1 -- Name, index or id of container

local rustRemover = "flask of rust remover"

local rustyItemList = {8894, 8895, 8896, 8897, 8898, 8899}

local keepItemList = {"crown armor", "dragon scale mail", "magic plate armor", "golden armor", "paladin armor", "knight legs", "crown legs", "golden legs", "knight armor"}

local trashItemList = {"chain armor", "scale armor", "brass armor", "plate armor", "studded legs", "chain legs", "brass legs", "plate legs"}





--[[ DO NOT EDIT ANYTHING BELOW THIS LINE ]]--



function isMonsterBody(name)

	local monsterBodyNames = {"The", "Demonic", "Dead", "Slain", "Dissolved", "Remains", "Elemental", "Split"}

	for _, element in ipairs(monsterBodyNames) do

		if name:find(element) then

			return true

		end

	end

	return false

end



Module.New("unrusters", function()

	local _rustRemoverSlot = nil

	local _rustyItemListlot = nil



	local mainBP = Container.New(indexOfMainBackpack)

	local loopBP = Container.New(indexOfLootBackpack)



	if (mainBP:Index() == loopBP:Index() and mainBP:Index() > 0 and loopBP:Index() > 0) then

		print("MAIN AND LOOT BP MUST BE OTHER CONTAINERS")

		return

	end



	if (not isMonsterBody(mainBP:Name())) then

        for slot, item in mainBP:iItems() do

            if (item.id == Item.GetItemIDFromDualInput(rustRemover) and _rustRemoverSlot == nil) then

                _rustRemoverSlot = slot

            end



            if (table.contains(rustyItemList, item.id) and _rustyItemListlot == nil) then

                _rustyItemListlot = slot

            end



            if (_rustRemoverSlot and _rustyItemListlot) then

                mainBP:UseItemWithContainerItem(_rustRemoverSlot, mainBP, _rustyItemListlot)

                break

            end

        end

	end



	for slot, item in mainBP:iItems() do

    	if (table.find(keepItemList, Item.GetItemNameFromDualInput(item.id))) then

    		mainBP:MoveItemToContainer(slot, loopBP:Index(), loopBP:ItemCapacity()-1)

    		break

    	end



    	if (table.find(trashItemList, Item.GetItemNameFromDualInput(item.id))) then

    		mainBP:MoveItemToGround(slot, Self.Position().x, Self.Position().y, Self.Position().z)

    		break

    	end

    end

end)