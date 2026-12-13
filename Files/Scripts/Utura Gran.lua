Module.New ('Intense Recovery', function(Module)
	if not Self.isInPz()
		and Self.CanCastSpell (Runner_Spell)
		then
		Self.Cast ("Utura Gran", 165)
	end
end)
