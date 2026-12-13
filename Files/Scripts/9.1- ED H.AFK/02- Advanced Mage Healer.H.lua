--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Cast Healing Spell       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Healing_Spell = "Exura Vita"                                         --~ Name of Healing_Spell to Cast.
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Healing_Percentage = 95                                              --~ Health Percentage to Cast (Healing_Spell).
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Mana_Required = 160                                                  --~ Mana (Healing_Spell) Needed to Cast Spell.
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Mana Potion          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_ID = 23373                                                      --~ Mana Potion ID, (Ultimate Mana Potion).
Mana_Percentage = 40                                                 --~ Mana Percentage to Heal.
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
-----------------------------------------------------| Cast Healing         |---------------------------------------------|
Module.New("Cast Healing", function(Module)
	if     Self.HealthPercent() <= Healing_Percentage
		and Self.Mana() >= Mana_Required
		then
		Self.Cast(Healing_Spell, Mana_Required)
	end
end)
-----------------------------------------------------| Mana Potion          |---------------------------------------------|
Module.New("Mana Potion", function(Module)
	if     Self.ManaPercent() <= Mana_Percentage
		and Self.ItemCount(Mana_ID) >= 1
		then
		Self.UseItemWithMe(Mana_ID)
	end
end)
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 280, "ON: Advanced Mage Healer.H", 255,255,255)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Advanced Mage Healer.H")
end)
