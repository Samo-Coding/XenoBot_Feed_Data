 
BattleMessageProxy.OnReceive('Anti Warlock', function(proxy, message)
    if message:find("You lose (.+) hitpoints due to an attack by a warlock.") and Self.TargetID() == 0 then
        Walker.Stop()
        Self.UseItemWithMyPosition(3175)
        Walker.Start()
    end
end)