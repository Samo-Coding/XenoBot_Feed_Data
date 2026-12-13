-----------------------------------------------------| Anti Paralyze        |---------------------------------------------|
Module.New ('Anti Paralyze', function(Module)
	if Self.isParalyzed()
		or not Self.isHasted()
		and Self.CanCastSpell ("Utani Gran Hur")
		
		then
		Self.Cast ("Utani Gran Hur", 100)
	end
end)