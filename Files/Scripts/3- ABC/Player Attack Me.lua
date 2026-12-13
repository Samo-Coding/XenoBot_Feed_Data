BattleMessageProxy.OnReceive('Leave_If_Player_Atta ck', function(proxy, message)
    damage, creature = string.match(message, 'You lose (%d+) %a+ due to an attack by (.+).')

    if Creature.New(creature):isPlayer()
        then
            print("You are under attacking")
        end
    end)