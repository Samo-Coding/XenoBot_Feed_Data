local config = {
	['Frost Dragon'] = {strikes = {"exori max vis", "exori gran vis", "exori vis"}, hppc = {10, 2}, dist = 3}
} 

while (true) do
local targ = Creature.GetByID(Self.TargetID())
	for name, var in pairs(config) do

		if targ:Name() == name and targ:isAlive() and targ:DistanceFromSelf() <= var.dist
			then
			for i=1, #var.strikes do
		end
	end
end
end