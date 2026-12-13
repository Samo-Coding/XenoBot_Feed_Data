-- Main Config --

selfConfig = { -- {spell, reqmana, mcout, safe, reqtarget}
	    {spell = 'exevo mas san', mana = 160, mcount = 2, safe = false, reqtarget = false}, -- priority 1
	    {spell = 'exori san', mana = 20, mcount = 1, safe = false, reqtarget = true}, -- priority 2
	    {spell = 'exori con', mana = 25, mcount = 1, safe = true, reqtarget = true} -- priority 3
    }

selfSelfDistance = 5 -- distance to reset timer

selfSafeTimer = 6 -- in seconds, time to start use unsafe spells

selfBlockedCreatures = {'Ghost', 'Phantasm', 'Ghoul'} -- function dont count this monsters.

selfAttackAllies = true -- guildmembers, partymembers, and selfFriends.

selfFriends = {'Mihelox', 'Befefe'} -- function will ignore friends and count timer.

selfShowTimer = true -- show selftimer at hud

selfCastDelay = 1 -- default 1 - 1 second.

-- Function Class --
selfAoeMask = {{1, 0}, {2, 0}, {3, 0}, {-1, 0}, {-2, 0}, {-3, 0}, {0, 1}, {0, 2}, {0, 3}, {0, -1}, {0, -2}, {0, -3}, {1, -1}, {1, -2}, {1, -3}, {2, -1}, {2, -2}, {3, -1}, {1, 1}, {1, 2}, {1, 3}, {2, 1}, {2, 2}, {3, 1}, {-1, 1}, {-1, 2}, {-1, 3}, {-2, 1}, {-2, 1}, {-3, 1}, {-1, -1}, {-1, -2}, {-1, -3}, {-2, -1}, {-2, -2}, {-3, -1}} 
selfTimer = 0
selfTimeLimit = 1
selfUpdateTime = os.clock()
selfCastTime = os.clock()
selfSayTime = os.clock()
selfPosition = {}
table.insert(selfPosition, {Self.Position().x, Self.Position().y, Self.Position().z})
selfCheckTime = os.clock()

if selfShowTimer then
    TextTimerHUD = HUD.CreateTextDisplay(283, 15, "SafeTimer: ", 255, 255, 255)
    TimerHUD = HUD.CreateTextDisplay(375, 15, selfTimer.."", 0, 255, 0)
end

print('Safe Shooter by Mihelox v2 [RP]')

function selfMonstersAround()
	count = 0
	selfPos = Self.Position()
	for _, c in Creature.iMonsters(7) do
		for _, x in ipairs(selfAoeMask) do
			if c:Position().x == selfPos.x+x[1] and c:Position().y == selfPos.y+x[2] then
		        if not table.find(selfBlockedCreatures, c:Name()) then
			        count = count + 1
			    end
			end
		end
	end
	return count
end

function selfPlayersAround(dist)
	count = 0
	for _, c in Creature.iPlayers(dist) do
		if selfAttackAllies then
			if not table.find(selfFriends, c:Name()) and not c:isGuildmate() and not c:isWarAlly() and not c:isPartyMember() then
			    count = count + 1
			end
		else
			count = count + 1
		end
	end
	return count
end

function Timer()
	if selfPlayersAround(selfSelfDistance) == 0 then
		if os.clock()-selfUpdateTime > selfTimeLimit then
			selfTimer = selfTimer + 1
		    selfUpdateTime = os.clock()
		end
	else
		selfTimer = 0
		selfUpdateTime = os.clock()
	end
	TimerHUD:SetText(selfTimer .."")
end

function selfIsMoving()
	self = Self.Position()
	for _, v in ipairs(selfPosition) do
	    if v[1] ~= self.x or v[2] ~= self.y or v[3] ~= self.z then
	        if os.clock()-selfCheckTime >= .01 then
	    	    for i = 1, #selfPosition do
		            table.remove(selfPosition, i)
		        end
			    table.insert(selfPosition, {Self.Position().x, Self.Position().y, Self.Position().z})
			    selfCheckTime = os.clock()
			    return true
			end
		end
	end
	wait(50, 100)
	return false	
end

function Shooter()
	Timer()
	selfMana = Self.Mana()
	for _, x in ipairs(selfConfig) do
		if selfMonstersAround() >= x.mcount and selfMana >= x.mana then
			if not x.safe then
			    if selfTimer >= selfSafeTimer and Self.CanCastSpell(x.spell) and not selfIsMoving() then
			    	if x.reqtarget then
			    		if Self.TargetID() > 0 then
				            if os.clock()-selfCastTime >= selfCastDelay then
					            Self.Say(x.spell)
					            selfCastTime = os.clock()
					        end
					    end
					else
						if os.clock()-selfCastTime >= selfCastDelay then
							Self.Say(x.spell)
							selfCastTime = os.clock()
						end
					end
				end
			else
				if Self.CanCastSpell(x.spell) and x.safe then
				    if x.reqtarget then
				        if Self.TargetID() > 0 then 
					        if os.clock()-selfCastTime >= selfCastDelay then
						        Self.Say(x.spell)
						        selfCastTime = os.clock()
						    end
						end
					else
						if os.clock()-selfCastTime >= selfCastDelay then
							Self.Say(x.spell)
							selfCastTime = os.clock()
						end
					end
				end
			end
		end
	end
end

-- Run Class --

Module.New('Shooter', function()
	Shooter()