--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Anti White Skull      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_White_Skull = true                                              --~ Auto cast Exeta Loot Spell for Looting..
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 34                                               --~ {PageDown_34.Button} - {Registered.Hotkey}
Automaion_State = false                                              --~ Automatic Operation and Execution
-----------------------------------------------| Anti White Skull |-------------------------------------------------------|
Module.New ('Anti White.Skull', function(Module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i) 

        if (creature:isValid() and creature:ID() == Self.ID())
            and Anti_White_Skull
            and Automaion_State
            then

                if (creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isWhiteSkull())
                    then 
                        local name = creature:Name()
                        os.exit()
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
                    Active_State = "ON:  Anti White.Skull"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Anti White.Skull")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Anti White.Skull"
                    HudUpdateState()
                    print("OFF:  Anti White.Skull")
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
data.DeActive_State = "OFF:  Anti White.Skull"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 380, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 380, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------