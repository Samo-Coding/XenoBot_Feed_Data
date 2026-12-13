--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|      Targeting List      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Target_1 = "Wine Cask"                                   --~ Target_1 to attack (High)
local Target_2 = "Liqour Spirit"                               --~ Target_2 to attack (Very High)
local Target_3 = "Ravennous Hunger"                            --~ Target_3 to attack (Super High)
--________________________________________________________________________________________________________________________|
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|
Module.New ("Wine Cask Targeting",        function(module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i)

        if creature:isOnScreen()
            and creature:ID() ~= Self.ID()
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
            end)
--________________________________________________________________________________________________________________________|
Module.New ("Liqour Spirit Targeting",    function(module)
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
                                        Targeting.Stop()
                                        creature:Attack()
                                        Self.UseItemWithTarget(3155)
                                        Module.Stop ("Wine Cask Targeting")
                                    else
                                        Targeting.Start()
                                    end
                                end

                        if not creature:isOnScreen()
                            and not creature:isVisible()
                            and not creature:isAlive()
                            then
                                Targeting.Start()
                                local name = creature:Name()
                                Module.Start ("Wine Cask Targeting")
                            end
                        end
                    end
                end
            end)
--________________________________________________________________________________________________________________________|
Module.New ("Ravennous Hunger Targeting", function(module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i)

        if creature:isOnScreen()
            and creature:ID() ~= Self.ID()
            then
                local name = creature:Name()

                if creature:DistanceFromSelf() >= 1
                    then
                        if name == Target_3
                            then
                                creature:Attack()
                                Module.Stop ("Wine Cask Targeting")
                                Module.Stop ("Liqour Spirit Targeting")
                            end
                        end
                    end
                end
            end)
--________________________________________________________________________________________________________________________|
Module.New ("Module's Execution",         function(module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i)

        if creature:isValid()
            and creature:ID() ~= Self.ID()
            then

                if not creature:isOnScreen()
                    then

                        local name = creature:Name()

                        if name == Target_3
                            then

                                if not creature:isOnScreen()
                                    and not creature:isVisible()
                                    and not creature:isAlive()
                                    then

                                    local name = creature:Name()
                                    Module.Start ("Liqour Spirit Targeting")
                                end
                            end
                        end
                    end
                end
            end)
--________________________________________________________________________________________________________________________|
