--[[
Instructions:
____________|

NOTE: Attacks are prioritized least to greatest.

Required parameters:
___________________|
words    = Spell words or rune id
min      = Minimum monster amount to trigger spell/rune
distance = The max range of the attack

Optional parameters:
___________________|
max            = The max monsters the spell will attack
mana           = The minimum mana you want to have before casting
padding        = The extra sqm's to check for players PAST the attack distance (default is 0)
needsTarget    = The attack needs a target (exori hur, etc)
needsDirection = Spells most effective when facing target (exori min)
multiFloor     = Check for players above/below (stairhop skulling)
ignoreParty    = Ignore player checks for party members
whiteList      = Table of players to ignore
targetList     = Table of monsters to attack, to attack all do not specify this option
]]
     
     
attack = {}
attack[1] = {words="exori hur", min=1, max=8, needsTarget=true, distance=4, padding=0, multiFloor=false, ignoreParty=true}
attack[2] = {words="exori ico", min=1, max=8, needsTarget=true, distance=1, padding=0, multiFloor=false, ignoreParty=true}
attack[3] = {words="exori min", min=1, mana=100, needsDirection=true, distance=1, padding=0, multiFloor=true, ignoreParty=true, targetList= {'Crystal Spider','Frost Dragon Hatchling'}}
attack[4] = {words="exori", min=2, mana=100, distance=1, padding=0, multiFloor=true, ignoreParty=true, targetList= {'Crystal Spider','Frost Dragon Hatchling','Frost Dragon','Ice Golem'}}
attack[5] = {words="exori gran", min=3, mana=340, distance=1, padding=0, multiFloor=true, ignoreParty=true, targetList= {'Crystal Spider','Frost Dragon Hatchling','Frost Dragon','Ice Golem'}}
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Functions |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--------------------------------------------------------------------------------------------------------------------------|
function getTargetCount(distance, padding, multiFloor, ignoreParty, whiteList, targetList)
    local n = 0
    padding = padding or 0
    whiteList = whiteList or {}
    targetList = targetList or {}
    for i = CREATURES_LOW, CREATURES_HIGH
    do

        local C_ID = Creature.GetFromIndex(i)
        local CH_Player = C_ID:isPlayer() and padding or 0

        if  C_ID:isValid()
        and C_ID:isVisible()
        and C_ID:isAlive()
        and C_ID:DistanceFromSelf() <= (distance + CH_Player)
        and not C_ID:isSelf()
        then

            if getSelfPosition().z == C_ID:Position().z
            or (multiFloor and C_ID:isPlayer())
            then

                if C_ID:isPlayer()
                and (not C_ID:isPartyMember() or not ignoreParty)
                and not table.find(whiteList, C_ID:Name(), false)
                then
                    return 0

                elseif C_ID:isMonster()
                and (table.find(targetList, C_ID:Name(), false) or #targetList<1)
                then
                    n = n + 1
                end
            end
        end
    end
    return n
end
     
function main()
    for i = 1, #attack
    do
        local atk = attack[i]
        local count = getTargetCount(atk.distance, atk.padding, atk.multiFloor, atk.ignoreParty, atk.whiteList, atk.targetList)

        if count > 0
        then

            if count >= atk.min
            and count <= ((atk.max == nil) and count or atk.max)
            then

                if(type(atk.words) == 'number')
                and (Self.CanCastSpell(atk.words)
                    and (not atk.mana or Self.Mana() >= atk.mana))
                then

                    local target = Creature.GetByID(Self.TargetID())

                    if(atk.needsTarget or atk.needsDirection)
                    then

                        if target:isOnScreen()
                        and target:isVisible()
                        and target:isAlive()
                        then

                            if target:DistanceFromSelf() <= atk.distance
                            then
                                if atk.needsDirection
                                then
                                    local pos, toPos = getSelfPosition(), target:Position()
                                    local dir = pos.x > toPos.x and WEST or pos.x < toPos.x
                                    and EAST or pos.y > toPos.y and NORTH or SOUTH
                                    Self.Turn(dir)
                                    wait(100, 200)
                                else
                                    Self.Say(atk.words)
                                end
                            end
                        end
                    end

                    if not atk.needsTarget
                    then
                        Self.Say(atk.words)
                    end
                    wait(600, 1000)
                end
            end
        end
    end
end


registerEventListener(TIMER_TICK, "main")