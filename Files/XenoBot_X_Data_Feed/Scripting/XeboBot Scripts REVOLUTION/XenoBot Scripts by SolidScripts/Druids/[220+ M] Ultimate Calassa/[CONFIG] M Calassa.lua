--				[>	>	>	www.solid-scripts.com	<	<	<]

--						[[ BACKPACKS ]]
--			[1] Main Backpack (Default: Backpack)
--			[2] Supplies Backpack (Default: Purple Backpack)			
--			[3] Stackable Backpack (Default: Green Backpack)
--			[4] Non-Stackable Backpack (Default: Blue Backpack)
--			[5] Gold Backpack (Default: Golden Backpack)

--						[[ DEPOSIT ]]
--			[1] Backpack (Rares)
--			[2] Backpack (Creature Products)

--						[[ SETTINGS ]]

_mainBackpack = 'Backpack Of Holding' 				-- name of main backpack
_stackBackpack = 'Brocade Backpack' 		-- name of backpack for stackable items
_rareBackpack = 'Fur Backpack' 		--name of backpack for non-stackable items
_goldBackpack = 'Backpack' 		-- name of backpack for gold
_suppliesBackpack = 'Jewelled Backpack'

_useManaPotions = true 				-- buy mana potions
_manaPotions = 'great mana potion' -- name or id
_manaMaximum = 500 					-- how many mana potions to buy
_manaMinimum = 150 					-- how many potions to leave the spawn

_useRunes = true
_rune = 'thunderstorm rune' -- name or id
_runeMinimum = 150
_runeMaximum = 500


_useSoftBoots = false 		-- use softboots
_normalBoots = 3079			-- id of 'normal' boots to equip while not using soft boots


_dropGold = true 			-- drop gold coins if below 100 cap
_refillMana = true			-- refill mana to almost full when no monsters on screen
_dropVials = true 			-- drop empty vials on the floor when cap is below 200
_minimumCap = 80 			-- minimum cap to leave spawn
_logoutStamina = 16 		-- how many hours of stamina to logout  [0 to disable]

_vocation = 'druid'			--Edit this in case you don't have a wand/rod, else it will detect your vocation automatically.

_screenLevel = true

_extra = 1000

-- [[Shooter]]--
_useMaxSpell = true 		-- Use UE spells?
PvPSafe = false				-- PvP Safe Mode for Hardcore Servers