function dropItem(id) 

local cont = Container.GetFirst()



while (cont:isOpen()) do 

	for spot = 0, cont:ItemCount() do 

			local item = cont:GetItemData(spot) 

	if (item.id == id) then 

			cont:MoveItemToGround(spot, Self.Position().x, Self.Position().y, Self.Position().z) 

		return true 

	end 

end 



cont = cont:GetNext() 

end 



return false 

end 





while(true) do

	local c = Container.GetByName("Backpack of Holding")

	local vials = 1

	

   if(c:CountItemsOfID(284) >= vials) then

      dropItem(284)

end

   wait(700,1200)

end