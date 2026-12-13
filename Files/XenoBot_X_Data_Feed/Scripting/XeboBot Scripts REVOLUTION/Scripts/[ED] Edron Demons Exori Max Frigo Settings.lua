function Creature.GetAttacked()
	if (ATTACKED_ID ~= Self.TargetID()) then
		ATTACKED_ID, ATTACKED = Self.TargetID(), Creature.GetByID(Self.TargetID())
	end
	
	return ATTACKED
end

while (true) do
    local CURRENT_ATTACKED = Creature.GetAttacked()
    if (CURRENT_ATTACKED:isValid() and CURRENT_ATTACKED:isOnScreen() and CURRENT_ATTACKED:isVisible() and CURRENT_ATTACKED:isAlive() and CURRENT_ATTACKED:DistanceFromSelf() <= 3) then
        if (Self.CanCastSpell("exori gran frigo") and CURRENT_ATTACKED:HealthPercent() > 10) then
            Self.Say("exori gran frigo")
        end
		if (Self.CanCastSpell("exori max frigo") and CURRENT_ATTACKED:HealthPercent() < 10) then
            Self.Say("exori max frigo")
        end
    end 
    wait(100, 200)
end
