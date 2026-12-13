 
 function getTargetCount(targetList)
	local n = 0
	targetList = targetList or {"Warlock"}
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
		if (count == 0) then
			BattleMessageProxy.OnReceive('Anti Warlock', function(proxy, message)
			if message:find("You lose (.+) hitpoints due to an attack by a warlock.") and Self.TargetID() == 0 then
				Walker.Stop()
				Self.UseItemWithMyPosition(3175)
				Walker.Start()
			end
			end)
		else
			wait(500)
		end
	end
end

while (true) do
	think()
	wait(500,1000)
end