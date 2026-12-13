function getTargetCount(targetList)
    local n = 0
    targetList = targetList or {"Demon"}
    for i = CREATURES_LOW, CREATURES_HIGH do
        local cid = Creature.GetFromIndex(i)
            if(cid:isValid() and cid:isVisible() and cid:isAlive() and cid:DistanceFromSelf() and not cid:isSelf())then
				if(cid:isMonster() and (table.find(targetList, cid:Name(), true) or #targetList<1))then
					n = n + 1
                else
					return 0
                end
            end
    end
        return n
end

function think()
	local amnt = getTargetCount(targetList)
		if amnt >= 3 then
			if(Self.Position().y < 31517 and Self.Position().z == 7) then
				Self.Cast("Exur")
				loadSettings("[RP] Goroma Demons North", "Walker")
				loadSettings("[RP] Goroma Demons North", "Targeting")
				Targeting.Stop()
				Looter.Stop()
				Walker.Start()
				wait(2000,3000)
			elseif(Self.Position().y > 31517 and Self.Position().z == 7) then
				Self.Cast("Exur")
				loadSettings("[RP] Goroma Demons South", "Walker")
				loadSettings("[RP] Goroma Demons South", "Targeting")
				Targeting.Stop()
				Looter.Stop()
				Walker.Start()
				wait(2000,3000)
			end
		else
			wait(500)
		end
end

while (true) do 
    think()
	wait(500,1000)
end