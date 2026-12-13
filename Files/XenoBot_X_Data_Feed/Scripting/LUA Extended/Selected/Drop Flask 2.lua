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

	local c = Container.GetByName("Blue Backpack")

	local vials = 1

	

   if(c:CountItemsOfID(283) >= vials) then

      dropItem(283)

end

   wait(700,1200)

end