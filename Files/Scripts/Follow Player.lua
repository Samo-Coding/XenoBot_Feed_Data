--You can use this if you want hunt with yourself by mc--

FollowPlayer = "Akira Queen"
SafeDistance = 0
--[[ DO NOT EDIT ANYTHING BELOW THIS LINE ]]--
Target = Creature(FollowPlayer)
function FollowCreature(target)
    if not target:isSelf() then
        if (target:isPlayer() and
            target:isOnScreen(false) and
            target:isVisible() and
            target:isAlive() and
            not target:isSummon()) then
            local position = target:Position()
            if target:DistanceFromSelf() > SafeDistance then
                for posx = position.x - SafeDistance, position.x + SafeDistance do
                    for posy = position.y - SafeDistance, position.y + SafeDistance do
                        if getDistanceBetween({x = posx, y = posy}, {x = position.x, y = position.y}) == SafeDistance then
                            if Map.IsTileWalkable(posx, posy, position.z) then
                                Self.UseItemFromGround(posx, posy, position.z)
                            end
                        end
                    end
                end
            end
        end
    end
end

Module('Auto Follow', function(mod)
    if Target then
        FollowCreature(Target)
    end
    mod:Delay(200)
end)