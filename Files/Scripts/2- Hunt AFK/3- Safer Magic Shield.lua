--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature   = Creature.GetByID(Self.ID())                       --~ Fixed Local Input, Not to Edit or Change
local HP_Percent = (Self.Health() / Self.MaxHealth()) * 100          --~ Fixed Local Input, Not to Edit or Change
--________________________________________________________________________________________________________________________|
-- - - - - - - - - -- ~--------------------: Special.Shield :--------|-~__________________________________________________|
Magic_Shield  = true                                                  --~ Equip Energy Ring if HP% <= {HP_Magic_Shield}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
HP_Magic_Shield = 65                                                 --~ HP% Percent to Equip Energy Ring
HP_Exana_Shield = 95                                                 --~ HP% Percent to Unequip Energy Ring
-----------------------------------------------| Magic Shield |-----------------------------------------------------------|
Module.New ('Magic Shield', function(Module)
    if Magic_Shield
        and Creature:HealthPercent() <= HP_Magic_Shield
        and Self.CanCastSpell ("Utamo Vita")
        and not Self.isManaShielded()
        then
        Self.Cast ("Utamo Vita", 50)

    elseif Magic_Shield
        and Creature:HealthPercent() >= HP_Exana_Shield
        and Self.CanCastSpell ("Exana Vita")
        and Self.isManaShielded()
        and Self.isInFight()
        and not Self.isInPz()
        then
        Self.Cast ("Exana Vita", 50)
    end
    end)
