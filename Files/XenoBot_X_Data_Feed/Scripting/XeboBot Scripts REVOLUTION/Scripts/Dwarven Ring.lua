function equipLifeRing()
	local count = getTargetCount(targetList)
	local BACKPACKNAME = 'Jewelled Backpack'
	local Backpack = Container.GetByName(BACKPACKNAME)
	if(count)then
		if(count >= 1) then
			if (Self.Ring().id ~= 3089) then
				for Spot = 0, Backpack:ItemCount() do
					local Ring = Backpack:GetItemData(Spot)
					if (Ring.id == 3097) then
						Backpack:MoveItemToEquipment(Spot, "ring")
					end
				end
			end
		else
			if (Self.Ring().id ~= 3099) then
				for Spot = 0, Backpack:ItemCount() do
					local Ring = Backpack:GetItemData(Spot)
					if (Ring.id == 3052) then
						Backpack:MoveItemToEquipment(Spot, "ring")
					end
				end
			end
		wait(500)
		end
	end
end

function getTargetCount(targetList)
	local n = 0
	targetList = targetList or {"Dipthrah"}
	for i = CREATURES_LOW, CREATURES_HIGH do
		local cid = Creature.GetFromIndex(i)
		if(cid:isValid() and cid:ID() ~= Self.ID())then
			if(cid:isOnScreen() and cid:isVisible() and cid:isAlive() and not cid:isPlayer())then
				if(table.find(targetList, cid:Name(), false) or (#targetList<1))then
					n = n + 1
				end
			end
		end
	end
	return n
end

while (true) do
    equipLifeRing()
    wait(1000,1500)
end  