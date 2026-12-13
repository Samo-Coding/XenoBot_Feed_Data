-- - - - - - - -- ~-------------------~ Backpack Opener ~------------|-~__________________________________________________|
Anti_Push = false                                                    --~ Auto Enabled Anti_Push by Default
Hotkey_Enabled = 35                                                  --~ {END.Button} NO.35 {Registered.Hotkey}

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

---------------------------------------------------~ Hotkeys Register ~---------------------------------------------------|
if not Hotkeys.Register(Hotkey_Enabled)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Enabled .. ") is Valid")
end
---------------------------------------------------~ Hotkeys Register Function ~------------------------------------------|
function pressHandler(key, control, shift)
    if Anti_Push
        then
        print ("OFF ..  'Anti_Push'")

        Anti_Push = false

    else
        print ("ON ..  'Anti_Push'")

        Anti_Push = true
    end
end
Hotkeys.AddPressHandler(pressHandler)

-------------------------------------------------------~ Anti Push ~------------------------------------------------------|
function dropItem(id, count)
	local cont = Container.GetFirst()

	while cont:isOpen()
		do
		for spot = 0, cont:ItemCount()
			do

			local item = cont:GetItemData(spot)

			if item.id == id
				and Anti_Push
				then
				cont:MoveItemToGround(spot, Self.Position().x, Self.Position().y, Self.Position().z, count)
				return true
			end
		end
		cont = cont:GetNext()
	end
	return false
end
--------------------------------------------------------------------------------------------------------------------------|
local last = 1
local trash = {3031, 3035, 3492}
--local trash = {3031, 3492, 3035}
--------------------------------------------------------------------------------------------------------------------------|

Module.New ('Anti_Push', function(Module)
	local thisone
	
	while (thisone == last)
		do
		thisone = math.random(1, #trash)
	end

	if (dropItem(trash[thisone], math.random(1, 2)))
		then
	end

	last = thisone

end)