local equipRingAboveDmg = 500
local ringToEquipAboveDmg = "Might ring"

--[[ DO NOT EDIT ANYTHING BELOW THIS LINE ]]--

local ringToEquipAboveDmgId = Item.GetItemIDFromDualInput(ringToEquipAboveDmg)

function battleMessageProxyCallback(proxy, text)
local first = string.match(text, "You lose ")
local dmg = tonumber(string.match(text, "%d+") or string.match(text, "%d"))
local second = string.match(text, " hitpoints due to an attack by ")

if (first and dmg and second) then
if (equipRingAboveDmg < dmg) then
while (Self.Ring().id ~= Item.GetRingActiveID(ringToEquipAboveDmgId) and Self.ItemCount(ringToEquipAboveDmgId) > 0) do
Self.Equip(ringToEquipAboveDmgId, "ring")
end
end
end
end

BattleMessageProxy.OnReceive('server', battleMessageProxyCallback)