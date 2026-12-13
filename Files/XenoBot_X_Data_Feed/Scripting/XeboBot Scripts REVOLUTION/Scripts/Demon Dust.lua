while (true) do 
    if (Self.ItemCount(5942) >= 1 and Self.TargetID() == 0) then 
        for x = -7, 7, 1 do 
                for y = -5, 5, 1 do 
                local item = Map.GetTopUseItem(Self.Position().x + x, Self.Position().y + y,  

Self.Position().z) 
                if (item.id == 4097) then 
                    delayWalker(1000) 
                    Self.UseItemWithGround(5942, Self.Position().x + x, Self.Position().y + y,  

Self.Position().z) 
                    wait(300,1000) 
                end 
            end 
        end 
    end 
    wait(400) 
end  