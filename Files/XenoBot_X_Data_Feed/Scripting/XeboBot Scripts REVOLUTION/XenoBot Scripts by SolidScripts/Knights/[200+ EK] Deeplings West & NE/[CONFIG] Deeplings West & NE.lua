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

_stage1 = false				-- Are your Deepling Stage 1? If it's 2 or 3 then set to false.
_northEast = false			-- Do you want to go N-E Deepling spawn?
_workerSpawn = false		-- Do you want to go Deepling Worker spawn?
_tower = true				-- Do you want to hunt the tower?
_floor1 = false				-- Do you want to hunt the first floor spiral?	Only if stage 1
_floor2 = false				-- Do you want to hunt the second floor spiral?	Only if stage 1			
_floor3 = false				-- Do you want to hunt the third floor spiral?	Only if stage 1	

_forSpiral = true			-- Do you want to go the small passage to west spiral?

_sellItems = true			-- Do you want to sell items directly to NPC? >Strongly Recommended<

_mainBackpack = 'Backpack Of Holding' 		-- name of main backpack
_suppliesBackpack = 'Zaoan Chess Box'		-- name of mana backpack
_stackBackpack = 'Brocade Backpack' 			-- name of backpack for stackable items
_rareBackpack = 'Moon Backpack' 			-- name of backpack for non-stackable items
_goldBackpack = 'Orange Backpack' 			-- name of backpack for gold


_useManaPotions = true 				-- buy mana potions
_manaPotions = 'mana potion'		-- name or id
_manaMaximum = 1700 				-- how many mana potions to buy
_manaMinimum = 300					-- how many potions to leave the spawn


_useHealthPotions = true					-- buy health potions
_healthPotions = 'ultimate health potion' 	-- name or id >Necesarry to use UHP<
_healthMinimum = 40							-- how many health potions to buy
_healthMaximum = 150						-- how many potions to leave the spawn


_screenLevel = true					-- Shoot screenshot upon level!

_useSoftBoots = true 				-- use softboots
_normalBoots = 3079 				-- id of 'normal' boots to equip while not using soft boots

_withdrawFood = false 				-- withdraw brown mushrooms

_sortSupplies = true				-- puts your supplies into supply bp						-> Recommended
_refillMana = true 					-- refill mana to almost full when no monsters on screen 	-> Recommended
_dropVials = true 					-- drop empty vials on the floor when cap is below 200		-> Recommended

_minimumCap = 170 					-- minimum cap to leave spawn
_logoutStamina = 16 				-- how many hours of stamina to logout  [0 to disable]


--						[[SHOOTER SETTINGS]]					--
_lureMode = true			-- True to only execute exoris when you actually got target -> Recommended
_utitoTempo = false 		-- Cast Utito Tempo before Exoris

_PvPSafe = false 			-- PvP Safe Mode for Hardcore Servers

--						[[ END OF SETTINGS ]]					--

