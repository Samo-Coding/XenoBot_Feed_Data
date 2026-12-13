--[[

Loot Seller:
____________________]]
--____________________________________________[ Index ]________________________________________________________________________________________]]

local Items_List =
{
    Trader  = {"Strand of Medusa Hair", "Small Emerald", "Small Sapphire", "Winged Tail", "Snake Skin", "Hydra Head", "Hardened Bone", "Terra Legs", "Terra Mantle", "Royal Helmet", "Boots of Haste", "Spellbook of Mind Control", "Medusa Shield", "Terra Amulet", "Sacred Tree Amulet", "Tower Shield", "Crown Armor", "Swamplair Armor", "Mercenary Sword", "Warrior Helmet"},
}

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~______________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| Trader    |-----------------------------|
    if Label == "Trader"
    	then

    	if Self.ItemCount(Items_List.Trader[i])
    		then
    		print ("Trading with NPC: Trader\nPlease wait ..")

    		Walker.Stop()

    		Self.SayToNpc ({"Hi", "Trade"}, 65)

    		wait (Self.Ping() + 40, Self.Ping() + 70)

    		for i = 1, #Items_List.Trader
    			do
    			wait(150, 200)

    			Self.ShopSellAllItems(Items_List.Trader[i])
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
Sunday, November 24, 2019 8:00 AM

Version_Code: 8.1 Parallel_ADVANCED Modulation.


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