-------------------
-- [ Settings ] ---
------------------
local radius = 1 -- Radius to consider
local spells = {
{words = "exori", targets = 3, mana = 120}, -- Spell to cast.
{words = "exori gran", targets = 4, mana = 320},
}
local monsters = {"Nightmare", "Nightmare Scion", "Bog Raider", "Destroyer", "Death Blob"}
local playerSafe = true -- true will not cast the spell if there are players nearby (radius+2). false will execute regardless of other players, only recommended for Optional pvp.
local floorSafe = true -- true will hold fire if someone is on the floor above/below you.
local pSafeRange = radius + 6 -- how far away must other players be to cast spell
-------------------------
-- [ End of Settings ] --
-------------------------

dofile("Forgee.lua")

while true do
local targets = monstersAround(radius, unpack(monsters))
local count = 0
if playerSafe then
count = playersAround(pSafeRange)
end
if floorSafe then
local players = xrayPlayersAround(5)
for i = 1, #players do
local p = players[i]
if math.abs(Self.Position().z - p:Position().z) <= 1 then
count = count + 1
end
end
end
if count == 0 then 
if targets > 0 then
for _, spell in ipairs(spells) do
if Self.CanCastSpell(spell.words) then
if Self.Mana() > spell.mana and targets >= spell.targets then
Self.Say(spell.words)
wait(200,600)
end
end 
end
end
end
wait(400, 600)
end