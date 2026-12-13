function getTargetCount(targetList)
	local n = 0
	targetList = targetList or {"Demon", "Dragon Lord"}
	for i = CREATURES_LOW, CREATURES_HIGH do
		local cid = Creature.GetFromIndex(i)
		if(cid:isValid() and cid:ID() ~= Self.ID())then
			if(cid:isOnScreen() and cid:isVisible() and cid:isAlive() and not cid:isPlayer())then
				if(table.find(targetList, cid:Name(), false) or (#targetList<1))then
					n = n + 1
				end
			end
		end
	end
	return n
end

function think()
	local count = getTargetCount(targetList)
	if(count)then
		if (count >= 3) then
			if(Self.Position().y < 32599 and Self.Position().z == 14) then
				Targeting.Stop()
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("LeaveNorth")
			elseif(Self.Position().y > 32599 and Self.Position().z == 14) then
				Targeting.Stop()
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("LeaveSouth")
			end
		else
			wait(500)
		end
	end
end

while (true) do
	think()
	wait(5000,10000)
end