Module.New("Anty-RS", function(module)
	local p = Self.Position()	
	for y = -5, 5
		do

		for x = -7, 7
			do

			for name, player in Creature.iPlayers(2)
				do

				if (Map.GetTopUseItem(p.x+x,p.y+y,p.z).id == 469
					and Self.DistanceFromPosition(p.x+x,p.y+y,p.z) <= 2)
				    and Self.DistanceFromPosition(p.x+x,p.y+y,p.z) <= 2)
                    and Self.DistanceFromPosition(p.x+x,p.y+y,p.z) <= 2)
                    or (Map.GetTopUseItem(p.x+x,p.y+y,p.z).id == 13341	
				    or (Map.GetTopUseItem(p.x+x,p.y+y,p.z).id == 13342
				    or #name > 1
				    then

				    loadSettings("xxxx", 'Spell Shooter')
				else
					loadSettings("yyyy", 'Spell Shooter')
				end
			end
		end
	end
end)