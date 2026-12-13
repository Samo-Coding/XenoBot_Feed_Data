{

    'Corym Charlatan',

    'Corym Skirmisher',

    'Corym Vanguard',

    'Rorc'

}

  

function getMonsterCount()

    local count = 0

    for k, v in ipairs(Self.GetTargets(range)) do

        if table.find(monsterList, v:Name()) then

            count = count + 1

        end

    end

    return count

end



RingID = Item.GetItemIDFromDualInput(RingID)

local activeID = Item.GetRingActiveID(RingID)

Module('Ring Changer', function(ring)

    local count = getMonsterCount()

    if count >= amount and Self.Ring().id ~= activeID and Self.ItemCount(RingID) >= 1 then

        Self.Equip(RingID, "ring")

    elseif count < amount and Self.Ring().id == activeID then

        Self.Equip(RingID2, "ring")

    end

    ring:Delay(400)

end)