--Change small stone to spear or other weapon when your ammo is low--
--Weapon Switcher Settings--
local AmmoWeaponID = 16141 -- ID of weapon you are training with. (Default: Small Stones)
local LowAmmoWeaponID = 7367 -- ID of weapon you want to switch to when low on ammo. (Default: Spears)
local MainWeaponID = 14768 -- ID of weapon you want to switch to when low on ammo. (Default: Spears) 

local SwitchOnLowAmmo = true -- Set to true if you want to switch to alternate weapon on low ammo.
local SwitchAmmoCount = 1 -- Amount of ammo to switch to alternate weapon at.
local SwitchWeaponBack = 100 -- Amount of ammo to switch to main weapon at.

local WeaponSwitcher = Module.New('Weapon Switcher', function()
   if (SwitchOnLowAmmo) then
        if (Self.Ammo().id == AmmoWeaponID and Self.Ammo().count <= SwitchAmmoCount) then
            if (MoveWeapon(LowAmmoWeaponID) and AlertOnLowAmmo) then alert() end
        end
        if (Self.Ammo().id == AmmoWeaponID and Self.Ammo().count <= SwitchWeaponBack) then
            if (MoveWeapon(MainWeaponID) and AlertOnLowAmmo) then alert() end
        end
    end
    wait(1000, 2000)
end, false)

function MoveWeapon(ItemID)
    local container = Container.GetFirst()
    while (container:isOpen()) do
        for spot = 0, container:ItemCapacity() do
            if (container:GetItemData(spot).id == ItemID) then
                return (container:MoveItemToEquipment(spot, 'weapon'))
            end
        end
        container = container:GetNext()
    end
    return false
end

if (SwitchOnLowAmmo) then WeaponSwitcher:Start() end