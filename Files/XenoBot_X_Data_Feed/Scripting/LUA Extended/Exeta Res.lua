local utitoTimer = 10 -- interval to cast utito tempo when creature is near
local radius = 2 -- radius of selfpos to count creatures
local creatureList = {"Demon", "Vexclaw", "Hellflayer", "Grimeleech"} -- creaturelist
local creatureAmount = 2 -- if total creature amount is above this, cast utito tempo
local timer = utitoTimer -- defualt value
 
for i = 1, #creatureList do
    creatureList[i] = creatureList[i]:lower()
end
 
function monstersAround(radius)
    local tbl = {}
    for i = CREATURES_LOW, CREATURES_HIGH do
        local c = Creature.New(i)
        if (c:isValid() and not c:isSelf()) then
            if (c:isOnScreen() and c:isVisible() and c:isAlive()) then
                if (c:DistanceFromSelf() <= radius) then
                    tbl[#tbl+1] = c:Name():lower()
                end
            end
        end
    end
    return tbl
end
 
Module.New("Exeta Res", function(mod)
    local mAround = monstersAround(radius)
    for i = 1, #mAround do
        if (table.contains(creatureList, mAround[i]) or #mAround > creatureAmount) and os.difftime(os.clock(), timer) > utitoTimer then
            Self.Cast("Exeta res")
            timer = os.clock()
            break
        end
    end
    mod:Delay(2000)
end)