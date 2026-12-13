--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Targeting & Luring       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Monster_Range = 9                                                    --~ Range of Targetable Monsters which are in Screen
Monster_List = {"Rotworm"}                        --~  
-- - - - - - - - - -- ~------------------: Targeting :---------------|-~__________________________________________________|
Start_Targeting_Count = 3                                            --~ Amount of Monsters to Start Targeting
Stop_Targeting_Count  = 1                                            --~ Amount of Monsters to Stop Targeting
-----------------------------------------------| Special Luring      |----------------------------------------------------|
Module.New ('Special Luring', function(Module)
    for name, creature in Creature.iMonsters()
    do
        if table.contains(Monster_List, name)
        then
            if (#Self.GetTargets(Monster_Range) >= Start_Targeting_Count)
                then
                    Targeting.Start()
                end
            end
        end

        if (#Self.GetTargets(Monster_Range) < Stop_Targeting_Count)
            then
                Targeting.Stop()
            end
        end)