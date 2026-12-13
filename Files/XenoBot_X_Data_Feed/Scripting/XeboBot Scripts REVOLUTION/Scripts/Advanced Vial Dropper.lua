local flaskID = {283, 284, 285}

Module.New('vial-dropper', function()
	--Find container with vials
	local vialContainer = Container.GetFirst()
	while vialContainer:isOpen() do
		local found = false
		for i = 1, vialContainer:ItemCount() do
			local item = vialContainer:GetItemData(i)
			if table.contains(flaskID, item.id) then
				found = true
			end
		end
		if found then
			break
		end
		vialContainer = vialContainer:GetNext()
	end
	if Self.Cap() < 200 or vialContainer:EmptySlots() < 5 then
		Self.DropFlasks(Self.Position().x, Self.Position().y, Self.Position().z)
	end
end)