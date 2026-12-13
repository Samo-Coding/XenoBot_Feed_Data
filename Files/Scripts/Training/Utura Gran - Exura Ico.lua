Module.New ('Knight Trainer', function(Module)

	if Self.CanCastSpell ("Utura Gran")
		then
		Self.Cast ("Utura Gran", 165)
	end

	if Self.CanCastSpell ("Exura Ico")
		then
		Self.Cast ("Exura Ico", 40)
	end
	end)