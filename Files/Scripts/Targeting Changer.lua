--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Targeting List      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Target_1 = "Wine Cask"
local Target_2 = "Liqour Spirit"
--________________________________________________________________________________________________________________________|
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|
Module.New ("Wine Cask Targeting",     function(module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i)

        if creature:isValid()
            and creature:ID() ~= Self.ID()
            then
                if creature:isOnScreen()
                    and creature:isVisible()
                    and creature:isAlive()
                    then
                        local name = creature:Name()

                        if creature:DistanceFromSelf() >= 1
                            then
                                if name == Target_1
                                    then
                                        creature:Attack()
                                        Self.Cast ("ExorI Moe Ico", 20)
                                    end
                                end
                            end
                        end
                    end
                end)
--________________________________________________________________________________________________________________________|
Module.New ("Liqour Spirit Targeting", function(module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i)

        if creature:isValid()
            and creature:ID() ~= Self.ID()
            then

                if creature:isOnScreen()
                    and creature:isVisible()
                    and creature:isAlive()
                    then

                        local name = creature:Name()

                        if creature:DistanceFromSelf() >= 1
                            then
                                if name == Target_2
                                    then
                                        Module.Stop ("Wine Cask Targeting")
                                        creature:Attack()
                                        Self.UseItemWithTarget(3155)
                                    end
                                end
                            elseif not creature:isOnScreen()
                                and not creature:isVisible()
                                and not creature:isAlive()
                                then
                                    local name = creature:Name()

                                    if creature:DistanceFromSelf() >= 1
                                        then
                                            Module.Start ("Wine Cask Targeting")
                                        end
                                    end
                                end
                            end
                        end)
--________________________________________________________________________________________________________________________|
