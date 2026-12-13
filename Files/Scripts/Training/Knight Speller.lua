Module.New ('Knight Trainer', function(Module)
	if Self.CanCastSpell ("Exura Ico")
		then
		Self.Cast ("Exura Ico", 40)
	end

	if Self.CanCastSpell ("Exura Gran Ico")
		then
		Self.Cast ("Exura Gran Ico", 200)
	end

	if Self.CanCastSpell ("ExorI Gran")
		then
		Self.Cast ("ExorI Gran", 340)
	end

	if Self.CanCastSpell ("ExorI")
		then
		Self.Cast ("ExorI", 115)
	end
	end)