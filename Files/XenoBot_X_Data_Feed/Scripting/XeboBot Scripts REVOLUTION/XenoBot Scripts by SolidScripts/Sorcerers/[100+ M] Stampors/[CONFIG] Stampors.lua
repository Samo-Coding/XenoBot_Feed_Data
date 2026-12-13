--						[[ www.solid-scripts.com ]]

--						[[ BACKPACKS ]]
--			[1] Main Backpack
--			[2] Potions Backpack
--			[3] Stackable Backpack 
--			[4] Non-Stackable Backpack 
--			[5] Gold Backpack
--			[6] Ammo Backpack

--						[[ DEPOSIT ]]
--			[1] Backpack (Creature Products)
--			[2] Backpack (Rares)

--						[[ SETTINGS ]]

_mainBackpack = 'Backpack of holding' -- name of main backpack
_stackBackpack = 'Green Backpack' -- name of backpack for stackable items
_rareBackpack = 'Blue Backpack' --name of backpack for non-stackable items
_goldBackpack = 'Golden Backpack' -- name of backpack for gold
_suppliesBackpack = 'Dragon Backpack' -- name of backpack for potions


_useManaPotions = true -- buy mana potions
_manaPotions = 'great mana potion' -- name or id
_manaMaximum = 200 -- how many mana potions to buy
_manaMinimum = 80 -- how many potions to leave the spawn

_useRunes = true
_rune = 'avalanche rune'
_runeMinimum = 50
_runeMaximum = 200

_hcRoom = true -- room behind the teleport true/false

_vocation = "druid"
_useMaxMasSpell = false -- use UE spell

_useSoftBoots = false 		-- use softboots
_normalBoots = 3079 		-- id of 'normal' boots to equip while not using soft boots

_useShortcut = true			-- use the shortcut via carpet teleports to muggy plains?
_withdrawFood = false 		-- withdraw brown mushrooms

_dropGold = true
_refillMana = true 		-- refill mana to almost full when no monsters on screen
_dropVials = true 			-- drop empty vials on the floor when cap is below 200

_minimumCap = 150 			-- minimum cap to leave spawn
_logoutStamina = 16 		-- how many hours of stamina to logout  [0 to disable]

_screenLevel = true