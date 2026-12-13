local Items_List =
{
    Green_Djinn = {"Haunted Blade", "Skull Staff", "Tower Shield", "Giant Sword"},
    Blue_Djinn  = {"Crown Armor", "Boots of Haste", "Mind Stone", "Butcher's Axe", "Blue Robe", "Fire Axe", "Ice Rapier", "Wand of Inferno"},
    Rashid      = {"Mercenary Sword", "Abyss Hammer", "Platinum Amulet", "Death Ring", "Skull Helmet", "Ruby Necklace", "Vile Axe", "Golden Legs", "Steel Boots", "Silver Brooch", "Terra Mantle", "Platinum Amulet", "Magic Plate Armor", "Gold Ring", "Mastermind Shield", "Golden Legs", "Demonrage Sword", "Demon Shield"},
    Yasir       = {"Unholy Bone", "Skeleton Decoration", "Cat's Paw", "Hair of a Banshee", "Petrified Scream", "Demon Horn"},
    Hanna       = {"Small Diamond", "Small Sapphire", "White Pearl", "Black Pearl", "Gold Ingot", "Small Emerald", "Small Amethyst", "Small Topaz", "Small Ruby"}
}
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| Alesar    |-----------------------------|
    if Label == "Alesar"
    	then

    	if Self.ItemCount(Items_List.Green_Djinn[i])
    		then
    		print ("Trading with NPC: Alesar\nPlease wait ..")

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