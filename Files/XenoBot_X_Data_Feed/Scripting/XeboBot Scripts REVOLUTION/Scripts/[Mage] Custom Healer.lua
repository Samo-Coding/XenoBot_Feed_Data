function getMonsterCount()
    local count = 0
    for i = CREATURES_LOW, CREATURES_HIGH do
        local creature = Creature.GetFromIndex(i)
        if creature:isValid() and creature:ID() ~= Self.ID() then
            if creature:isOnScreen() and creature:isVisible() and creature:isAlive() then
                local name = creature:Name()
                if (table.find(config.monsterList, name, true)) then
                    count = count + 1
                end
            end
        end		
    end
    return count
end

function getMonstersAround(radius, ...)
    local t = {...}
    local monsters = {}
    for i = CREATURES_LOW, CREATURES_HIGH do
        local creature = Creature.GetFromIndex(i) 
        if (creature:isValid()) and creature:ID() ~= Self.ID() then
            if (creature:isOnScreen() and creature:isVisible() and creature:isAlive()) then 
                if not creature:isPlayer() then 
                    local name = creature:Name()
                    if (creature:DistanceFromSelf() <= radius) then
                        if (#t > 0 and table.contains(t, name)) or (#t == 0) then 
                            table.insert(monsters, creature)
                        end
                    end
                end
            end
        end
    end
    return monsters
end

function monstersAround(radius, ...) 
    if getMonstersAround(radius, ...) then
        return #getMonstersAround(radius, ...)
    else
        return 0
    end
end

Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end

function RefillMana()
    if (monstersAround(7) == 0) and (Self.ManaPercent() < 90) and (Self.ItemCount(238) > 0) then
		Self.UseItemWithMe(238)
    end
end	

while (true) do
	RefillMana()
	wait(200)
end