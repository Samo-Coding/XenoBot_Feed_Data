Ring_ID = 3091

Module.New ('Sword Ring Equiper', function(Module)
	if Self.ItemCount (Ring_ID) > 0 and Self.Ring().id ~= Item.GetRingActiveID (Ring_ID)
		then
		Self.Equip (Ring_ID, "ring")
	end
end)
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 480, "ON: Sword Ring", 0,255,0)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Sword Ring")
end)
