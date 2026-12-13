--[[

Loot Seller:
____________________]]
--____________________________________________[ Index ]________________________________________________________________________________________]]

local Items_List =
{
	Green_Djinn = {"Ancient Shield", "Black Shield", "Bonebreaker", "Dark Armor", "Dark Helmet", "Dragon Hammer", "Dreaded Cleaver", "Earth Knight Axe", "Energy Knight Axe", "Fiery Knight Axe", "Giant Sword", "Haunted Blade", "Icy Knight Axe", "Knight Armor", "Knight Axe", "Knight Legs", "Mystic Turban", "Onyx Flail", "Poison Dagger", "Scimitar", "Serpent Sword", "Skull Staff", "Strange Helmet", "Titan Axe", "Tower Shield", "Vampire Shield", "Warrior Helmet", "Hailstorm Rod", "Moonlight Rod", "Mysterious Fetish", "Necrotic Rod", "Northwind Rod", "Snakebite Rod", "Springsprout Rod", "Strange Talisman", "Terra Rod", "Underworld Rod"},
    Blue_Djinn  = {"Magic Light Wand", "Orb", "Wand of Cosmic Energy", "Stealth Ring", "Wand of Decay", "Wand of Draconia", "Wand of Dragonbreath", "Wand of Inferno", "Wand of Starstorm", "Wand of Voodoo", "Wand of Vortex", "Angelic Axe", "Blue Robe", "Bonelord Shield", "Boots of Haste", "Broadsword", "Butcher's Axe", "Crown Armor", "Crown Helmet", "Crown Legs", "Crown Shield", "Crusader Helmet", "Dragon Lance", "Dragon Shield", "Earth Spike Sword", "Earth War Hammer", "Energy Spike Sword", "Energy War Hammer", "Fiery Spike Sword", "Fiery War Hammer", "Fire Axe", "Fire Sword", "Glorious Axe", "Guardian Shield", "Ice Rapier", "Icy Spike Sword", "Icy War Hammer", "Noble Armor", "Obsidian Lance", "Queen's Sceptre", "Royal Helmet", "Shadow Sceptre", "Spike Sword", "Thaian Sword", "War Hammer"},
    Rashid      = {"Demonbone Amulet", "Spiked Squelcher", "Golden Armor", "War Axe", "Mastermind Shield", "Heavy Mace", "Rift Shield", "Magic Plate Armor", "Magma Boots", "Rift Crossbow", "Rift Lance", "Magma Legs", "Rift Bow", "Skull Helmet", "War Axe", "Mastermind Shield", "Heavy Mace", "Rift Shield", "Magma Boots", "Rift Crossbow", "Rift Lance", "Magma Legs", "Rift Bow", "Skull Helmet", "Nightmare Blade", "Steel Boots", "Abyss Hammer", "Demon Shield", "Vile Axe", "Ice Rapier", "Golden Legs", "Platinum Amulet", "Demonrage Sword", "Ruthless Axe", "Magma Monocle", "Amber Staff", "Magma Coat", "Death Ring", "Assassin Dagger", "Hammer of Wrath", "Skullcracker Armor", "Gold Ring"},
    Ishina      = {"Gold Ingot", "Small Amethyst", "Small Topaz", "Small Ruby", "Small Diamond", "Small Emerald"}
}

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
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
------------> F ~--------------| Yaman     |-----------------------------|
        elseif Label == "Yaman"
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
------------> F ~--------------| Ishina    |-----------------------------|
        elseif Label == "Ishina"
        	then

        	if Self.ItemCount(Items_List.Ishina[i])
        		then
        		print ("Trading with NPC: Ishina\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Ishina
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Ishina[i])
        		end
        	end

        	Walker.Start()
        end
    end
