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

_vocation = 'druid'			-- 'sorcerer' or 'druid'

_mainBackpack = 'Backpack Of Holding' 		-- name of main backpack
_suppliesBackpack = 'Zaoan Chess Box'		-- name of supplies backpack
_stackBackpack = 'Moon Backpack' 			-- name of backpack for stackable items
_rareBackpack = 'Brocade Backpack' 		-- name of backpack for non-stackable items
_amuletBackpack = 'Jewelled Backpack'			-- name of backpack of amulet+rings


_useManaPotions = true 					-- buy mana potions
_manaPotions = 'great mana potion'			-- name or id
_manaMaximum = 600 					-- how many mana potions to buy
_manaMinimum = 150						-- how many potions to leave the spawn

_useRunes = true
_rune = 'thunderstorm rune' 	-- do not change
_runeMinimum = 300
_runeMaximum = 1000

_useRunes2 = true
_rune2 = 'sudden death rune' 	-- do not change
_runeMinimum2 = 100
_runeMaximum2 = 400

_refillThunderstorms = 'withdraw'	--Method to refill thunderstorm: 'buy' for edron, 'withdraw' for withdraw from depots 5th bp.

_buyAmulets = false				-- Buys amulets/rings from djinn. Requires Blue Djinn
_withdrawAmulets = true			-- Withdraw amulets from depots 3rd bp. Only valid if _buyAmulets is set to false.
_withdrawRings = false			-- Withdraw rings from depots 4th bp. Only valid if _buyAmulets is set to false.
_useAmulets = true				-- true to use garlic necklaces inside spawn
_useRings = false				-- true to use sword/axe/club rings inside spawn

--NO MORE THAN 20 TOTAL AMULETS+RINGS, SINCE THEY SHARE SAME BACKPACK SLOTS (unless you use bigger backpack for this)--
_amuletID = 3083 						--id on amulet (3083 = garlic)
_AmuletMax = 15							--how many amulets
_ringID = 16114							--id on ring (3091 = sword / 3092 = axe / 3093 = club / 16114 = prismatic)
_RingMax = 3							--how many rings

_northRoom = true					-- Do you want to hunt the hardcore north room -2, (up to 4x medusa)

_useMaxSpell = true				-- Use exevo gran mas frigo/vis?
_useGranSpell = true			-- Use exori gran frigo/vis?


_useSoftBoots = false 				-- use softboots
_normalBoots = 4033 				-- id of 'normal' boots to equip while not using soft boots

_sortSupplies = true				-- puts your supplies into supply bp						-> Strongly Recommended (NECESARRY)
_refillMana = true 					-- refill mana to almost full when no monsters on screen 	-> Strongly Recommended
_dropVials = true 					-- drop empty vials on the floor when cap is below 200		-> Strongly Recommended (NECESARRY)

_screenLevel = true

_minimumCap = 120 					-- minimum cap to leave spawn
_logoutStamina = 16 				-- how many hours of stamina to logout  [0 to disable]

--						[[ END OF SETTINGS ]]					--

