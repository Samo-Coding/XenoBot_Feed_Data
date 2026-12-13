--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Control       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 46                                     --~ {Delete_46.Button} - {Registered.Hotkey}
Automaion_State = false                                    --~ Operated automatically {Performence, Action and Ecxecution}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Anti Red-Skull         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_Red_Skull = true                                                --~ Perform {Anti_Red_Skull} System
-----------------------------------------------| A.Red-Skull |------------------------------------------------------------|
Module.New ('Anti Red-Skull', function(Module)
    GenericTextMessageProxy.OnReceive("", function(proxy, message)
        if Anti_Red_Skull
            and Automaion_State
            and (string.find(string.lower(message), "not justified"))
            then
                os.exit()
            end
        end)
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
                    Active_State = "ON:   Anti Red.Skull"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Anti Red.Skull")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Anti Red.Skull"
                    HudUpdateState()
                    print("OFF:  Anti Red.Skull")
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
data.DeActive_State = "OFF:  Anti Red.Skull"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 170, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 170, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------