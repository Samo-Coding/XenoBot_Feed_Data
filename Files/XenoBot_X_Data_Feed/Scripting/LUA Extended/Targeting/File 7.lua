local spellName = "exori gran" -- Spell to use
local spellRange = 1 
local spellCount = 1
local pvpServer = true -- PvP Server? true/false
local creaturesToHit = {"Deepling", "Deepling Warrior", "Deepling Spellsinger"} -- List of monsters to hit

if pvpServer and maround(spellRange, unpack(creaturesToHit)) >= spellCount and paround(7, true) == 0 and cancast(spellName) then
cast(spellName)
elseif not pvpServer and maround(spellRange, unpack(creaturesToHit)) >= spellCount and cancast(spellName) then
cast(spellName) 
end

As i was testing a few things, I noticed that if I create a script such as:

cast('exori')
end
