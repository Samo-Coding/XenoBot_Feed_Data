local ManaBP = "Blue Backpack"
local AmmoBP = "Red Backpack"
local ManaID = 237
local AmmoID = 15793

					
    --!!!!!!!!!!!!!!!!!!!!!!!
    --!!!DO NOT EDIT BELOW!!!
    --!!!!!!!!!!!!!!!!!!!!!!!

function DoTheManaDance()
 	if Self.ItemCount(ManaID) >= 1 then
				local MainBp = Container.GetFirst()
				local DestinationBp = Container.GetByName(ManaBP)
				for spot = 0, MainBp:ItemCount() do
					local item = MainBp:GetItemData(spot) 				
						if (item.id == ManaID) then
						MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
						wait(200)
						break					
						end
				end	
	end
end

function AmmoDance()
 	if Self.ItemCount(AmmoID) >= 1 then
				local MainBp = Container.GetFirst()
				local DestinationBp = Container.GetByName(AmmoBP)
				for spot = 0, MainBp:ItemCount() do
					local item = MainBp:GetItemData(spot) 				
						if (item.id == AmmoID) then
						MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
						wait(200)
						break					
						end
				end	
	end
end

while (true) do
	DoTheManaDance()
	AmmoDance()
	wait(200)
end
