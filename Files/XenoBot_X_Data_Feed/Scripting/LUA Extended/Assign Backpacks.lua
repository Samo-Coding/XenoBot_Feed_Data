local function assignBackpacks()
            -- Setup containers (start at index 2 since Main = 0, Loot = 1)
            local index = 2
            local list = {}

            list[#list+1] = '#1  -  Main backpack'
            list[#list+1] = '#2  -  Loot backpack'

            local containerStatuses = {
                {'Gold', needGoldContainer},
                {'Potions', needPotionContainer},
                {'Runes', needRuneContainer},
                {'Ammo', needAmmoContainer},
                {'Supplies', needSuppliesContainer}
            }

            for i = 1, #containerStatuses do
                local status = containerStatuses[i]
                if status and status[2] then
                    _backpacks[status[1]] = index
                    list[#list+1] = ('#%d  -  %s backpack'):format(index+1, status[1])
                    index = index + 1
                else
                    _backpacks[status[1]] = 0
                end
            end

            info('Your backpack setup:\n' .. formatList(list, '\n', '    '));
            log('Organizing your backpacks, please wait...')
            organizeMainBackpack()
        end