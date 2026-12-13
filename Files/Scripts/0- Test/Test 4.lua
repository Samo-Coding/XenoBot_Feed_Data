--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 34                                               --~ {PageDown.Button} - {Registered.Hotkey}
Automaion_State = false                                              --~ Automatic Operation and Execution of Module
-------------------------------------|       Smart Advanced Res      |----------------------------------------------------|
Module.New('Smart Advanced Res', function(Module)
    if Automaion_State
        and not Self.isInPz()
        then
        Self.Cast("Exeta Res", 30)
    end
    end)

Module.New ("Smart Advanced Res", function(module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i)

        if Automaion_State
            and creature:isValid()
            and creature:ID() ~= Self.ID()
            and not Self.isInPz()
            then
                if creature:isOnScreen()
                    and creature:isVisible()
                    and creature:isAlive()
                    then
                        if creature:DistanceFromSelf() > 1
                            then
                                Self.Cast ("Exeta Amp Res", 80)

                            elseif creature:DistanceFromSelf() <= 1
                                then
                                    Self.Cast("Exeta Res", 30)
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
                    Active_State = "ON:  Smart Advanced Res"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Smart Advanced Res")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Smart Advanced Res"
                    HudUpdateState()
                    print("OFF:  Smart Advanced Res")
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
data.DeActive_State = "OFF:  Smart Advanced Res"
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 150, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 150, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------
--local name = creature:Name()