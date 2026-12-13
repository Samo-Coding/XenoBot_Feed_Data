--[[
        Instructions:
                Attacks are prioritized least to greatest.
 --________________________________________________________________________________________________________________________|
                Required parameters:
                        words = spell words or rune id
                        min = minimum monster amount to trigger spell/rune
                        distance = the max range of the attack
                        Targets_1 = Creatures' Targets_1 for shooting Rune_1_ID
                        Targets_2 = Creatures' Targets_2 for shooting Rune_2_ID
 --________________________________________________________________________________________________________________________|
                Optional parameters:
                        max = the max monsters the spell will attack
                        mana = the minimum mana you want to have before casting
                        padding = the extra sqm's to check for players PAST the attack distance (default is 0)
                        needsTarget = the attack needs a target (exori hur, etc)
                        needsDirection = spells most effective when facing target (exori min)
                        multiFloor = check for players above/below (stairhop skulling)
                        ignoreParty = ignore player checks for party members
                        whiteList = table of players to ignore
                        targetList = table of monsters to attack, to attack all do not specify this option
]]
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Ambient            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_Percent  = 10                                                   --~ Minimun amount of mana percentage ratio to cast
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Smart.Rune.Shooter      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Targets_1 = {"Blightwalker", "Betrayed Wraith", "Nightmare", "Lost Soul", "Phantasm"}
Targets_2 = {"Plaguesmith", "Dark Torturer", "Demon Outcast", "Hellhound", "Juggernaut", "Energy Elemental", "Defiler", "Son Of Verminor"} 
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Runes_ID           |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Rune_1_ID = 3158                                                     --~ Icicle Rune
Rune_2_ID = 3155                                                     --~ Sudden Death Rune
Rune_3_ID = 3202                                                     --~ Thunderstorm Rune
--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Control       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~------------: Settings :------------|-~______________________________________________________________|
Hotkey_Controller = 45                                     --~ {Insert_45.Button}   {Registered.Hotkey}
Automated_Casting = false                                  --~ Operated automatically {Performence, Action and Ecxecution}
--__________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Functions |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
----------------------------------------------------------------------------------------------------------------------------|
--________________________________________________________________________________________________________________________|
--________________________________________________________________________________________________________________________|
attack = {}
attack[1] = {words=Rune_3_ID, min=1, distance=9, padding=9, multiFloor=false, ignoreParty=true} --~ [1] Thunderstorm Rune
--________________________________________________________________________________________________________________________|
function getTargetCount(distance, padding, multiFloor, ignoreParty, whiteList, targetList)
        local n = 0
        padding = padding or 0
        whiteList = whiteList or {}
        targetList = targetList or {}
        for i = CREATURES_LOW, CREATURES_HIGH
        do
                local cid = Creature.GetFromIndex(i)
                local checkPad = cid:isPlayer() and padding or 0

                if(cid:isValid() and cid:isVisible() and cid:isAlive() and cid:DistanceFromSelf() <= (distance + checkPad) and not cid:isSelf())
                        and Automated_Casting
                        then
                                if(getSelfPosition().z == cid:Position().z or (multiFloor and cid:isPlayer()))
                                        then
                                                if(cid:isPlayer() and (not cid:isPartyMember() or not ignoreParty) and not table.find(whiteList, cid:Name(), false))
                                                        then
                                                                Module.Start ('Shooter')
                                                                return 0
                                                        elseif(cid:isMonster() and (table.find(targetList, cid:Name(), false) or #targetList<1))
                                                                then
                                                                        n = n + 1
                                                                end
                                                        end
                                                end
                                        end
                                        return n
                                end
--________________________________________________________________________________________________________________________|
function main()
        for i = 1, #attack
        do
                local atk = attack[i]
                local count = getTargetCount(atk.distance, atk.padding, atk.multiFloor, atk.ignoreParty, atk.whiteList, atk.targetList)

                if(count > 0) and Automated_Casting
                        then
                                if(count >= atk.min and count <= ((atk.max == nil) and count or atk.max))
                                        then
                                                if(type(atk.words) == 'number')
                                                        then
                                                               Module.Stop ('Shooter')
                                                               Self.UseItemWithTarget(atk.words)
                                                        elseif (Self.CanCastSpell(atk.words) and (not atk.mana or Self.Mana() >= atk.mana))
                                                                then
                                                                        local target = Creature.GetByID(Self.TargetID())
                                                                end
                                                        end
                                                end
                                        end
                                end
--________________________________________________________________________________________________________________________|
registerEventListener(TIMER_TICK, "main")
--________________________________________________________________________________________________________________________|
---------------------------------------------------------| Smart Shooter [1] |--------------------------------------------|
Module.New ('Shooter', function(Module)
        local c = Creature.GetByID(Self.TargetID())

        if  Automated_Casting
                and Self.TargetID() ~= 0
                and Mana_Percent <= (( Self.Mana() * 100 ) / Self.MaxMana())
                then
                        if table.contains(Targets_1, c:Name())
                                then
                                        Self.UseItemWithTarget(Rune_1_ID)
                                elseif table.contains(Targets_2, c:Name())
                                        then
                                                Self.UseItemWithTarget(Rune_2_ID)
                                        end
                                end
                        end)
---------------------------------------------------------| Hotkeys Register         |---------------------------------------|
if not Hotkeys.Register(Hotkey_Controller)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Controller .. ") is Valid")
end
---------------------------------------------------------| Press Handler            |---------------------------------------|
function pressHandler(key, control, shift)
    if key == Hotkey_Controller
        then

        if Automated_Casting
            then
            print ("OFF ..  'Smart Advanced Mage Shooter'")
            Automated_Casting = false
        else
            print ("ON  ..  'Smart Advanced Mage Shooter'")
            Automated_Casting = true
        end
    end
end
--__________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
--__________________________________________________________________________________________________________________________|
