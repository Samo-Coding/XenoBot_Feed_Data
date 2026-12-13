--It's change gold to platinum and platinum to crystal when count is 100 --
function useCoins(id)  
    local cont = Container.GetFirst()  
    while (cont:isOpen()) do  
        for spot = 0, cont:ItemCount() do  
            local item = cont:GetItemData(spot)  
            if (item.id == id) then  
                if (item.count == 100) then
                    cont:UseItem(spot, True)
                    return true
                end
            end  
        end  

        cont = cont:GetNext()  
    end  
     
    return false  
end  
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 190, "ON: Gold Changer", 0,255,0)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Gold Changer")
end)
-----------------------------------------------------| Modules              |---------------------------------------------|
while (true) do
    useCoins(3031)--gold
    useCoins(3035)--platinum
    useCoins(3043)--crystal
end
