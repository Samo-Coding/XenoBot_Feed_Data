local config = {
    monsterLimit = 2,
    monsterList = {"Hero"},
    EnergyRingID = 3051,
    SecondRingID = 0,
    TrashRingID = 3004
}
function getMonsterCount()
    local count = 0
    for i = CREATURES_LOW, CREATURES_HIGH do
        local creature = Creature.GetFromIndex(i)
        if (creature:isValid()) and creature:ID() ~= Self.ID() then
            if (creature:isOnScreen() and creature:isVisible() and creature:isAlive()) then
                local name = creature:Name()
                if(table.find(config.monsterList, name, true))then
                    count = count + 1
                end
            end
        end
    end
    return count
end
while(true)do
    local curRing = Self.Ring().id
    local eneRing = getActiveRingID(config.EnergyRingID)
    local secRing = getActiveRingID(config.SecondRingID)
    if (getMonsterCount() >= config.monsterLimit and curRing ~= eneRing) then
        Self.Equip(config.EnergyRingID, "<span class="highlight">ring</span>")
    elseif (getMonsterCount() < config.monsterLimit) then
        if ((Self.ItemCount(config.SecondRingID) > 0 or Self.ItemCount(secRing) > 0) and curRing ~= secRing) then
            Self.Equip(config.SecondRingID, "<span class="highlight">ring</span>")
        elseif ((Self.ItemCount(config.SecondRingID) < 1 and Self.ItemCount(secRing) < 1) and curRing ~= TrashRingID) then
            Self.Equip(config.TrashRingID, "<span class="highlight">ring</span>")
        end
    end
    sleep(400)
end