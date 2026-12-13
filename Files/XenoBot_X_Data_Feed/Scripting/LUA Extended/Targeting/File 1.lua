local config = {
['exori gran'] = { names = {'Sea Serpent', 'Young Sea Serpent'}, count = 3, radius = 1, priority = 10, mana = 340},
['exori'] = { names = {'Sea Serpent', 'Young Sea Serpent'}, count = 2, radius = 1, priority = 5, mana = 115},
['exori ico'] = { names = {'Sea Serpent', 'Young Sea Serpent'}, count = 1, radius = 1, priority = 3, mana = 40}
}

function getCreatureCount(pos, radius, names)
local n = 0
for i = CREATURES_LOW, CREATURES_HIGH do
local creature = Creature.GetFromIndex(i)
if creature:isOnScreen() and creature:isAlive() then
if getDistanceBetween(creature:Position(), pos) <= radius then
if table.find(names, creature:Name()) then
n = n + 1
end
end
end
end
return n
end

while true do
for spell, data in pairs(config) do
local amt = getCreatureCount(Self.Position(), data.radius, data.names)
if amt >= data.count then
if Self.CanCastSpell(spell) then
Self.Cast(spell, data.priority, data.mana)
wait(200, 600)
end
end
end
sleep(50)
end