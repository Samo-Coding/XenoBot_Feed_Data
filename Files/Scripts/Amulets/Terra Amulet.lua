--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Amulets & Necklaces      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Equip_Amulet  = true                                                 --~ Equip Amulets ?
Normal_A_ID   = 31631                                                --~ The Cobra Amulet
-- - - - - - - - - -- ~--------------------: Amulet.IDs :------------|-~__________________________________________________|
Amulet_ID     = 814                                                  --~ Terra Amulet
Equipped_A_ID = 814                                                  --~ Terra Amulet
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| Amulet Equiper       |---------------------------------------------|
Module.New ('Amulet Equiper', function(Module)
    if Equip_Amulet
        and Self.ItemCount (Amulet_ID) > 0
        and Self.Amulet().id ~= Equipped_A_ID
        and Self.isInFight()
        and not Self.isInPz()
        then
        Self.Equip (Amulet_ID, "amulet")

        print ("The [Terra Amulet] Was Equipped Successfully")
        
    elseif Equip_Amulet
        and Self.ItemCount (Amulet_ID) <= 0
        and Self.Amulet().id ~= Equipped_A_ID
        or not Self.isInFight()
        or Self.isInPz()
        then
        Self.Equip (Normal_A_ID, "amulet")
    end
    end)
