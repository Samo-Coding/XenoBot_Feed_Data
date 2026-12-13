--[[

Loot Seller:
____________________]]
--____________________________________________[ Index ]________________________________________________________________________________________]]

local Items_List =
{
	Green_Djinn = {"Ancient Shield", "Black Shield", "Bonebreaker", "Dark Armor", "Dark Helmet", "Dragon Hammer", "Dreaded Cleaver", "Earth Knight Axe", "Energy Knight Axe", "Fiery Knight Axe", "Giant Sword", "Haunted Blade", "Icy Knight Axe", "Knight Armor", "Knight Axe", "Knight Legs", "Mystic Turban", "Onyx Flail", "Poison Dagger", "Scimitar", "Serpent Sword", "Skull Staff", "Strange Helmet", "Titan Axe", "Tower Shield", "Vampire Shield", "Warrior Helmet", "Hailstorm Rod", "Moonlight Rod", "Mysterious Fetish", "Necrotic Rod", "Northwind Rod", "Snakebite Rod", "Springsprout Rod", "Strange Talisman", "Terra Rod", "Underworld Rod"},
    Blue_Djinn  = {"Magic Light Wand", "Orb", "Wand of Cosmic Energy", "Stealth Ring", "Wand of Decay", "Wand of Draconia", "Wand of Dragonbreath", "Wand of Inferno", "Wand of Starstorm", "Wand of Voodoo", "Wand of Vortex", "Angelic Axe", "Blue Robe", "Bonelord Shield", "Boots of Haste", "Broadsword", "Butcher's Axe", "Crown Armor", "Crown Helmet", "Crown Legs", "Crown Shield", "Crusader Helmet", "Dragon Lance", "Dragon Shield", "Earth Spike Sword", "Earth War Hammer", "Energy Spike Sword", "Energy War Hammer", "Fiery Spike Sword", "Fiery War Hammer", "Fire Axe", "Fire Sword", "Glorious Axe", "Guardian Shield", "Ice Rapier", "Icy Spike Sword", "Icy War Hammer", "Noble Armor", "Obsidian Lance", "Queen's Sceptre", "Royal Helmet", "Shadow Sceptre", "Spike Sword", "Thaian Sword", "War Hammer"},
    Rashid      = {"Abyss Hammer", "Amber Staff", "Ancient Amulet", "Assassin Dagger", "Bandana", "Beastslayer Axe", "Beetle Necklace", "Berserker", "Blacksteel Sword", "Blessed Sceptre", "Bone Shield", "Bonelord Helmet", "Buckle", "Brutetamer's Staff", "Castle Shield", "Chaos Mace", "Coconut Shoes", "Composite Hornbow", "Cranial Basher", "Crocodile Boots", "Crystal Mace", "Crystal Necklace", "Crystal Ring", "Crystal Sword", "Crystalline Armor", "Daramanian Mace", "Daramanian Waraxe", "Dark Shield", "Death Ring", "Demon Shield", "Demonbone Amulet", "Demonrage Sword", "Devil Helmet", "Diamond Sceptre", "Doll", "Dragon Scale Mail", "Dragon Slayer", "Dragonbone Staff", "Dreaded Cleaver", "Earth Cranial Basher", "Earth Dragon Slayer", "Earth Heroic Axe", "Earth Mystic Blade", "Earth Relic Sword", "Earth War Axe", "Elvish Bow", "Emerald Bangle", "Energy Cranial Basher", "Energy Dragon Slayer", "Energy Heroic Axe", "Energy Mystic Blade", "Energy Relic Sword", "Energy War Axe", "Epee", "Fiery Cranial Basher", "Fiery Dragon Slayer", "Fiery Heroic Axe", "Fiery Mystic Blade", "Fiery Relic Sword", "Fiery War Axe", "Flower Dress", "Flower Wreath", "Fur Boots", "Furry Club", "Glacier Amulet", "Glacier Kilt", "Glacier Mask", "Glacier Robe", "Glacier Shoes", "Gold Ring", "Golden Armor", "Golden Legs", "Guardian Halberd", "Hammer of Wrath", "Heavy Mace", "Heavy Machete", "Heavy Trident", "Heroic Axe", "Helmet of the Lost", "Hibiscus Dress", "Icy Cranial Basher", "Icy Dragon Slayer", "Icy Heroic Axe", "Icy Mystic Blade", "Icy Relic Sword", "Icy War Axe", "Jade Hammer", "Krimhorn Helmet", "Leaf Legs", "Leopard Armor", "Leviathan's Amulet", "Light Shovel", "Lightning Boots", "Lightning Headband", "Lightning Legs", "Lightning Pendant", "Lightning Robe", "Lunar Staff", "Magic Plate Armor", "Magma Amulet", "Magma Boots", "Magma Coat", "Magma Legs", "Magma Monocle", "Mammoth Fur Cape", "Mammoth Fur Shorts", "Mammoth Whopper", "Mastermind Shield", "Medusa Shield", "Mercenary Sword", "Mystic Blade", "Naginata", "Nightmare Blade", "Noble Axe", "Norse Shield", "Orcish Maul", "Paladin Armor", "Pair of Iron Fists", "Pirate Boots", "Pirate Hat", "Pirate Knee Breeches", "Pirate Shirt", "Pirate Voodoo Doll", "Platinum Amulet", "Ragnir Helmet", "Relic Sword", "Ring of the Sky", "Ruby Necklace", "Ruthless Axe", "Sacred Tree Amulet", "Sapphire Hammer", "Scarab Amulet", "Scarab Shield", "Shockwave Amulet", "Silver Brooch", "Silver Dagger", "Skull Helmet", "Skullcracker Armor", "Spiked Squelcher", "Steel Boots", "Swamplair Armor", "Taurus Mace", "Terra Amulet", "Terra Boots", "Terra Hood", "Terra Legs", "Terra Mantle", "The Justice Seeker", "Tortoise Shield", "Vile Axe", "Voodoo Doll", "War Axe", "War Horn", "Witch Hat", "Wyvern Fang"},
    Esrik       = {"Sai"},
    Yasir       = {},
    Odemara     = {"Ancient Coin", "Black Pearl", "Blue Crystal Shard", "Blue Crystal Splinter", "Brown Crystal Splinter", "Coral Brooch", "Crunor Idol", "Cyan Crystal Fragment", "Dragon Figurine", "Gemmed Figurine", "Giant Emerald", "Giant Ruby", "Giant Sapphire", "Giant Shimmering Pearl (Brown)", "Giant Shimmering Pearl (Green)", "Gold Ingot", "Gold Nugget", "Green Crystal Fragment", "Green Crystal Shard", "Green Crystal Splinter", "Onyx Chip", "Opal", "Ornate Locket", "Prismatic Quartz", "Rainbow Quartz", "Red Crystal Fragment", "Small Amethyst", "Small Diamond", "Small Emerald", "Small Enchanted Amethyst", "Small Enchanted Emerald", "Small Enchanted Ruby", "Small Enchanted Sapphire", "Small Ruby", "Small Sapphire", "Small Topaz", "Tiger Eye", "Unicorn Figurine", "Violet Crystal Shard", "Wedding Ring", "White Pearl"},
    Alexander   = {"Spellbook of Mind Control", "Spellbook of Warding", "Spellbook of Lost Souls", "Spellbook of Enlightenment", "Mind Stone", "Life Crystal", "Crystal Ball"}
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
------------> F ~--------------| Esrik     |-----------------------------|
        elseif Label == "Esrik"
        	then

        	if Self.ItemCount(Items_List.Esrik[i])
        		then
        		print ("Trading with NPC: Esrik\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Esrik
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Esrik[i])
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
------------> F ~--------------| Odemara   |-----------------------------|
        elseif Label == "Odemara"
        	then

        	if Self.ItemCount(Items_List.Odemara[i])
        		then
        		print ("Trading with NPC: Odemara\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Odemara
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Odemara[i])
        		end
        	end

        	Walker.Start()
------------> F ~--------------| Alexander |-----------------------------|
        elseif Label == "Alexander"
        	then

        	if Self.ItemCount(Items_List.Alexander[i])
        		then
        		print ("Trading with NPC: Alexander\nPlease wait ..")

        		Walker.Stop()

        		Self.SayToNpc ({"Hi", "Trade"}, 65)

        		wait (Self.Ping() + 40, Self.Ping() + 70)

        		for i = 1, #Items_List.Alexander
        			do
        			wait(150, 200)

        			Self.ShopSellAllItems(Items_List.Alexander[i])
        		end
        	end

        	Walker.Start()
        end
    end


--[[
______________________________________________________________|
Modification Date :
__________________|

XenoBot DataBase Scripting..

Editied on:
-----------
Sunday, April 4, 2021 6:30 PM

Version_Code: 10.5 Parallel_ADVANCED Modulation.


______________________________________________________________|
Personal Contacts :
__________________|

Facebook : /Hassan.El3tar
Twitter  : /HassanEl3tar
Instagram: /Hassan.El3tar
Google+  : +HassanEl3tar
Linkedin : /in/HassanEl3tar

WhatsApp : +2001092072254

Yahoo    : Hassan.El3tar@yahoo.com
Gmail    : Hassan.Al3tar@Gmail.com
OutLook  : Hassan.El3tar@OutLook.com


__________________________________________________________________________________________________________________________|
Created.By :  Samoxx
_____________________:\>

© 2016-2018 Hassan El3tar (Samoxx), ALL RIGHTS RESERVED,
            FOR PERSONAL USE ONLY, NO OTHER PERMISSIONS GRANTED.

--]]