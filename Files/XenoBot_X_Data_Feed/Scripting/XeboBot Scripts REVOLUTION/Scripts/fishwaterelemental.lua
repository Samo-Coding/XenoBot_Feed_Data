function table:find(VALUE, ARGUMENT)
	if (ARGUMENT) then
		for TABLE_KEY, TABLE_VALUE in ipairs(self) do
			if (TABLE_VALUE[ARGUMENT] == VALUE) then
				return TABLE_KEY
			end
		end

		return nil
	end

	for TABLE_KEY, TABLE_VALUE in ipairs(self) do
		if (TABLE_VALUE == VALUE) then
			return TABLE_KEY
		end
	end

	return nil
end

function string:explode(DELIMITER)
	local RETURN_VALUE = {}

	self:gsub("[^".. DELIMITER .."*]+", function(STRING) table.insert(RETURN_VALUE, (string.gsub(STRING, "^%s*(.-)%s*$", "%1"))) end)

	return RETURN_VALUE
end

function TimeMilliseconds()
	local TEMP_TIME = tostring(os.clock()):explode(".")

	return (tonumber(TEMP_TIME[1]) or 0) * 1000 + (tonumber(TEMP_TIME[2]) or 0)
end

local CREATURE_CORPSES = {}

while (true) do
	for INDEX = CREATURES_LOW, CREATURES_HIGH do
		local CREATURE = Creature.GetFromIndex(INDEX)
		
		if (CREATURE:isValid() and CREATURE:isOnScreen() and not CREATURE:isAlive() and table.find({"water elemental", "massive water elemental"}, CREATURE:Name():lower()) and not table.find(CREATURE_CORPSES, CREATURE:ID(), "ID")) then
			table.insert(CREATURE_CORPSES, {ID = CREATURE:ID(), NAME = CREATURE:Name(), POSITION = CREATURE:Position(), TIME = TimeMilliseconds()})
		end
	end
	
	if (Self.ItemCount(3483) > 0) then
		local CURRENT_CREATURE_CORPSE = 1
		
		while (#CREATURE_CORPSES >= CURRENT_CREATURE_CORPSE) do
			local SELF_POSITION, CREATURE_CORPSE = Self.Position(), CREATURE_CORPSES[CURRENT_CREATURE_CORPSE]
			
			if (TimeMilliseconds() > CREATURE_CORPSE.TIME + 10000 and 6 >= math.abs(SELF_POSITION.x - CREATURE_CORPSE.POSITION.x) and 4 >= math.abs(SELF_POSITION.y - CREATURE_CORPSE.POSITION.y) and SELF_POSITION.z == CREATURE_CORPSE.POSITION.z) then
				if (Self.UseItemWithGround(3483, CREATURE_CORPSE.POSITION.x, CREATURE_CORPSE.POSITION.y, CREATURE_CORPSE.POSITION.z) == 1) then
					table.remove(CREATURE_CORPSES, CURRENT_CREATURE_CORPSE) wait(400, 600)
				end
			elseif (TimeMilliseconds() > CREATURE_CORPSE.TIME + 310000) then
				table.remove(CREATURE_CORPSES, CURRENT_CREATURE_CORPSE)
			else
				CURRENT_CREATURE_CORPSE = CURRENT_CREATURE_CORPSE + 1
			end
		end
	end
	
	wait(100)
end