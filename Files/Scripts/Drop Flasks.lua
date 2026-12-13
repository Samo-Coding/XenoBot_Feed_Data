function dropItem(id, cnt) 
    local cont = Container.GetFirst() 

    while cont:isOpen()
    	do 
    	for spot = 0, cont:ItemCount()
    		do 

    		local item = cont:GetItemData(spot) 

    		if item.id == id and item.count >= cnt
    			then
    			cont:MoveItemToGround(spot, Self.Position().x, Self.Position().y, Self.Position().z) 
    			return true
    		end
    	end
    	cont = cont:GetNext() 
    end
    return false
end
-----------------------------------------------------------------------------------------------------------------------
while true
	do 

	if dropItem(285,50)
		or dropItem(284,50)
		
		then

		wait(1000) --> Waiting a bit of time before trying to drop another.
	else
        wait(2000) --> Wating time for tryning again. No need for randomization since we didn't do anything
    end
end
-----------------------------------------------------------------------------------------------------------------------
