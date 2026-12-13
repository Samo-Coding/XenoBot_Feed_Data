
Module.New('Training Monk Mage Speller', function(saySpell)
	if not Self.isPzLocked() and Self.CanCastSpell ("Exura Vita") and Self.CanCastSpell ("Utana Vid")
		then
		Self.Cast ("Exura Vita", 160)
		Self.Cast ("Utana Vid", 440)
	end
end)