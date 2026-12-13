--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 46                                               --~ {Delete_46.Button} - {Registered.Hotkey}
Automaion_State = false                                                      --~ Automatic Operation and Execution
Flower_ID = 2984                                                     --~ The Flower_ID to Drop (Honey Flower)

--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|  Module  |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Flowers', function(Module)
    if Automaion_State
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
            if Automaion_State == false
                then
                    Active_State = "ON:  Flowers"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Flowers")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Flowers"
                    HudUpdateState()
                    print("OFF:  Flowers")
                    Automaion_State = false
                end
            end
        end
--________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------|
local HUDData = {}
local data = {}
HUDData = data
local colorA = {r=0, g=255, b=0}  --~ Green Color
local colorD = {r=255, g=0, b=0}  --~ Red Color
data.Active_State   = ""
data.DeActive_State = "OFF:  Flowers"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 170, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 170, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------