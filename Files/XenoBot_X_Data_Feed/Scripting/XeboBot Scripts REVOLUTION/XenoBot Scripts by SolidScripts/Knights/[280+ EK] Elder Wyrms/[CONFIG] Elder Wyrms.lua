--						[[ www.solid-scripts.com ]]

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
_suppliesBackpack = 'Jewelled Backpack'		-- name of mana backpack
_stackBackpack = 'Brocade Backpack' 		-- name of backpack for stackable items
_rareBackpack = 'Blue Backpack' 			-- name of backpack for non-stackable items
_goldBackpack = 'Backpack' 					-- name of backpack for gold


_useManaPotions = true 						-- buy mana potions
_manaPotions = 'mana potion'				-- name or id
_manaMaximum = 2200 						-- how many mana potions to buy
_manaMinimum = 300							-- how many potions to leave the spawn


_useHealthPotions = true					-- buy health potions
_healthPotions = 'ultimate health potion' 	-- name or id
_healthMinimum = 70							-- how many health potions to buy
_healthMaximum = 250						-- how many potions to leave the spawn

_useRunes = true
_rune = 'avalanche rune' -- name or id
_runeMinimum = 20
_runeMaximum = 100

_screenLevel = false							-- Shoot screenshot upon level!

_monsterAlarm = true						-- do you want to alarm when the boss is on screen?
alarmMonsterName = "Tyrn"					-- do not change, this is the only boss in the spawn

_useSoftBoots = false 						-- use softboots
_normalBoots = 3079 						-- id of 'normal' boots to equip while not using soft boots

_withdrawFood = false 						-- withdraw brown mushrooms

_manaTargetOff = 100 						-- how many potions to disable targeting
_zPosOff = 14								-- what 'z' position to disable targeting (default 14)

_sortSupplies = true						-- puts your supplies into supply bp
_refillMana = true 							-- refill mana to almost full when no monsters on screen
_dropVials = true 							-- drop empty vials on the floor when cap is below 200
	
_minimumCap = 150 							-- minimum cap to leave spawn
_logoutStamina = 16 						-- how many hours of stamina to logout  [0 to disable]

--						[[SHOOTER SETTINGS ]]

_utitoTempo = true 							-- Cast Utito Tempo before Exoris
_PvPSafe = false							-- PvP Safe Mode for Hardcore Servers