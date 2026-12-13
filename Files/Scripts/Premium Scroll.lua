--It's change gold to platinum and platinum to crystal when count is 100 --
function useCoins(id)  
    local cont = Container.GetFirst()  

    while (cont:isOpen()) do  
        for spot = 0, cont:ItemCount() do  
            local item = cont:GetItemData(spot)  
            if (item.id == id) then  
                if (item.count >= 1) then
                    cont:UseItem(spot, True)
                    sleep(100)
                    return true
                end
            end  
        end  

        cont = cont:GetNext()  
    end  
     
    return false  
end  

while (true)
    do
    useCoins(14758)
    sleep(500)
end