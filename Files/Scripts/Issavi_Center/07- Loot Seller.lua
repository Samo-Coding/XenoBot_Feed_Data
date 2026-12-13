local Items_List =
{
    Green_Djinn = {"Terra Rod", "Springsprout Rod", "Silver Amulet", "Dragon Necklace"},
    Blue_Djinn  = {"Elven Amulet", "Wand of Starstorm", "Wand of Defiance", "Wand of Draconia", "Wand of Inferno", "Fire Axe"},
    Rashid      = {"Terra Hood", "Sacred Tree Amulet", "Terra Amulet", "Silver Brooch", "Emerald Bangle", "Magma Amulet", "Magma Boots", "Magma Monocle", "Magma Legs", "Lightning Headband", "Lightning Pendant"},
    Yasir       = {"Goanna Meat", "Lizard Heart", "Red Goanna Scale", "Goanna Claw", "Blue Goanna Scale", "Sphinx Feather", "Sphinx Tiara", "Lamassu Hoof", "Lamassu Horn"},
    Hanna       = {"Green Crystal Splinter", "Small Enchanted Emerald", "Opal", "Blue Crystal Shard", "Small Amethyst", "Coral Brooch", "Small Sapphire", "White Pearl", "Onyx Chip", "Gemmed Figurine", "Green Crystal Shard", "Rainbow Quartz", "Blue Crystal Splinter", "Cyan Crystal Fragment", "Small Emerald", "Green Crystal Fragment", "Violet Crystal Shard", "Red Crystal Fragment"}
}
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| Yaman     |-----------------------------|
        if Label == "Yaman"
        	then

        	if Self.ItemCount(Items_List.Green_Djinn[i])
        		then
        		print ("Trading with NPC: Yaman\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Green_Djinn
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Green_Djinn[i])
        		end
        	end

        	Walker.Start()
------------> F ~--------------| Haroun    |-----------------------------|
        elseif Label == "Haroun"
        	then

        	if Self.ItemCount(Items_List.Blue_Djinn[i])
        		then
        		print ("Trading with NPC: Haroun\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Blue_Djinn
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Blue_Djinn[i])
        		end
        	end

        	Walker.Start()
------------> F ~--------------| Nah_Bob   |-----------------------------|
        elseif Label == "Nah_Bob"
        	then

        	if Self.ItemCount(Items_List.Blue_Djinn[i])
        		then
        		print ("Trading with NPC: Nah'Bob\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Blue_Djinn
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Blue_Djinn[i])
        		end
        	end

        	Walker.Start()
------------> F ~--------------| Rashid    |-----------------------------|
        elseif Label == "Rashid"
        	then

        	if Self.ItemCount(Items_List.Rashid[i])
        		then
        		print ("Trading with NPC: Rashid\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Rashid
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Rashid[i])
        		end
        	end

        	Walker.Start()
------------> F ~--------------| Yasir     |-----------------------------|
        elseif Label == "Yasir"
        	then

        	if Self.ItemCount(Items_List.Yasir[i])
        		then
        		print ("Trading with NPC: Yasir\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Yasir
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Yasir[i])
        		end
        	end

        	Walker.Start()
------------> F ~--------------| Hanna     |-----------------------------|
        elseif Label == "Hanna"
        	then

        	if Self.ItemCount(Items_List.Hanna[i])
        		then
        		print ("Trading with NPC: Hanna\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Hanna
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Hanna[i])
        		end
        	end

        	Walker.Start()
        end
end