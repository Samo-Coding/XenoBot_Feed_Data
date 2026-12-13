function ManaPercent()

    return math.ceil(Self.Mana() / Self.MaxMana() * 100)

end



Module.New("Mana Restore", function(Module)
    
    while (ManaPercent() < 90) and (#Self.GetTargets(8) == 0) and (Self.ItemCount(238) > 0) do

		if Walker.IsEnabled() then

			Walker.Stop()

		end

        Self.UseItemWithMe(238)

        wait(500, 1000)

    end

    Walker.Start()

    Module:Delay(500)

end)
