local trashItems = {3031, 285, 284, 283, 3492}		--Id Of items to use?
local nrItems = 10					                --How much items to throw on the floor?
local keyID = 35						            --ID of the Key e.g. END - 35

--Home = 36
--PGUP = 33
--PGDOWN = 34
--END = 35
--DELETE = 46

-----------
local toggle = false

if not Hotkeys.Register(keyID) then
    print("Could not register key")
end
  
function pressHandler(key, control, shift)
	if (toggle) then
		toggle = false
		print('Anti-Push Off')
	else
		toggle = true
		print('Anti-Push On')
	end
	
end

Hotkeys.AddPressHandler(pressHandler)
registerEventListener(TIMER_TICK, "trash")

function trash()
	if (toggle) then 
		local lastDrop = 0
		local thisDrop = 0
		
		while (lastDrop == thisDrop) do
			thisDrop = math.random(1, #trashItems)
		end
		lastDrop = thisDrop
		if (dropItem(trashItems[thisDrop], math.random(1, 2))) then
			wait(1, 1)
		else 
			wait(1)
		end
		
	end
	wait(1)
end

function dropItem(id, count)
	local cont = Container.GetFirst()
	while (cont:isOpen()) do 
		for spot = 0, cont:ItemCount() do 
			local item = cont:GetItemData(spot)
			if (item.id == id) then 
				cont:MoveItemToGround(spot, Self.Position().x, Self.Position().y, Self.Position().z, count)
				return true
			end
		end
		cont = cont:GetNext()
	end
	return false
end