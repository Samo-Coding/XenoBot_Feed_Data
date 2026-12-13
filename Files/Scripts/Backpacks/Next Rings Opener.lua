Rings_Checker = true
Rings_Backpack_Name = "Red Backpack"

Module.New ('Rings Checker', function(Module)
	Container.New(Rings_Backpack_Name)

	local Rings_Backpack = Container.New(Rings_Backpack_Name)

	if Self.ItemCount(3098) < 1
		and Rings_Checker 
		then
		print("No rings were found, opening next backpack")
		
		Rings_Backpack:UseItem(Rings_Backpack:ItemCount()-1, true)
	end
	Module:Delay (1000)
	end)