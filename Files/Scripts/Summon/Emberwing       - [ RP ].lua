-------------------------------------------------------------~ Emberwing  ~------------------------------------------------------------

Module.New ('Emberwing', function(module)
    if not Self.isInPz()
        and Self.Mana() >= 2000
        and Self.CanCastSpell ("Utevo Gran Res Sac")
        then
        Self.Cast ("Utevo Gran Res Sac")
    end
    module:Delay (10000)
end)
