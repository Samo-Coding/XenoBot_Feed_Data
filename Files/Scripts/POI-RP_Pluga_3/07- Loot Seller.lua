local Items_List =
{
    Johny = {"Giant Shimmering Pearl", "Emerald Bangle", "Blue Gem", "Green Gem", "Red Gem", "Violet Gem", "White Gem", "Yellow Gem", "Hailstorm Rod", "Small Amethyst", "War Horn", "Haunted Blade", "Skull Staff", "Tower Shield", "Giant Sword", "Butcher's Axe", "Blue Robe", "Fire Axe", "Ice Rapier", "Death Ring", "Skull Helmet", "Ruby Necklace", "Vile Axe", "Golden Legs", "Steel Boots", "Silver Brooch", "Terra Mantle", "Platinum Amulet", "Gold Ring", "Mastermind Shield", "Golden Legs", "Demonrage Sword", "Demon Shield", "Hammer of Wrath", "Terra Legs", "Unholy Bone", "Skeleton Decoration", "Cat's Paw", "Hair of a Banshee", "Petrified Scream", "Demon Horn", "Bundle of Cursed Straw", "Seeds", "Glob of Acid Slime", "Glob of Tar", "White Pearl", "Black Pearl", "Gold Ingot", "Small Emerald", "Small Amethyst", "Small Topaz", "Small Ruby", "Small Diamond"}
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