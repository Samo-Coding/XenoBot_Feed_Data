local Loot = {3079, 3370, 3436, 8063, 3098, 3392, 8084, 3081, 3369}
local Product = {3031, 3035, 4839, 10282, 9667, 3061, 3029, 237, 239, 7642, 7643}
local LootPos = {}
-------------------------------------------------------------------------------------------------------------------
Map.GetUseItems = function (id)
    if type(id) == "string" then
        id = Item.GetID(id)
    end
    local pos = Self.Position()
    local store = {}
    for x = -7, 7 do
        for y = -5, 5 do
            if Map.GetTopUseItem(pos.x + x, pos.y + y, pos.z).id == id then
                itemPos = {x = pos.x + x, y = pos.y + y, z = pos.z}
                table.insert(store, itemPos)
            end
        end
    end
    return store
end

while(true) do
	local creatures = 0
	local spect = Self.GetSpectators(false)
	for _, creature in ipairs(spect) do
		if creature:isValid() and creature:ID() ~= Self.ID() and creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isMonster() then
			creatures = creatures + 1
		end
	end

	if creatures >= 1 then
		for _, id in ipairs(Loot) do
			local t = Map.GetUseItems(id)
			for k = 1, #t do
				table.insert(LootPos, {pos = t[k], type = 1})
			end
		end

		for _, id in ipairs(Product) do
			local t = Map.GetUseItems(id)
			for k = 1, #t do
				table.insert(LootPos, {pos = t[k], type = 2})
			end
		end

		if #LootPos > 0 then
			Targeting.Stop()
			Walker.Stop()
			Looter.Stop()
			for _, it in ipairs(LootPos) do
				Map.PickupItem(it.pos.x, it.pos.y, it.pos.z, (it.type == 1 and Item.GetID(LootBP) or Item.GetID(ProductBP)), 19, 100)
				wait(200)
			end
			LootPos = {}
			Targeting.Start()
			Walker.Start()
			Looter.Start()
		end
	end
	--wait(1000) << Test, Default is Enabled
end
