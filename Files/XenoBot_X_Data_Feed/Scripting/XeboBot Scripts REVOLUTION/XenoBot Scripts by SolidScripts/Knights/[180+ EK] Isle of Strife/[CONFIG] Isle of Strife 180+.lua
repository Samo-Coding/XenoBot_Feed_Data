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

_sellItems = false			--Do you want to sell items directly to NPC?

_mainBackpack = 'Backpack Of Holding' 		-- name of main backpack
_suppliesBackpack = 'Pirate Backpack'		-- name of mana backpack
_stackBackpack = 'Fur Backpack' 			-- name of backpack for stackable items
_rareBackpack = 'Expedition Backpack' 			-- name of backpack for non-stackable items
_goldBackpack = 'Beach Backpack' 			-- name of backpack for gold


_useManaPotions = true 				-- buy mana potions
_manaPotions = 'mana potion'	-- name or id
_manaMaximum = 500 					-- how many mana potions to buy
_manaMinimum = 200					-- how many potions to leave the spawn

_useHealthPotions = true					-- buy health potions
_healthPotions = 'ultimate health potion' 	-- name or id
_healthMinimum = 30							-- how many health potions to buy
_healthMaximum = 100						-- how many potions to leave the spawn


_useSoftBoots = true 		-- use softboots
_normalBoots = 3079 		-- id of 'normal' boots to equip while not using soft boots

_useShortcut = true			-- use the shortcut via carpet teleports to muggy plains?
_withdrawFood = false 		-- withdraw brown mushrooms

_sortSupplies = true		-- puts your supplies into supply bp, ammo to ammo bp
_refillMana = false 		-- refill mana to almost full when no monsters on screen
_dropVials = true 			-- drop empty vials on the floor when cap is below 200

_minimumCap = 150 			-- minimum cap to leave spawn
_logoutStamina = 16 		-- how many hours of stamina to logout  [0 to disable]

_screenLevel = true