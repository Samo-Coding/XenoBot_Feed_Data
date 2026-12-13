Module.New ('Utito Tempo', function(Module)
	if not Self.isInPz()
		and Self.Mana() >= 290
		and Self.CanCastSpell ("Utito Tempo")
		and #Self.GetTargets(7) >= 1 --~ Target: (Range) = 7 &  (Count) >= 1
		then
		Self.Cast ("Utito Tempo", 290)
	end
	Module:Delay (10000) --~ 10 Seconds
end)