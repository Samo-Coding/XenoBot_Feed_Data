Ring_ID = 3098

Module.New ('Ring of Healing Equiper', function(Module)
	if Self.ItemCount (Ring_ID) > 0 and Self.Ring().id ~= Item.GetRingActiveID (Ring_ID)
		then
		Self.Equip (Ring_ID, "ring")
	end
end)