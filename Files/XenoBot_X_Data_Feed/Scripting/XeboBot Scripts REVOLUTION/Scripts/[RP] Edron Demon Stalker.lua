 
BattleMessageProxy.OnReceive('Anti Stalker', function(proxy, message)
    if message:find("You lose (.+) hitpoints due to an attack by a stalker.") and Self.TargetID() == 0 then
        Walker.Stop()
        Self.Cast("exevo mas san")
        Walker.Start()
    end
end)