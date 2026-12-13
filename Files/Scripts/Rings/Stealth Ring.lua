Ring_ID = 3049

Module.New ('Stealth Ring Equiper', function(Module)
	if Self.ItemCount (Ring_ID) > 0 and Self.Ring().id ~= Item.GetRingActiveID (Ring_ID)
		then
		Self.Equip (Ring_ID, "ring")
	end
end)