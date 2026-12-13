--Drop on the ground empy flask when you have 50 or more --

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

--------------------------------------------------------------------------------------------------------------------------------
while true
    do 
    if dropItem(3318, 1) --~   (Item, Item Count)
        then
        wait(1500)
    else
        wait(2000)
    end
end
