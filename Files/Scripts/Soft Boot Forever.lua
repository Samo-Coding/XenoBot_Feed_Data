Module.New("SoftSwitcher", function(Softs)

local OtherBootID = 6529  -- Item ID of other boots

local Mana = 99999999  -- Mana to equip or remove softs

	if (Self.Feet().id ~= 6529) and (Self.ItemCount(6529) >= 1) and (Self.Mana() <= Mana) and (Self.isInPz() == false) then

		Self.Equip(6529, "feet")

	elseif (Self.Feet().id ~= OtherBootID) and (Self.ItemCount(OtherBootID) >= 1) and (Self.Mana() > Mana) or (Self.isInPz() and Self.Feet().id ~= OtherBootID) then

		Self.Equip(OtherBootID, "feet")

	end

	Softs:Delay(200 * math.random(3,15)) -- 600ms to 3000ms delay

end)