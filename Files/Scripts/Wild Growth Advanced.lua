--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|  Position Spots_ID Index List  |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
X_1, Y_1, Z_1 = 32637, 32578, 12
X_2, Y_2, Z_2 = 32637, 32579, 12
X_3, Y_3, Z_3 = 32637, 32580, 12
X_4, Y_4, Z_4 = 00000, 00000, 0
X_5, Y_5, Z_5 = 00000, 00000, 0
X_6, Y_6, Z_6 = 00000, 00000, 0
X_7, Y_7, Z_7 = 00000, 00000, 0
X_8, Y_8, Z_8 = 00000, 00000, 0
X_9, Y_9, Z_9 = 00000, 00000, 0
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 33                                               --~ {PageUp_33.Button} - {Registered.Hotkey}
------------------------------------|          Performenance         |----------------------------------------------------
Automaion_State = false                                              --~ Automatic Operation and Execution of Module
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Rune_ID Index        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Rune_ID = 3156                                                       --~ Wild Growth Rune_ID
Item_Map_ID = {2130}                                                 --~ The Item_Map_ID, Wild Growth & Magic Wall
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Function (Do NOT EDIT BELOW) |.*.*.*.*.*.*.*.*..*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ("Wild Growth", function(Module)
    for index, container in Container.iContainers()
    do
        for slot, item in container:iItems()
        do
            if (item.id == Rune_ID)
                then
                    if Automaion_State
                        then
                            if not table.contains(Item_Map_ID, Map.GetTopUseItem(X_1, Y_1, Z_1).id)
                                then
                                    local status = container:UseItemWithGround(slot, X_1, Y_1, Z_1)

                                    elseif not table.contains(Item_Map_ID, Map.GetTopUseItem(X_2, Y_2, Z_2).id)
                                    then
                                        local status = container:UseItemWithGround(slot, X_2, Y_2, Z_2)

                                        elseif not table.contains(Item_Map_ID, Map.GetTopUseItem(X_3, Y_3, Z_3).id)
                                    then
                                        local status = container:UseItemWithGround(slot, X_3, Y_3, Z_3)

                                        elseif not table.contains(Item_Map_ID, Map.GetTopUseItem(X_4, Y_4, Z_4).id)
                                    then
                                        local status = container:UseItemWithGround(slot, X_4, Y_4, Z_4)

                                        elseif not table.contains(Item_Map_ID, Map.GetTopUseItem(X_5, Y_5, Z_5).id)
                                    then
                                        local status = container:UseItemWithGround(slot, X_5, Y_5, Z_5)

                                        elseif not table.contains(Item_Map_ID, Map.GetTopUseItem(X_6, Y_6, Z_6).id)
                                    then
                                        local status = container:UseItemWithGround(slot, X_6, Y_6, Z_6)

                                        elseif not table.contains(Item_Map_ID, Map.GetTopUseItem(X_7, Y_7, Z_7).id)
                                    then
                                        local status = container:UseItemWithGround(slot, X_7, Y_7, Z_7)

                                        elseif not table.contains(Item_Map_ID, Map.GetTopUseItem(X_8, Y_8, Z_8).id)
                                    then
                                        local status = container:UseItemWithGround(slot, X_8, Y_8, Z_8)

                                        elseif not table.contains(Item_Map_ID, Map.GetTopUseItem(X_9, Y_9, Z_9).id)
                                    then
                                        local status = container:UseItemWithGround(slot, X_9, Y_9, Z_9)
                                    end
                                end
                            end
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
                    Active_State = "ON:  Wild Growth"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Wild Growth")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Wild Growth"
                    HudUpdateState()
                    print("OFF:  Wild Growth")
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
data.DeActive_State = "OFF:  Wild Growth"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 350, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 350, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------