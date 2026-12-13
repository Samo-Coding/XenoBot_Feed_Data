function getTargetCount(targetList)
	local n = 0
	targetList = targetList or {"Ghastly Dragon", "Draken Spellweaver"}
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
			if (Self.Position().z == 15) then
				Targeting.Stop()
				Self.StopAttack()
				Looter.Stop()
				gotoLabel("leave")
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