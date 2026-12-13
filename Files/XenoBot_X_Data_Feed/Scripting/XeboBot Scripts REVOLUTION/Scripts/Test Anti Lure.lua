local config = {
        delay = 500, -- delay time in between checks [default = 500ms]
        attacks = {
                ['Exevo Mas San'] = {
				min = 3, -- minimum targets in to use this spell
				spellRadius = 2, -- range to count targets to attack
                    checkRadius = 1, -- safe range to check for players (should always be larger or at least equal to spellRadius)
                    countPlayers = false, -- include players in the target count (incase you are intending on attacking players)
                    attackMode = 'none' -- none, enemies, strangers, friends, everyone
                },
        }
}
local config = {
		delay = 500, -- delay time in between checks [default = 500ms]
		runaway = {min = 3} -- minimum targets to run from
}

function getTargetCount(pos)
	local n = 0
		for i = CREATURES_LOW, CREATURES_HIGH do
            local creature = Creature.GetFromIndex(i)
            if(creature:isValid() and creature:ID() ~= Self.ID())then
                if(creature:isOnScreen() and creature:isVisible() and creature:isAlive())then
                    local name = creature:Name()
                    if(getDistanceBetween(creature:Position(), pos) <= chkRadius)then
                        if(atkMode == 'none' and (creature:isPlayer()))then
                            return false
                        elseif(atkMode == 'enemies' and (creature:isFriendly() or creature:isInnocent()))then
                            return false
                        elseif(atkMode == 'strangers' and creature:isFriendly())then
                            return false
                        elseif(atkMode == 'friends' and creature:isInnocent())then
                            return false
                            end
                        if(getDistanceBetween(creature:Position(), pos) <= atkRadius)then
							if(not creature:isPlayer() or incPlayers)then
								n = n + 1
							end
						end
					end
				end
			end
		end
	return n
end

function getTargetCount(pos, atkRadius, chkRadius, incPlayers, atkMode)
	local n = 0
		for i = CREATURES_LOW, CREATURES_HIGH do
            local creature = Creature.GetFromIndex(i)
            if(creature:isValid() and creature:ID() ~= Self.ID())then
                if(creature:isOnScreen() and creature:isVisible() and creature:isAlive())then
                    local name = creature:Name()
                    if(getDistanceBetween(creature:Position(), pos) <= chkRadius)then
                        if(atkMode == 'none' and (creature:isPlayer()))then
                            return false
                        elseif(atkMode == 'enemies' and (creature:isFriendly() or creature:isInnocent()))then
                            return false
                        elseif(atkMode == 'strangers' and creature:isFriendly())then
                            return false
                        elseif(atkMode == 'friends' and creature:isInnocent())then
                            return false
                            end
                        if(getDistanceBetween(creature:Position(), pos) <= atkRadius)then
							if(not creature:isPlayer() or incPlayers)then
								n = n + 1
							end
						end
					end
				end
			end
		end
	return n
end
     
function think()
    for spell, dat in pairs(config.attacks)do
		local amnt = getTargetCount(Self.Position(), dat.spellRadius, dat.checkRadius, dat.countPlayers, dat.attackMode)
		if(amnt)then
		local _max = (dat.max==nil) and amnt or dat.max
			if(amnt >= dat.min) and (amnt <= _max)then
				if(type(spell) == 'number')then
					Self.UseItemWithMe(spell)
					wait(900, 1200)
				elseif(Self.CanCastSpell(spell))then
					if(dat.needTarget)then
					local target = Creature.GetByID(Self.TargetID())
                        if(target:isOnScreen() and target:isVisible() and target:isAlive())then
                            if(target:DistanceFromSelf() <= dat.spellRadius)then
                                Self.Say(spell)
                                wait(600, 1000)
                            end
						end
					end
					Self.Say(spell)
					wait(600, 1000)
				end
			end
		end
    end
end


while (true) do
    think()
    wait(config.delay)
	wait(500)
end