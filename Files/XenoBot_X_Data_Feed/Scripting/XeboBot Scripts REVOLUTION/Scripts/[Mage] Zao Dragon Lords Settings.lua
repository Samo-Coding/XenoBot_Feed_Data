local ManaBP = "Blue Backpack"
local SDID = 3155

     
print([[
Name: Master Sorcerer Settings
Description: So we heard you like to PG.
Compiled By Xiaospike & Joshwa534
Version: 1.0.1 (updated 01/12/2012)]])
wait(5000)
     

-----------------------------------------------------
-----------------------------------------------------
---DO NOT EDIT IF YOU DON'T KNOW WHAT YOU'RE DOING---
-----------------------------------------------------
-----------------------------------------------------

function SDDance()
 	if Self.ItemCount(SDID) >= 1 then
				local MainBp = Container.GetFirst()
				local DestinationBp = Container.GetByName(ManaBP)
				for spot = 0, MainBp:ItemCount() do
					local item = MainBp:GetItemData(spot) 				
						if (item.id == SDID) then
						MainBp:MoveItemToContainer(spot, DestinationBp:Index(), 0)
						wait(200)
						break					
						end
				end	
	end
end
	
while (true) do
	SDDance()
	wait(2000)
end