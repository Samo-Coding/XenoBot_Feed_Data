local trainerIDs = {

    ["distance"] = 16201,

    ["sword"] = 16198,

    ["magic"] = 16202,

    ["axe"] = 16199,

    ["club"] = 16200

}



function logoutTrainer(skill)

    local skill = skill:lower()

    local trainerID = trainerIDs[skill]

    

    if trainerID then

        local pos = Self.Position()

        for dx = -7, 7 do

            for dy = -5, 5 do

                if Map.GetTopUseItem(pos.x+dx, pos.y+dy, pos.z).id == trainerID then

                    Self.UseItemFromGround(pos.x+dx, pos.y+dy, pos.z)

                    wait(5000, 7000)

                    os.exit()

                end

            end

        end

    end



    -- Catches both the situation when the user supplies an invalid skill, and the case when no trainer is visible.

    os.exit()

end