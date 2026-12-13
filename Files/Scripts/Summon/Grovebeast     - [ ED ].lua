-------------------------------------------------------------~ Grovebeast  ~------------------------------------------------------------

Module.New ('Grovebeast', function(module)
    if not Self.isInPz()
        and Self.Mana() >= 3000
        and Self.CanCastSpell ("Utevo Gran Res Dru")
        then
        Self.Cast ("Utevo Gran Res Dru")
    end
    module:Delay (10000)
end)
