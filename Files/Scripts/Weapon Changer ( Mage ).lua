-------------------------------------------------------------------------------------------------
-- Target names are case sensitive! So if the target is a rat you should write "Rat", not "rat".-
-------------------------------------------------------------------------------------------------

Target1 = "Rotworm"
Wand1 = "magic sword"

Target2 = "Skeleton"
Wand2 = "magic sword"

Target3 = "Slime"
Wand3 = "wand of defiance"
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------
------------------------------------------------------------------------------------------------

Wand1ID = Item.GetID(Wand1)
Wand2ID = Item.GetID(Wand2)
Wand3ID = Item.GetID(Wand3)
function getTargetName()
local cid = Self.GetSpectators()
	for i = 1, #cid do
		if cid[i]:ID() == Self.TargetID() then 
			TargetName = cid[i]:Name()
			break
		else
			TargetName = 0
		end
	end
	return TargetName
end
Module.New("Wand switcher", function()
Target = getTargetName()
	if Target == Target1 and Self.Weapon().id ~= Wand1ID then 
		Self.Equip(Wand1, "weapon") 
	elseif Target == Target2 and Self.Weapon().id ~= Wand2ID then 
		Self.Equip(Wand2, "weapon") 
	elseif Target == Target3 and Self.Weapon().id ~= Wand3ID then 
		Self.Equip(Wand3, "weapon") 
	end
wait(1000)
end)