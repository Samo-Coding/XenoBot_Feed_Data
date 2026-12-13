Module.New ('Utito Tempo San', function(Module)
	if not Self.isInPz()
		and Self.Mana() >= 450
		and Self.CanCastSpell ("Utito Tempo San")
		and #Self.GetTargets(7) >= 1 --~ Target: (Range) = 7 &  (Count) >= 1
		then
		Self.Cast ("Utito Tempo San", 450)
	end
	Module:Delay (10000) --~ 10 Seconds
end)