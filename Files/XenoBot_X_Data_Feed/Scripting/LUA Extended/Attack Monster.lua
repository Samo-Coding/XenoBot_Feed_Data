local Config = { name = "Rotworm", rune = "avalanche", delay = 3, enabled = true }

Module.New('NoIdea', function(mod)
local c = Creature.New(Config.name)
local RuneID = 3155
if (c:isOnScreen()) then
if (not c:isFollowed()) and (Config.enabled == true) then
c:Follow()
else
Self.UseItemWithCreature(RuneID, c:ID())
wait(Config.delay * 1000)
end
end
end)
