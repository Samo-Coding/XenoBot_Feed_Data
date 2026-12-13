
local WATER_FISH = {4597, 4598, 4599, 4600, 4601, 4602}

local maxmonsters = 6

local monsters = 

{

    ["rat"] = true,

    ["orshaball"] = false,

    ["omrafir"] = false,

}

 

local function countMonsters()

    local count = 0

    for n, c in Creature.iMonsters() do

        if monsters[n:lower()] then

            count = count + 1

        end

    end

    return count

end 



Module("Exit", function(Exit)

    if (countMonsters() > maxmonsters) then

    	wait(20, 50)

    	os.exit()

    end

    Exit:Delay(500)

end)