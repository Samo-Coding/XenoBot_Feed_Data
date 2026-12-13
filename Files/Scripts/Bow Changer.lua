--Script change bow to one-hand weapon and shield when you are underattack by many monsters--
-- Weapon Settings
local WeaponID = 7438 -- Item ID of the your default weapon. (Default: Mycological Bow)
local StarID = 7368 -- Item ID of your stars. (Default: Assassin Star)
-- Shield Settings
local ShieldID = 3415 -- Item ID of your shield. (Default: Demon Shield)
-- Creature Settings
local CreatureList = {"Bug", "Rat", "Elephant", "Nomad", "Hyaena","Bug", "Bandit"}
local CreatureCount = 1 -- How many monsters until you equip stars?
local CreatureRange = 6 -- Range of the monsters until you equip stars?
-- Do not edit anything below
Module.New('equip bow or stars and shield', function(module)
local mob = Self.GetTargets(CreatureRange)
local count = 0
    for i =1, #mob do
        if table.contains(CreatureList, mob[i]:Name()) then
            count = count + 1
        end
    end
    if count >= CreatureCount then
        if (Self.Weapon().id ~= StarID) or (Self.Shield().id ~= ShieldID) then
            if (Self.ItemCount(StarID) > 0) then        
                Self.Equip(StarID, "weapon", 100)
            else Self.Equip(WeaponID, "weapon")
            end
            module:Delay(1000)
            if (Self.ItemCount(ShieldID) > 0) then
                Self.Equip(ShieldID, "shield")
            end
            module:Delay(3000)
        end
    elseif (Self.Weapon().id ~= WeaponID) then
        if (Self.ItemCount(WeaponID) > 0) then
            Self.Equip(WeaponID, "weapon")
        else Self.Equip(StarID, "weapon", 100)
        end
    end
    module:Delay(3000)
end)