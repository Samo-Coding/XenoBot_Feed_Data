--[[
                Instructions:
                                Attacks are prioritzed top to bottom.
                                
                                Required parameters:
                                                words = spell words
                                                
                                Optional parameters:
                                                useUtito = uses utito tempo before casting spell
                                                
]]

--[[
                Future updates:
                        Add direction for exori min.
]]

local PvPSafe = true
local Attacks = {}
local Time = 0 --Don't change.

Attacks[1] = { words = 'exori', count = 3, range = 1, padding = 2 }
Attacks[2] = { words = 'exori gran', count = 4, range = 1, padding = 2 }
Attacks[3] = { words = 'exori min', count = 5, range = 1, padding = 2 }


Module.New('Spell Caster', function(module)
        for _, data in ipairs(Attacks) do
                local count = 0
                if (data.creatures) then
                        local mobs = Self.GetTargets(data.range)
                        for i = 1, #mobs do
                                if (table.find(data.creatures, mobs[i]:Name(), false)) then
                                        count = count + 1
                                end
                        end
                else
                        count = #Self.GetTargets(data.range)
                end
                if (count >= data.count and Self.CanCastSpell(data.words)) then
                        if (not PvPSafe) or (PvPSafe and Self.isAreaPvPSafe(data.padding, true)) then
                                if (data.useUtito) and (Self.CanCastSpell('utito tempo')) and (os.difftime(os.clock(), Time) > 10) then
                                        Time = os.clock()
                                        Self.Say('utito tempo')
                                        module:Delay(300, 500)
                                end 
                                Self.Say(data.words)
                        end
                end
        end
end)

-- Add direction (exori min)
-- Add ability to use rune IDs instead of words