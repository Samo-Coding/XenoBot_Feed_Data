local Items_List =
{
    Johny = {"Skullcracker Armor", "Haunted Blade", "Skull Staff", "Onyx Flail", "Hailstorm Rod", "Wand of Inferno", "Wand of Cosmic Energy", "Crusader Helmet", "Fire Sword", "Crown Armor", "Crown Shield", "Ice Rapier", "Butcher's Axe", "Boots of Haste", "Death Ring", "Mercenary Sword", "Skull Helmet", "War Axe", "Ruby Necklace", "Emerald Bangle", "Steel Boots", "War Horn", "Hammer of Wrath", "Silver Brooch", "Vile Axe", "Golden Legs", "Demon Shield", "Platinum Amulet", "Demonrage Sword", "Gold Ring", "Terra Legs", "Terra Mantle", "Amber Staff", "Magma Legs", "Magma Boots", "Magma Coat", "Ruthless Axe", "Magma Amulet", "Magma Monocle", "Demonbone Amulet", "Spiked Squelcher", "Golden Armor", "Mastermind Shield", "Heavy Mace", "Unholy Bone", "Scythe Leg", "Skeleton Decoration", "Cat's Paw", "Demon Dust", "Bundle of Cursed Straw", "Seeds", "Hardened Bone", "Fiery Heart", "Hellhound Slobber", "Blazing Bone", "Small Diamond", "White Pearl", "Black Pearl", "Small Amethyst", "Gold Ingot", "Small Sapphire", "Small Topaz", "Small Ruby", "Small Emerald", "Giant Sword", "Essence of a bad dream", "Yellow piece of cloth", "Blue piece of cloth", "Red piece of cloth", "White piece of cloth", "Green piece of cloth", "Brown piece of cloth", "Blue Gem", "Green Gem", "Yellow Gem", "White Gem", "Red Gem", "Violet Gem"}
}
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| Johny   |-------------------------------|
    if Label == "Johny"
    	then

    	if Self.ItemCount(Items_List.Johny[i])
    		then
    		print ("Trading with NPC: Johny The Marketer\nPlease wait ..")

    		Walker.Stop()

    		Self.SayToNpc ({"Hi", "Trade"}, 65)

    		wait (Self.Ping() + 40, Self.Ping() + 70)

    		for i = 1, #Items_List.Johny
    			do
    			wait(150, 200)

    			Self.ShopSellAllItems(Items_List.Johny[i])
    		end
    	end

    	Walker.Start()
    end
end