--Advanced Health and Mana Controls-
--=== MADE === BY === SOUL4SOUL ===-
------===== Version  4.2 =====------

local maxmanaspell = 'utani gran hur'

local manarules = {
    {itemid=268, mppc=30, tomppc=70, cast=false}, --mana potion #set tomppc and mppc at the same value if you only want to use a potion when mana below XX% ex. mppc=70, tomppc=70
    {itemid=237, mppc=50, tomppc=90, cast=false}, --strong mana potion
    {itemid=238, mppc=60, tomppc=90, cast=true} --great mana potion
}
---------------------------------------------
---------------------------------------------
---------------------------------------------
local function getCreaturesOnScreen() --return false if no creatures in range
    for index = CREATURES_LOW, CREATURES_HIGH do
        local creature = Creature.GetFromIndex(index)
        if (creature:isValid()) then
            if (creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:ID() ~= Self.ID() and not creature:isMonster(cid)) then
                return true
            end
        end
    end
    return false
end

local function manapc(maxmana, curmana)
    return ((curmana/maxmana) * 100)
end
---------------------------------------------
---------------------------------------------
---------------------------------------------
while (true) do
    for _, c in ipairs(manarules) do
        if c.cast then --dont bother checking the others params if your not going to cast it
            if manapc(Self.MaxMana(), Self.Mana()) <= c.mppc and Self.ItemCount(c.itemid) > 0 then
                if not getCreaturesOnScreen() then
                    repeat
                        delayWalker(1400)
                        Self.UseItemWithMe(c.itemid)
                        sleep(math.random(1000,1200))
                    until (manapc(Self.MaxMana(), Self.Mana()) >= c.tomppc or getCreaturesOnScreen() or Self.ItemCount(c.itemid) < 1)
                else --creatures are in rannge
                    delayWalker(math.random(150, 250))
                    Self.UseItemWithMe(c.itemid)
                    sleep(math.random(910,950))
                end
                skip = true
            end
        end
    end

    if manapc(Self.MaxMana(), Self.Mana()) >= 95 and math.random(1, 23) == 5 and skip == false then --mana > 95% try to cast spell
            Self.Say(maxmanaspell)
    end

    skip = false
    sleep(100)
end