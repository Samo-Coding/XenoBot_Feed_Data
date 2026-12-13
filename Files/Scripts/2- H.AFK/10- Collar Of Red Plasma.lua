--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Amulets & Necklaces      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Equip_Amulet  = true                                                 --~ Equip Amulets ?
Normal_A_ID   = 31631                                                --~ The Cobra Amulet
-- - - - - - - - - -- ~--------------------: Amulet.IDs :------------|-~__________________________________________________|
Amulet_ID     = 23544                                                --~ Collar of Red Plasma
Equipped_A_ID = 23528                                                --~ Collar of Red Plasma {Equipped_A_ID}
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| Amulet Equiper       |---------------------------------------------|
Module.New ('Amulet Equiper',       function(Module)
    if Equip_Amulet
        and Self.ItemCount (Amulet_ID) > 0
        and Self.Amulet().id ~= Equipped_A_ID
        and Self.isInFight()
        and not Self.isInPz()
        then
        Self.Equip (Amulet_ID, "amulet")

        print ("The [Collar of Red Plasma] Was Equipped Successfully")
        
    elseif Equip_Amulet
        and Self.ItemCount (Amulet_ID) <= 0
        and Self.Amulet().id ~= Equipped_A_ID
        or not Self.isInFight()
        or Self.isInPz()
        then
        Self.Equip (Normal_A_ID, "amulet")
    end
    end)
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 460, "ON: Collar Of Red Plasma", 0,255,0)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Collar Of Red Plasma")
end)
