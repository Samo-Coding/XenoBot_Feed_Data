local Mana_Name = "Ultimate Mana Potion"


Module.New("manabuy", function(Module)
	if Self.ItemCount(Mana_Name) <= 50
		then
		Self.SayToNpc ({"hi", "trade"}, 100)
		wait(100)
		Self.ShopBuyItemsUpTo(Mana_Name, 100)
	end
	Module:Delay(1000)
end)

Module.New("Speller", function(module)
	if Self.Mana() >= 1000
		then
		Self.Cast("Utana Vid",  440)
		Self.Cast("Exura Vita", 160)
	end
end)