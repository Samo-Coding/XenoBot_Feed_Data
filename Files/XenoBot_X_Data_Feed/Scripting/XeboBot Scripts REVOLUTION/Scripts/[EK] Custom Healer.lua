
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


function RefillMana()
    if (monstersAround(6) == 0) and (Self.ManaPercent() < 90) and (Self.ItemCount(268) > 0) then
		Self.UseItemWithMe(268) 
    end
end	


Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end

Self.HealthPercent = function ()
    return math.abs(Self.Health() / (Self.MaxHealth() * 0.01))
end

function UseGHP()
    if (Self.HealthPercent() < 75) and (Self.HealthPercent() > 50) and (Self.Mana() > 150) and (Self.ItemCount(239) > 0) then
		Self.UseItemWithMe(239)
    end
end	

function UseSHP()
    if (Self.HealthPercent() < 90) and (Self.HealthPercent() > 76) and (Self.Mana() > 150) and (Self.ItemCount(236) > 0) then
		Self.UseItemWithMe(236)
		wait(300)
    end
end	


while(true)do
	RefillMana()
	UseGHP()
	UseSHP()
	wait(100)
end