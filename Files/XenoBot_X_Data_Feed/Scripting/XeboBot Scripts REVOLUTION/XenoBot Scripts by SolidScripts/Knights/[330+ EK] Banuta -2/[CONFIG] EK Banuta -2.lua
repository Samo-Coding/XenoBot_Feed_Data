--						[[ www.solid-scripts.com ]]

--						[[ BACKPACKS ]]
--			[1] Main Backpack
--			[2] Potions Backpack
--			[3] Stackable Backpack 
--			[4] Non-Stackable Backpack 
--			[5] Gold Backpack
--			[6] Amulet+Ring Backpack

--						[[ DEPOSIT ]]
--			[1] Backpack (Creature Products)
--			[2] Backpack (Rares)
--			[3] Backpack (Garlic Necklaces)
--			[4] Backpack (Weapon Rings)

--						[[ SETTINGS ]]

_mainBackpack = 'Jewelled Backpack' 		-- name of main backpack
_suppliesBackpack = 'Backpack of Holding'		-- name of supplies backpack
_stackBackpack = 'Fur Backpack' 			-- name of backpack for stackable items
_rareBackpack = 'Dragon Backpack' 		-- name of backpack for non-stackable items
_goldBackpack = 'Yellow Backpack' 			-- name of backpack for gold
_amuletBackpack = 'Deepling Backpack'			-- name of backpack of amulet+rings


_useManaPotions = true 					-- buy mana potions
_manaPotions = 'mana potion'			-- name or id
_manaMaximum = 2200 					-- how many mana potions to buy
_manaMinimum = 800						-- how many potions to leave the spawn


_useHealthPotions = true					-- buy health potions
_healthPotions = 'ultimate health potion' 	-- name or id >Necesarry to use UHP<
_healthMinimum = 90							-- how many health potions to buy
_healthMaximum = 350						-- how many potions to leave the spawn


_buyAmulets = false				-- Buys amulets/rings from djinn. Requires Blue Djinn
_withdrawAmulets = true		-- Withdraw amulets from depot. Only valid if _buyAmulets is set to false.
_withdrawRings = true			-- Withdraw rings from depot. Only valid if _buyAmulets is set to false.
_useAmulets = true				-- true to use garlic necklaces inside spawn
_useRings = true				-- true to use sword/axe/club rings inside spawn

--NO MORE THAN 20 TOTAL AMULETS+RINGS, SINCE THEY SHARE SAME BACKPACK SLOTS (unless you use bigger backpack for this)--
_amuletID = 3083 						--id on amulet (3083 = garlic)
_AmuletMax = 15							--how many amulets
_ringID = 3091							--id on ring (3091 = sword / 3092 = axe / 3093 = club)
_RingMax = 4							--how many rings
	

_northRoom = true					-- Do you want to hunt the hardcore north room -2, (up to 4x medusa)
_utitoTempo = true 					-- Cast Utito Tempo before Exoris


_useSoftBoots = false 				-- use softboots
_normalBoots = 3079 				-- id of 'normal' boots to equip while not using soft boots

_sortSupplies = true				-- puts your supplies into supply bp						-> Strongly Recommended (NECESARRY)
_refillMana = true 					-- refill mana to almost full when no monsters on screen 	-> Strongly Recommended
_dropVials = true 					-- drop empty vials on the floor when cap is below 200		-> Strongly Recommended (NECESARRY)

_screenLevel = true

_minimumCap = 120 					-- minimum cap to leave spawn
_logoutStamina = 16 				-- how many hours of stamina to logout  [0 to disable]
--						[[SHOOTER SETTINGS ]]

_utitoTempo = true 							-- Cast Utito Tempo before Exoris
_PvPSafe = true							-- PvP Safe Mode for Hardcore Servers

--						[[ END OF SETTINGS ]]					--

