--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Index              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Cast_Healing  = true                                                 --~ Auto Casting Healing Spell.
Mana_Potion   = true                                                 --~ Auto Healing Mana Potion.
Health_Potion = true                                                 --~ Auto Healing Health Potion.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Cast Healing Spell       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Healing_Spell_1 = "Exura Ico"                                        --~ Name of Spell_1 (Lower).
Healing_Spell_2 = "Exura Gran Ico"                                   --~ Name of Spell_2 (Higher).
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Healing_Percentage_1 = 80                                            --~ Health Percentage to Cast (Healing_Spell_1).
Healing_Percentage_2 = 35                                            --~ Health Percentage to Cast (Healing_Spell_1).
-- - - - - - - - - -- ~--------------------: Preset.(1) :------------|-~__________________________________________________|
Mana_Required_1 = 40                                                 --~ Mana (Healing_Spell_1) Needed to Cast Spell.
Mana_Required_2 = 200                                                --~ Mana (Healing_Spell_2) Needed to Cast Spell.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Health Potion         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Health_ID = 7643                                                     --~ Health Potion ID , (Ultimate Health Potion).
Health_Percentage = 50                                               --~ Health Percentage to Start Heal.
HP_Safe_Percentage = 90                                              --~ Health Percentage to Start (Mana Potion) Module.

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Mana Potion          |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Mana_ID = 237                                                        --~ Mana Potion ID, (Strong Mana Potion).
Mana_Percentage = 20                                                 --~ Mana Percentage to Heal.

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
-----------------------------------------------------| Health Potion        |---------------------------------------------|
Module.New("Health Potion", function(Module)
	if Health_Potion == true
		and Self.HealthPercent() <= Health_Percentage
		and Self.ItemCount(Health_ID) >= 1
		then
		Module.Stop ("Mana Potion")
		Self.UseItemWithMe(Health_ID)
	end

	if Self.HealthPercent() >= HP_Safe_Percentage
		then
		Module.Start ("Mana Potion")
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


--[[
______________________________________________________________|
Modification Date :
__________________|

XenoBot DataBase Scripting..

Editied on:
-----------
Sunday, April 4, 2021 6:30 PM

Version_Code: 10.5 Parallel_ADVANCED Modulation.


______________________________________________________________|
Personal Contacts :
__________________|

Facebook : /Hassan.El3tar
Twitter  : /HassanEl3tar
Instagram: /Hassan.El3tar
Google+  : +HassanEl3tar
Linkedin : /in/HassanEl3tar

WhatsApp : +2001092072254

Yahoo    : Hassan.El3tar@yahoo.com
Gmail    : Hassan.Al3tar@Gmail.com
OutLook  : Hassan.El3tar@OutLook.com


__________________________________________________________________________________________________________________________|
Created.By :  Samoxx
_____________________:\>

© 2016-2018 Hassan El3tar (Samoxx), ALL RIGHTS RESERVED,
            FOR PERSONAL USE ONLY, NO OTHER PERMISSIONS GRANTED.

--]]
