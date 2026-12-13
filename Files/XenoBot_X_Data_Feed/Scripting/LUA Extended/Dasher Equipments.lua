-- BE HAPPY :D

----- SET SAFE -----
WeaponSafe = Item.GetID("club")
ArmorSafe  = Item.GetID("frostheart platemail")
ShieldSafe = Item.GetID("prismatic shield")
HelmetSafe = Item.GetID("prismatic helmet")
LegsSafe   = Item.GetID("falcon greaves")
AcessSafe  = Item.GetID("lit moon mirror")

----- SET HUNT -----
WeaponHunt = Item.GetID("hammer of destruction")
ArmorHunt  = Item.GetID("falcon plate")
HelmetHunt = Item.GetID("falcon coif")
LegsHunt   = Item.GetID("falcon greaves")
AcessHunt  = Item.GetID("gleaming starlight vial")
ShieldHunt = Item.GetID("")



----- TROCA EQUIPS(SAFE) -----
elseif (label == "EquipsSAFE") then
    print("Trocando para Equips SAFE!")
    wait(100)
    Walker.Stop()
    while Self.Weapon().id ~= WeaponSafe do
    Self.Equip(WeaponSafe, "weapon")
    end
    while Self.Shield().id ~= ShieldSafe do
    Self.Equip(ShieldSafe, "shield")
    end
    while Self.Armor().id ~= ArmorSafe do
    Self.Equip(ArmorSafe, "armor")
    end
    while Self.Head().id ~= HelmetSafe do
    Self.Equip(HelmetSafe, "head")
    end
    while Self.Legs().id ~= LegsSafe do
    Self.Equip(LegsSafe, "legs")
    end
    while Self.Ammo().id ~= AcessSafe do
    Self.Equip(AcessSafe, "ammo")
    end
    Walker.Start()
    
            
    ----- TROCA EQUIPS(HUNT) -----
    elseif (label == "EquipsHUNT") then
    print("Trocando para Equips HUNT!")
    wait (100)
    Walker.Stop()
    while Self.Weapon().id ~= WeaponHunt do
    Self.Equip(WeaponHunt, "weapon")
    end
    while Self.Armor().id ~= ArmorHunt do
    Self.Equip(ArmorHunt, "armor")
    end
    while Self.Head().id ~= HelmetHunt do
    Self.Equip(HelmetHunt, "head")
    end
    while Self.Legs().id ~= LegsHunt do
    Self.Equip(LegsHunt, "legs")
    end
    while Self.Ammo().id ~= AcessHunt do
    Self.Equip(AcessHunt, "ammo")
    end
    while Self.Shield().id ~= ShieldHunt do
    Self.Equip(ShieldHunt, "shield")
    end
    Walker.Start()