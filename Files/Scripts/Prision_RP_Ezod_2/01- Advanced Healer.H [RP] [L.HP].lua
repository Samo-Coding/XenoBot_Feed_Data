--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Index              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Cast Healing Spell       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Healing_Spell = "Exura Gran San"                                     --~ Name of Spell (Higher).
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Healing_Percentage = 90                                              --~ Health Percentage to Cast (Healing_Spell).
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Mana_Required = 210                                                  --~ Mana (Healing_Spell) Needed to Cast Spell.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Health Potion         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Health_ID = 23374                                                    --~ Health Potion ID , (Ultimate Spirit Potion).
Health_Percentage = 80                                               --~ Health Percentage to Start Heal.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Mana Potion          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_ID = 23374                                                      --~ Mana Potion ID, (Ultimate Spirit Potion).
Mana_Percentage = 50                                                 --~ Mana Percentage to Heal.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
 Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end
Self.HealthPercent = function ()
    return math.abs(Self.Health() / (Self.MaxHealth() * 0.01))
end
--________________________________________________________________________________________________________________________|
--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| Cast Healing_2       |---------------------------------------------|
Module.New("Cast Healing", function(Module)
    if Self.HealthPercent() <= Healing_Percentage
        and Self.Mana() >= Mana_Required
        then
            Self.Say(Healing_Spell)
        end
    end)
-----------------------------------------------------| Health Potion        |---------------------------------------------|
Module.New("Health Potion", function(Module)
    if Self.HealthPercent() <= Health_Percentage
        and Self.ItemCount(Health_ID) >= 1
        then
            Self.UseItemWithMe(Health_ID)
        end
    end)
-----------------------------------------------------| Mana Potion          |---------------------------------------------|
Module.New("Mana Potion", function(Module)
    if Self.ManaPercent() <= Mana_Percentage
        and Self.ItemCount(Mana_ID) >= 1
        then
            Self.UseItemWithMe(Mana_ID)
        end
    end)
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 280, "ON: Advanced Healer.H [RP] [L.HP]", 255,255,255)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Advanced Healer.H [RP] [L.HP]")
end)
