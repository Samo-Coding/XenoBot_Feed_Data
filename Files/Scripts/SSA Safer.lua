--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Self.HealthPercent = function()
return math.abs(Self.Health()/(Self.MaxHealth()*0.01)) end           --~ Fixed Local Input, Not to Edit or Change
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Amulets & Necklaces      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Normal_A_ID = 27565                                                  --~ Foxtail Amulet
-- - - - - - - - - -- ~--------------------: Stone.Skin.Amulet :-----|-~__________________________________________________|
Auto_SSA = true                                                      --~ Equip SSA if HP% <= {Equiper_SSA_HP}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
Equiper_SSA_HP  = 60                                                 --~ HP% Percent to Equip {SSA} {Stone Skin Amulet}
Dequiper_SSA_HP = 70                                                 --~ HP% Percent to Equip {Normal_A_ID}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Don't let any those above IDs are empty, you if you don't have a specific item, just put NINEs -> 99999 (Infinity).
--NOTE: Remove its module if you won't use amulets.
-----------------------------------------------------| Safer SSA            |---------------------------------------------|
Module.New ('SSA Safer_1', function(Module)
    if Auto_SSA
    	and Self.HealthPercent() <= Equiper_SSA_HP
    	and Self.ItemCount (3081) > 0
    	and Self.Amulet().id ~= 3081
        then
        Self.Equip (3081, "amulet")
        print ("Safer { SSA } Enabled ..")
    end
end)

Module.New ('SSA Safer_2', function(Module)
	if Auto_SSA
		and Self.HealthPercent() >= Dequiper_SSA_HP
		then
		Self.Equip (Normal_A_ID, "amulet") 
	end
end)