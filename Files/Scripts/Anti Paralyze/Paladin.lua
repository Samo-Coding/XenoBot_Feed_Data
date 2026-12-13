-----------------------------------------------------| Anti Paralyze        |---------------------------------------------|
Module.New ('Anti Paralyze', function(Module)
	if Self.isParalyzed()
		or not Self.isHasted()
		and Self.CanCastSpell ("Utani Hur")
		
		then
		Self.Cast ("Utani Hur", 60)
	end
end)