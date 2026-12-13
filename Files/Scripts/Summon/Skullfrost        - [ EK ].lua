-------------------------------------------------------------~ Skullfrost  ~------------------------------------------------------------

Module.New ('Skullfrost', function(module)
    if not Self.isInPz()
        and Self.Mana() >= 1000
        and Self.CanCastSpell ("Utevo Gran Res Eq")
        then
        Self.Cast ("Utevo Gran Res Eq")
    end
    module:Delay (10000)
end)
