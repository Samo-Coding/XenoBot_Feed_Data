--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Soft Boots ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Self_Say_Repair   = true                                       --~ Recharge Soft Boots by Casting Self_Repair_Spell
-- - - - - - - - - -- ~--------------------~ Spells ~----------------|-~__________________________________________________|
local Self_Repair_Spell = "!SoftBoots"                               --~ Recharge Soft Boots by Casting This Word


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

Module.New ('Self Say Repair',    function(Module)
    if Self_Say_Repair and Self.ItemCount (6530) > 0
        then
        print ("Soft Boots is worn, Self-Repairing..")
        wait (1500)
        
        Self.Say (Self_Repair_Spell)

        print ("Soft Boots was repaired Successfully")
    end
end)