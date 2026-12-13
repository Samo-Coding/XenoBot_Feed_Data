Module.New('Soft Boots Forever', function(Module)

	local Main_BP = Container.GetFirst()

	if Self.ItemCount (6529) > 0 and Self.Feet().id ~= 3549 and not Self.isInPz()
		then

		Self.Equip(6529, "feet")

	elseif Self.isInPz()
		then

		Self.Dequip("feet", Main_BP)

	end
	
	Module:Delay(1000)
end)