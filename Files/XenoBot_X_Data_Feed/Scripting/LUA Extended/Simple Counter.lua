local Ring_Ring_ID = 3051 -- id ring

local Monster_List = {"Crypt Shambler", "Mummy", "Ghost"}

local Monster_Count = 3 -- How many monsters until you equip the special ring?

local Monster_Range = 2 -- Range of the monsters until you equip the special ring?



Module.New("RingEquip", function(module)

    local mob = Self.GetTargets(Monster_Range)

    local mobCount = 0

    for i = 1, #mob do

        if table.contains(Monster_List, mob[i]:Name()) then

            mobCount = mobCount + 1

        end

    end

    if mobCount >= Monster_Count
    

