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

--		[[Recommended to only hunt/stay one cave, but fully optional]]
--		[[If all spawns/stay set to false, it will hunt the basic stage3 floor]]

_mantaCave = true			-- Do you want to hunt the Manta cave?	
_stayManta = false			-- Do you want to stay hunting in Manta Cave?
_tanjisCave = false			-- Do you want to hunt the Tanjis cave?
_stayTanjis = false			-- Do you want to stay hunting in Tanjis Cave?
_obojusCave = false			-- Do you want to hunt the Obojus Cave?
_stayObujos = false			-- Do you want to stay hunting in Obojus Cave?
_jaulCave = false			-- Do you want to hunt the Jaul Cave?	
_stayJaul = false			-- Do you want to stay hunting in Jaul Cave?

_sellItems = true			-- Do you want to sell items directly to NPC? >Strongly Recommended<

_mainBackpack = 'Backpack Of Holding' 		-- name of main backpack
_suppliesBackpack = 'Zaoan Chess Box'		-- name of mana backpack
_stackBackpack = 'Brocade Backpack' 		-- name of backpack for stackable items
_rareBackpack = 'Blue Backpack' 			-- name of backpack for non-stackable items
_goldBackpack = 'Backpack' 					-- name of backpack for gold

_useManaPotions = true 				-- buy mana potions
_manaPotions = 'mana potion'		-- name or id
_manaMaximum = 2000 				-- how many mana potions to buy
_manaMinimum = 600					-- how many potions to leave the spawn


_useHealthPotions = true					-- buy health potions
_healthPotions = 'ultimate health potion' 	-- name or id >Necesarry to use UHP<
_healthMinimum = 50							-- how many health potions to buy
_healthMaximum = 200						-- how many potions to leave the spawn

_useSoftBoots = false 				-- use softboots
_normalBoots = 3079 				-- id of 'normal' boots to equip while not using soft boots

_withdrawFood = false 				-- withdraw brown mushrooms

_sortSupplies = true				-- puts your supplies into supply bp						-> Recommended
_refillMana = true 					-- refill mana to almost full when no monsters on screen 	-> Strongly Recommended (NECESARY)
_dropVials = true 					-- drop empty vials on the floor when cap is below 200		-> Recommended

_minimumCap = 200 					-- minimum cap to leave spawn
_logoutStamina = 16 				-- how many hours of stamina to logout  [0 to disable]

_anchorExit = false			-- Do you want to exit via the small golden anchor? requires small golden anchor in backpack. RECOMMENDED for faster refill!

_screenLevel = true			-- Shoot screenshot on level up!

_lureMonstersCount = 2		-- How many creatures to start attack? 2 recommended.


--						[[SHOOTER SETTINGS]]					--
_lureMode = true			-- True to only execute exoris when you actually got target -> Strongly Recommended
_utitoTempo = true 			-- Cast Utito Tempo before Exoris

--						[[ END OF SETTINGS ]]					--

