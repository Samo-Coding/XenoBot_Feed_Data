dofile('[CONFIG] Ramoa.lua')
dofile('ssLib.lua')
registerEventListener(WALKER_SELECTLABEL, "onLabel")
print("RAMOA. CHECK OUT WWW.SOLID-SCRIPTS.COM FOR MORE SCRIPTS.")

Targeting.Start()
Looter.Start()

function onLabel(label)
	if(label == "Backpacks") then
		Client.HideEquipment()
		repeat
			Self.CloseContainers()
			wait(200, 400)
			Self.OpenMainBackpack(true):OpenChildren({_suppliesBackpack, true}, {_stackBackpack, true}, {_rareBackpack, true}, {_goldBackpack, true})
			wait(200, 400)
		until SolidScripts.CheckBackpacks(5)
	elseif(label == "Stamina") then
		SolidScripts.CheckStamina(false)
	elseif(label == "BankNPC") then
		SolidScripts.WithdrawMoney()
	elseif(label == "Withdraw") then
		SolidScripts.WithdrawItem(_withdrawFood, 3725, 50, 2)
	elseif(label == "PotionsNPC") then
		SolidScripts.BuyPotions(_useRunes)
	elseif(label == "CheckSupplies") then
		SolidScripts.CheckSupplies()
	elseif(label == "Check") then
		SolidScripts.Check()
	elseif(label == "Deposit") then
		SolidScripts.ReachDepot()
		Self.DepositItems({10290, 0}, {3079, 0}, {3434, 0}, {7456, 0}, {8073, 0}, {10244, 0}, {3324, 0}, {3067, 0}, {3574, 0}, {3415, 0}, {3271, 0}, {3284, 0}, {3429, 0}, {3373, 0}, {3265, 0}, {3357, 0}, {3008, 0}, {3007, 0}, {3076, 0}, {3311, 0}, {3062, 0}, {3353, 0}, {3305, 0}, {3413, 0}, {3441, 0}, {3377, 0}, {3367, 0}, {3056, 0}, {3078, 0}, {3299, 0}, {3052, 0}, {3054, 0}, {3046, 0}, {3300, 0}, {3045, 0}, {3338, 0})
		Self.DepositItems({5925, 1}, {3010, 1}, {5914, 1}, {11449, 1}, {3034, 1}, {3028, 1}, {3027, 1}, {9685, 1}, {11475, 1}, {10277, 1}, {9645, 1}, {10320, 1}, {9639, 1}, {3017, 1}, {5913, 1}, {9649, 1}, {9647, 1}, {11467, 1}, {10283, 1}, {10303, 1}, {10291, 1}, {11466, 1}, {11484, 1})
	elseif(label == "Travel|Venore") then
		SolidScripts.Travel("Jack Fate", {"hi", "venore", "yes"}, "Travel1")
	elseif(label == "Travel|LB") then
		SolidScripts.Travel("Captain Fearless", {"hi", "liberty bay", "yes"}, "Travel2")
	elseif(label == "Travel|Goroma") then
		SolidScripts.Travel("Jack Fate", {"hi", "goroma", "yes"}, "Travel3")
	elseif(label == "Travel|LB2") then
		SolidScripts.Travel("Jack Fate", {"hi", "liberty bay", "yes"}, "Travel4")
	elseif(label == "CheckSofts") then
		SolidScripts.CheckSofts()
	elseif(label == "RepairSofts") then
		SolidScripts.RepairSofts()
	elseif(label == "Rope1") then
		SolidScripts.UseRope(32086, 32577)
	elseif(label == "Rope2") then
		SolidScripts.UseRope(32097, 32576)
	elseif(label == "checkPosRope3") then
		SolidScripts.CheckPositionZ(8, "bRope3")
	elseif(label == "Rope3") then
		SolidScripts.UseRope(31936, 32594)
	elseif(label == "Rope4") then
		SolidScripts.UseRope(31915, 32590)
	elseif(label == "tel1") then
		SolidScripts.Teleport(EAST, "b4tel1")
	elseif(label == "tel2") then
		SolidScripts.Teleport(WEST, "b4tel2")
	elseif(label == "Hole1") then
		SolidScripts.CheckPositionZ(8, "BeforeHole1")
	elseif(label == "CheckPos1_1") then
		SolidScripts.CheckPositionZ(7, "Rope1")
	elseif(label == "CheckPos1") then
		SolidScripts.CheckPosition(32091, 32576, 8, "BeforePos1")
	elseif(label == "Hole2") then
		SolidScripts.CheckPositionZ(8, "BeforeHole2")
	elseif(label == "CheckPos2_2") then
		SolidScripts.CheckPositionZ(7, "Rope2")
	elseif(label == "CheckPos2") then
		SolidScripts.CheckPosition(32091, 32576, 8, "BeforePos2")
	end
end

if(_dropVials) then
	Module.Start('vial-dropper')
end

if(_refillMana) then
	Module.Start('mana-refiller')
end

if(_useSoftBoots) then
	Module.Start('equip-softs')
end

if(_useSkinner) then
	Module.Start('skinner-duster')
end

if(_screenLevel) then
	Module.Start('screen-shooter')
end

Module.Start('sort-supplies')