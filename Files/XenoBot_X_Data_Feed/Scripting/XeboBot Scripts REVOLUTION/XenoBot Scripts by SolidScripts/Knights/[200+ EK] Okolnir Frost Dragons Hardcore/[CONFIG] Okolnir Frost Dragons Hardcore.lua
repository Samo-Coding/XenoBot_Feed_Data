--						[[ SolidScripts.TK ]]

--						[[ BACKPACKS ]]
--			[1] Main Backpack (Default: Backpack)
--			[2] Stackable Backpack (Default: Green Backpack)
--			[3] Non-Stackable Backpack (Default: Blue Backpack)
--			[4] Gold Backpack (Default: Golden Backpack)

--						[[ DEPOSIT ]]
--			[1] Backpack (Rares)
--			[2] Backpack (Creature Products)

--						[[ SETTINGS ]]

_mainBackpack = 'Backpack Of Holding' 		-- name of main backpack
_suppliesBackpack = 'Orange Backpack'		-- name of mana backpack
_rareBackpack = 'Brocade Backpack' 			-- name of backpack for non-stackable items
_goldBackpack = 'Backpack' 			-- name of backpack for gold

_useManaPotions = true -- buy mana potions
_manaPotions = 'mana potion' -- name or id
_manaMaximum = 1500 -- how many mana potions to buy
_manaMinimum = 300 -- how many potions to leave the spawn

_useHealthPotions = true					-- buy health potions
_healthPotions = 'ultimate health potion' 	-- name or id
_healthMinimum = 30							-- how many health potions to buy
_healthMaximum = 150						-- how many potions to leave the spawn

_dropGold = true -- drop gold coins if below 100 cap
_refillMana = true -- refill mana to almost full when no monsters on screen
_dropVials = true -- drop empty vials on the floor when cap is below 200
_minimumCap = 150 -- minimum cap to leave spawn
_logoutStamina = 16 -- how many hours of stamina to logout  [0 to disable]

_useSoftBoots = false 		-- use softboots
_normalBoots = 3079 		-- id of 'normal' boots to equip while not using soft bo

_westSide = true -- hunt west part of Okolnir
_eastSide = true -- hunt east part of Okolnir

--						[[ END OF SETTINGS ]]