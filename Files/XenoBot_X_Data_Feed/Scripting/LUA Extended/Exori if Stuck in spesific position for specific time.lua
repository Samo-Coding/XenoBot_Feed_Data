while (true) do

local posx = Self.Position().x
local posy = Self.Position().y
local posz = Self.Position().z
local counter = 0

    for _, c in Creature.iMonsters() do
        if c:isAlive() and c:isOnScreen() then
            while (posx == Self.Position().x and posy == Self.Position().y and posz == Self.Position().z) do
            counter = counter + 1
                if counter > 30 then
                    if Self.isAreaPvPSafe(7, false) == true then
                        Self.Say("exori")
                        break
                    end
                break
                end
                wait(1000)
            end
        end
    end
end