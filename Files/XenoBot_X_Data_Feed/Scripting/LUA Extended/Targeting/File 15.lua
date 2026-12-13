local MonsterList = {"CREATURE NAME", "CREATURE NAME 2", "CREATURE NAME 3"} -- Name of creatures to be checked.
local MonsterCount = 2 -- Amount of monster to load special areas.
local MonsterRange = 2 -- SQM distance to load special areas.
 
Module.New("SpecialAreasLoader", function(module)
    local mob = Self.GetTargets(MonsterRange)
    local mobCount = 0
    for i = 1, #mob do
        if table.contains(MonsterList, mob[i]:Name()) then
            mobCount = mobCount + 1
        end
    end
    if (mobCount >= MonsterCount) then
        loadSettings("XB FILE NAME", "Special Areas")	
            elseif (mobCount < MonsterCount)  then
            loadSettings("XB FILE NAME 2", "Special Areas")
        end
    module:Delay(1000, 1100)
end)