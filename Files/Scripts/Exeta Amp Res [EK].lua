--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Monster's Name        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Target_1 = "Cobra Scout"                                       --~ Target_1 to cast ("Exeta Amp Res")
local Target_2 = "Lost Husher"                                       --~ Target_2 to cast ("Exeta Amp Res")
-----------------------------------------------------| Exeta Amp Res        |---------------------------------------------|
Module.New ("Exeta Amp Res", function(module)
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

                        if creature:DistanceFromSelf() > 1
                            then
                                if name == Target_1
                                    or name == Target_2
                                    then
                                        Self.Cast ("Exeta Amp Res", 80)
                                    end
                                end
                            end
                        end
                    end
                end)