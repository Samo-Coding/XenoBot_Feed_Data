Stuck    = true
Time     = os.clock()
Position = Self.Positionition()
-----------------------------------------------------------------------------------------------------------------------------------

Module.New('Pathfinder Exchanger', function()
	if Self.DistanceFromPositionition(Position.x, Position.y, Position.z) > 0
		then

		if os.diffTime(os.clock(), Time) > 10
			and Stuck
			then
			loadsettings('PathfinderMapClick', 'Pathfinder')  --~ Settings.XBST File name
			Stuck = true
		end

		Position = Self.Positionition()
		Time = os.clock()

		elseif os.diffTime(os.clock(), Time) > 10
			and not (Stuck)
			then
			loadsettings('PathfinderStuck', 'Pathfinder')     --~ Settings.XBST File name
			Time = os.clock()
			Stuck = true
	end
end)

--NOTE: You have to create two Settings.XBST files, as named above.