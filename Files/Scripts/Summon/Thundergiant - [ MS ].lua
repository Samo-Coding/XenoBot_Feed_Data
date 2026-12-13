-------------------------------------------------------------~ Thundergiant  ~------------------------------------------------------------

Module.New ('Thundergiant', function(module)
    if not Self.isInPz()
        and Self.Mana() >= 3000
        and Self.CanCastSpell ("Utevo Gran Res Ven")
        then
        Self.Cast ("Utevo Gran Res Ven")
    end
    module:Delay (10000)
end)
