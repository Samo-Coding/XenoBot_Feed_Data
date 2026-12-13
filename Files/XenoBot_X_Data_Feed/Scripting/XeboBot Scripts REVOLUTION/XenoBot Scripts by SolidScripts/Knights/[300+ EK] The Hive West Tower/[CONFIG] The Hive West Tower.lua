--						[[ SolidScripts ]]

--						[[ BACKPACKS ]]
--			[1] Main Backpack
--			[2] Potions Backpack
--			[3] Stackable Backpack 
--			[4] Non-Stackable Backpack 
--			[5] Gold Backpack

--						[[ DEPOSIT ]]
--			[1] Backpack (Creature Products)
--			[2] Backpack (Rares)

--						[[ SETTINGS ]]

_mainBackpack = 'Backpack Of Holding' 		-- name of main backpack
_suppliesBackpack = 'Orange Backpack'		-- name of mana backpack
_stackBackpack = 'Jewelled Backpack' 			-- name of backpack for stackable items
_rareBackpack = 'Blue Backpack' 			-- name of backpack for non-stackable items
_goldBackpack = 'Backpack' 			-- name of backpack for gold


_useManaPotions = true 				-- buy mana potions
_manaPotions = 'mana potion'		-- name or id
_manaMaximum = 1800 				-- how many mana potions to buy
_manaMinimum = 300					-- how many potions to leave the spawn

_useHealthPotions = true					-- buy health potions
_healthPotions = 'ultimate health potion' 	-- name or id
_healthMinimum = 30							-- how many health potions to buy
_healthMaximum = 150						-- how many potions to leave the spawn


_useRecoverySpell = true
_recoverySpell = "utura gran"

_sellItems = true			--Selling creature products, variable below controls the selling of rares
_sellRares = true			--Do you want to sell the non stackable rares? false will deposit in depot instead. e.g. Grasshoppers

_useSoftBoots = false 		-- use softboots
_normalBoots = 3079 		-- id of 'normal' boots to equip while not using soft boots

_withdrawFood = false 		-- withdraw brown mushrooms

_sortSupplies = true		-- puts your supplies into supply bp
_refillMana = true 			-- refill mana to almost full when no monsters on screen
_dropVials = true 			-- drop empty vials on the floor when cap is below 200

_minimumCap = 150 			-- minimum cap to leave spawn
_logoutStamina = 16 		-- how many hours of stamina to logout  [0 to disable]

-- Shooter Setting--
_utitoTempo = true	-- cast utito tempo before exoris
_lureMode = true			--true for only shoot spells when actually attacking and not running across surface


--						[[ END OF SETTINGS ]]
