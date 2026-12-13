local Items_List =
{
    Johny = {"Sacred Tree Amulet", "Mycological Bow", "Springsprout Rod", "Deepworm Jaws", "Deepworm Spike Roots", "Deepworm Spikes", "Diremaw Brainpan", "Diremaw Legs", "Poisonous Slime", "Small Enchanted Amethyst", "Small Enchanted Emerald", "Green Crystal Shard", "Blue Crystal Shard", "Violet Crystal Shard", "Small Emerald", "Giant Shimmering Pearl", "Gold Ingot", "Onyx Chip", "Terra Boots", "Terra Legs", "Terra Mantle", "Terra Amulet"}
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