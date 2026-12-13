--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|    Escaping    |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Player_List = {"Hunting Rp"}

-----------------------------------------------| Escaper     |------------------------------------------------------------|
Module.New ("Escaper", function(Module)

local Player = Self.GetSpectators(true)

    for i =1, #Player
    	do
    	if table.contains(Player_List, Player[i]:Name())
    		then
            Targeting.Stop()
            Walker.Start()
            Looter.Stop()
            Self.Cast ("Utani Tempo Hur", 100)

            wait(60000) --~ Wait Time Delay One Minute.
            
            Targeting.Start()
            Looter.Start()
        end
    end
end)

