Module.New("Exercise Checker", function()

	GenericTextMessageProxy.OnReceive("", function(proxy, text)
		if string.find(text, "exercise club")
			then
			Module.Stop ("Exercise")
			print ("Training!")
		end

		if string.find(text, "You stop exercising!")
			then
			print ("Waiting for the 30 seconds!")
			wait(32000)

			Module.Start ("Exercise")
		end
	end)
end)


Module.New("Exercise", function(exercising)

local Exercise_Item_ID = 28554 --~ Club
local Dummies_ID = {28558, 28559, 28560, 28561, 28562, 28563, 28564, 28565}

for y = -1, 1
	do 

	for x = -1, 1
		do

		if table.contains(Dummies_ID, Map.GetTopUseItem(Self.Position().x+x, Self.Position().y+y, Self.Position().z).id)
			then
			Self.UseItemWithGround(Exercise_Item_ID, Self.Position().x+x, Self.Position().y+y, Self.Position().z)
		end
	end
end

	exercising:Delay(2000)

end)

--[[
__________________________________________________________________________________________________________________________|

Exercise items list:
____________________|

Sword: 28552
Axe:   28553
Club:  28554
Bow:   28555
Rod:   28556
Wand:  28557

]]