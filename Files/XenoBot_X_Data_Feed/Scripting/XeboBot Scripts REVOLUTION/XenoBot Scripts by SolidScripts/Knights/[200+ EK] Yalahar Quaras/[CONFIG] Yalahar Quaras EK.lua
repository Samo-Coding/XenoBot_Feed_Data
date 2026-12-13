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

_mainBackpack = 'Backpack' -- name of main backpack
_stackBackpack = 'Green Backpack' 			-- name of backpack for stackable items
_rareBackpack = 'Blue Backpack' --name of backpack for non-stackable items
_goldBackpack = 'Golden Backpack' -- name of backpack for gold
_suppliesBackpack = 'Purple Backpack' -- name of backpack for potions

_useManaPotions = true -- buy mana potions
_manaPotions = 'mana potion' -- name or id
_manaMaximum = 1300 -- how many mana potions to buy
_manaMinimum = 200 -- how many potions to leave the spawn

_useHealthPotions = true					-- buy health potions
_healthPotions = 'great health potion'	 	-- name or id
_healthMinimum = 50							-- how many health potions to buy
_healthMaximum = 100						-- how many potions to leave the spawn

_extra = 1000

_useRecoverySpell = true
_recoverySpell = "utura"

_useSoftBoots = false 		-- use softboots
_normalBoots = 3079			-- id of 'normal' boots to equip while not using soft boots

_HardCoreRoom = false		--Do you want to go to the hardcore room?
_shortcut = false			-- use the gate mechanism (false - goes to spawn through the magician quarter)

_refillMana = false			-- refill mana to almost full when no monsters on screen
_dropVials = true 			-- drop empty vials on the floor when cap is below 200
_minimumCap = 80 			-- minimum cap to leave spawn
_logoutStamina = 16 		-- how many hours of stamina to logout  [0 to disable]

_screenLevel = true