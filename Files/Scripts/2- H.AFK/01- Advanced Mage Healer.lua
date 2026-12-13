--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Index              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Cast_Healing  = true                                                 --~ Auto Casting Healing Spell.
Mana_Potion   = true                                                 --~ Auto Healing Mana Potion.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Cast Healing Spell       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Healing_Spell_1 = "Exura Gran"                                       --~ Name of Spell_1 (Lower).
Healing_Spell_2 = "Exura Vita"                                       --~ Name of Spell_2 (Higher).
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Healing_Percentage_1 = 95                                            --~ Health Percentage to Cast (Healing_Spell_1).
Healing_Percentage_2 = 70                                            --~ Health Percentage to Cast (Healing_Spell_1).
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Mana_Required_1 = 70                                                 --~ Mana (Healing_Spell_1) Needed to Cast Spell.
Mana_Required_2 = 160                                                --~ Mana (Healing_Spell_2) Needed to Cast Spell.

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


-----------------------------------------------------| Cast Healing_1       |---------------------------------------------|
Module.New("Cast Healing_1", function(Module)
	if Cast_Healing == true
		and Self.HealthPercent() <= Healing_Percentage_1
		and Self.Mana() >= Mana_Required_1
		then
		Self.Say(Healing_Spell_1)
	end
end)
-----------------------------------------------------| Cast Healing_2       |---------------------------------------------|
Module.New("Cast Healing_2", function(Module)
	if Cast_Healing == true
		and Self.HealthPercent() <= Healing_Percentage_2
		and Self.Mana() >= Mana_Required_2
		then
		Self.Say(Healing_Spell_2)
	end
end)
-----------------------------------------------------| Mana Potion          |---------------------------------------------|
Module.New("Mana Potion", function(Module)
	if Mana_Potion == true
		and Self.ManaPercent() <= Mana_Percentage
		and Self.ItemCount(Mana_ID) >= 1
		then
		Self.UseItemWithMe(Mana_ID)
	end
end)
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 280, "ON: Advanced Mage Healer", 0,255,0)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Advanced Mage Healer")
end)
