-----------------------------------------------------| Anti Paralyze        |---------------------------------------------|
Module.New ('Anti Paralyze', function(Module)
	if Self.isParalyzed()
		or not Self.isHasted()
		and Self.CanCastSpell ("Utani Tempo Hur")
		
		then
		Self.Cast ("Utani Tempo Hur", 100)
	end
end)