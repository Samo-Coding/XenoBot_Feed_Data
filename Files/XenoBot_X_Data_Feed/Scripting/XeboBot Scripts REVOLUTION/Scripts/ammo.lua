    MainBP = "Backpack of Holding" 
    AmmoBP = "Blue Backpack" 
    AmmoID = 16141 -- Ammo ID 15793 for crystalline arrow.     

while (true) do 
	if Self.ItemCount(AmmoID) >= 1 then 
		local MainBp = Container.GetByName(MainBP) 
		local DestinationBp = Container.GetByName(AmmoBP) 
			for spot = 0, MainBp:ItemCount() do 
			local item = MainBp:GetItemData(spot)                
				if (item.id == AmmoID) then 
					MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0) 
					wait(500) 
				break                    
			end 
		end 
	end 
	wait(200)        
end