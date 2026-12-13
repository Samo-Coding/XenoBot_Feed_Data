local Items_List =
{
    Green_Djinn = {"Springsprout Rod", "Glacial Rod"},
    Blue_Djinn  = {"Wand of Defiance", "Fire Axe", "Royal Helmet", "Crown Armor", "Crusader Helmet"},
    Rashid      = {"Spiked Squelcher", "Terra Boots", "Chaos Mace", "Epee", "Crystal Mace", "Sapphire Hammer", "Terra Legs", "Composite Hornbow", "Crystal Crossbow", "Crystalline Armor", "Steel Boots", "Hammer of Wrath"},
    Yasir       = {"Iron Ore", "Magic Sulphur", "War Crystal", "Cliff Strider Claw"},
    Hanna       = {"Violet Crystal Shard", "Small Topaz", "Brown Crystal Splinter", "Green Crystal Fragment", "Blue Crystal Splinter", "Red Crystal Fragment", "Small Emerald", "Green Crystal Shard", "Small Amethyst", "Cyan Crystal Fragment", "White Pearl", "Blue Crystal Shard", "Black Pearl"}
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