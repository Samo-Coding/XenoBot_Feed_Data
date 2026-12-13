Module.New ('Utito Tempo San', function(Module)
	if not Self.isInPz()
		and Self.Mana() >= 450
		and Self.CanCastSpell ("Utito Tempo San")
		then
		Self.Cast ("Utito Tempo San", 450)
	end
	Module:Delay (10000) --~ 10 Seconds
end)