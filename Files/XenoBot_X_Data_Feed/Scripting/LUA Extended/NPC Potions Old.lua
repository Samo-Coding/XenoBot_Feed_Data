------------> F ~--------------| NPC_Potions     |----------------------|
        elseif Label == "NPC_Potions"
            then
            print ("Buying Potions now, Please wait..")

            Walker.Stop()
            --Walker.Delay (40000)

            local Items_List = {Vials= {"Empty Potion Flask"}}

            if (Self.ItemCount(283) > 0)
                or (Self.ItemCount(284) > 0)
                or (Self.ItemCount(285) > 0)
                then

                Self.SayToNpc ({"hi", "trade"}, 100)

                for i = 1, #Items_List.Vials
                    do
                    wait(150, 200)
                    Self.ShopSellAllItems(283)
                    wait(150, 200)
                    Self.ShopSellAllItems(284)
                    wait(150, 200)
                    Self.ShopSellAllItems(285)
                end
            end

            if     (Self.ItemCount(Mana_ID)   < Buy_Mana)
                or (Self.ItemCount(Health_ID) < Buy_Health)
                then
                Self.SayToNpc ({"hi", "trade"}, 100)
                
                wait(2000)

                while (Self.ItemCount(Mana_ID) < Buy_Mana)
                    do
                    Self.ShopBuyItemsUpTo(Mana_ID, Buy_Mana)

                    wait(500,800)
                end

                while (Self.ItemCount(Health_ID) < Buy_Health)
                    do
                    Self.ShopBuyItemsUpTo(Health_ID, Buy_Health)

                    wait(500,800)
                end

                wait(200, 500)
            end

            Walker.Start()