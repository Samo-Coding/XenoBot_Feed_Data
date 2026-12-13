--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 46                                               --~ {Delete_46.Button} {Registered.Hotkey}
Flowers = false                                                      --~ Automatic Operation and Execution
Flower_ID = 2984                                                     --~ The Flower_ID to Drop (Honey Flower)

--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Function |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Flowers', function(Module)
    if Flowers
        then
--------------------------------------------------------------------------------------------------------------------------|
        if Map.IsTileWalkable(Self.Position().x+1, Self.Position().y-1, Self.Position().z) --~ Flower: North-East
            then
            Self.DropItem(Self.Position().x+1, Self.Position().y-1, Self.Position().z, Flower_ID, 0.99)
--------------------------------------------------------------------------------------------------------------------------|
        elseif Map.IsTileWalkable(Self.Position().x+1, Self.Position().y, Self.Position().z) --~ Flower: East
            then
        Self.DropItem(Self.Position().x+1, Self.Position().y, Self.Position().z, Flower_ID, 0.99)
--------------------------------------------------------------------------------------------------------------------------|
        elseif Map.IsTileWalkable(Self.Position().x+1, Self.Position().y+1, Self.Position().z) --~ Flower: South-East
            then
            Self.DropItem(Self.Position().x+1, Self.Position().y+1, Self.Position().z, Flower_ID, 0.99)
--------------------------------------------------------------------------------------------------------------------------|
        elseif Map.IsTileWalkable(Self.Position().x,   Self.Position().y+1, Self.Position().z) --~ Flower: South
            then
            Self.DropItem(Self.Position().x,   Self.Position().y+1, Self.Position().z, Flower_ID, 0.99)
--------------------------------------------------------------------------------------------------------------------------|
        elseif Map.IsTileWalkable(Self.Position().x-1, Self.Position().y+1, Self.Position().z) --~ Flower: South-West
            then
            Self.DropItem(Self.Position().x-1, Self.Position().y+1, Self.Position().z, Flower_ID, 0.99)
--------------------------------------------------------------------------------------------------------------------------|
        elseif Map.IsTileWalkable(Self.Position().x-1, Self.Position().y, Self.Position().z) --~ Flower: West
            then
            Self.DropItem(Self.Position().x-1, Self.Position().y, Self.Position().z, Flower_ID, 0.99)
--------------------------------------------------------------------------------------------------------------------------|
        elseif Map.IsTileWalkable(Self.Position().x-1, Self.Position().y-1, Self.Position().z) --~ Flower: North-West
            then
            Self.DropItem(Self.Position().x-1, Self.Position().y-1, Self.Position().z, Flower_ID, 0.99)
--------------------------------------------------------------------------------------------------------------------------|
        elseif Map.IsTileWalkable(Self.Position().x,   Self.Position().y-1, Self.Position().z) --~ Flower: North
            then
            Self.DropItem(Self.Position().x,   Self.Position().y-1, Self.Position().z, Flower_ID, 0.99)
        end
    end
end)
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| Hotkeys Register     |---------------------------------------------|
if not Hotkeys.Register(Hotkey_Controller)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Controller .. ") is Valid")
end
--________________________________________________________________________________________________________________________|
-----------------------------------------------------|    Press Handler     |---------------------------------------------|
function pressHandler(key, control, shift)
    if key == Hotkey_Controller
        then

        if Flowers
            then
            print ("OFF ..  'Flowers'")
            Flowers = false
        else
            print ("ON  ..  'Flowers'")
            Flowers = true
        end
    end
end
--________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------| 