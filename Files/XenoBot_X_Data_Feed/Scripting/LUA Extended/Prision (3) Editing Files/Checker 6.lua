Module.New ('Timer CH_6',     function(Module)
            if Self.ItemCount (Mana_ID)   < (Leave_Mana)
                then
                print ("Low Potions, Going back to buy Potions")
                loadSettings ("Targeting If Stuck", "Targeting")
                Targeting.Start()
                Looter.Stop()
                Module.Stop ('Haster')
                Module.Start ('Runner')
                gotoLabel ("Leaving_6")

                    elseif Self.ItemCount (Ammo1_ID) < (Leave_Ammo1)
                        or Self.ItemCount (Ammo2_ID) < (Leave_Ammo2)
                        then
                        print ("Low Ammunition\nGoing back to buy Ammunition")
                        loadSettings ("Targeting If Stuck", "Targeting")
                        Targeting.Start()
                        Looter.Stop()
                        Module.Stop ('Haster')
                        Module.Start ('Runner')
                        gotoLabel ("Leaving_6")

                        elseif Self.Stamina() < (Leave_Stamina)
                            then
                            print ("Low Stamina, Going back to Log out")
                            loadSettings ("Targeting If Stuck", "Targeting")
                            Targeting.Start()
                            Looter.Stop()
                            Module.Stop ('Haster')
                            Module.Start ('Runner')
                            gotoLabel ("Leaving_6")

                            elseif Self.Cap() < (Leave_Capacity)
                                then
                                print ("Low Capacity, Going back to Leave")
                                loadSettings ("Targeting If Stuck", "Targeting")
                                Targeting.Start()
                                Looter.Stop()
                                Module.Stop ('Haster')
                                Module.Start ('Runner')
                                gotoLabel ("Leaving_6")
                            else
                                print ("Timer CH_6\nSufficient Modules, Continue Hunting ..")
                                Module:Delay (30000) --~ Dealy, Elasticity (30 Seconds)
                            end
end, false)