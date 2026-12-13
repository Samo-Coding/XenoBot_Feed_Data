local Items_List =
{
    Johny = {"Small Diamond", "Tower Shield", "Lizard Leather", "Lizard Scale", "Spiked Iron Ball", "Scale of Corruption", "Cursed Shoulder Spikes", "Corrupted Flag"},
    Esrik = {"Zaoan Legs", "Zaoan Armor", "Zaoan Shoes"}
}
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_______________________________________________________________________--
------------> F ~--------------| Johny     |-----------------------------|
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
        end
end
