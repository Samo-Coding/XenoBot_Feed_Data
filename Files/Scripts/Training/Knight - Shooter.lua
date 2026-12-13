Module.New ('Knight Trainer', function(Module)

	if Self.CanCastSpell ("ExorI Gran")
		then
		Self.Cast ("ExorI Gran", 340)
	end

	if Self.CanCastSpell ("ExorI")
		then
		Self.Cast ("ExorI", 115)
	end
	end)