while (true) do
	local pos = Self.Position()
	wait(10000)
	if Self.DistanceFromPosition(pos.x, pos.y, pos.z) == 0
		then
		Walker.Goto("Escape")
	end
end