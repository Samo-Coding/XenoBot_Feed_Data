--RING CHECKER
local RingChecker = true
Module.New ('Ring Checker', function(Module)
	Container.New("Demon Backpack")
	local RingBP = Container.New("Demon Backpack")
    if (Self.ItemCount(3093) < 1) and RingChecker then
       print("No Rings")
	   RingBP:UseItem(RingBP:ItemCount()-1, true)
	   wait(1000)
	end
end)