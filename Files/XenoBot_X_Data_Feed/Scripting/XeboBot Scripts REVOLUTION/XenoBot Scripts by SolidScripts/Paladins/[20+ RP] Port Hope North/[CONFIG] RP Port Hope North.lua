--					[[ www.Solid-Scripts.com ]]
--						[[ SETTINGS ]]

_mainBackpack = 'Backpack' -- name of main backpack
_lootBackpack = 'Green Backpack' -- name of backpack for loot
_goldBackpack = 'Golden Backpack' -- name of backpack for gold

_useManaPotions = true -- buy mana potions
_manaPotions = 'mana potion' -- name or id
_manaMaximum = 30 -- how many mana potions to buy
_manaMinimum = 10 -- how many potions to leave the spawn

_useHealthPotions = true -- buy health potions
_healthPotions = 'health potion' -- name or id
_healthMaximum = 10 -- how many health potions to buy
_healthMinimum = 5 -- how many potions to leave the spawn

_useAmmunition = true -- buy ammunition
_ammo = 'royal spear' -- name or id
_ammoMaximum = 10 -- how many ammunition to buy
_ammoMinimum = 5 -- how many ammunition to leave the spawn

_useSoftBoots = false -- use softboots
_normalBoots = 3079 -- id of 'normal' boots to equip while not using soft bo

_refillMana = false -- refill mana to almost full when no monsters on screen
_dropVials = true -- drop empty vials on the floor when cap is below 200
_minimumCap = 10 -- minimum cap to leave spawn
_logoutStamina = 16 -- how many hours of stamina to logout  [0 to disable]

_screenLevel = true

_doTask = false -- do you want to make Crocodile task?

-- SWITCH WEAPON IF YOU HAVE NO AMMO (WILL SWITCH BACK AGAIN ONCE YOU GET 5+ AMMO)
_switchWeapon = true
_weapon = "fire sword"
_distanceWeapon = _ammo