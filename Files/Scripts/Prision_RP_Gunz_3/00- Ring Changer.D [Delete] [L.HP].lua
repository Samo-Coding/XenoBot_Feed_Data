--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|       Fixed Local Inputs       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
local Creature   = Creature.GetByID(Self.ID())                       --~ Fixed Local Input, Not to Edit or Change
local HP_Percent = (Self.Health() / Self.MaxHealth()) * 100          --~ Fixed Local Input, Not to Edit or Change

--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|           Control              |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 46                                               --~ {Delete.Button_NO.46} - {Registered.Hotkey}
--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|              Rings             |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Normal_R_ID = 3097                                                   --~ Dwarven Ring (Unequipped)
-- - - - - - - - - -- ~--------------------: Special.Rings :---------|-~__________________________________________________|
Automaion_State = true                                               --~ Equip Energy Ring if HP% <= {HP_Equip}
-- - - - - - - - ~--------: Percent_Edge:----------------------------|-~__________________________________________________|
HP_Equip  = 50                                                       --~ HP% Percent to Equip Energy Ring
HP_Dequip = 60                                                       --~ HP% Percent to Unequip Energy Ring
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Without setting {Energy_Ring_HP [Safer, Dequiper]} limits numbers, BOTH {Special_Rings} module won't be performed.
--NOTE: Even if you won't use {Energy_Ring}, you'll also have to set the HP {Percent_Edge} of rings, for {Dwarven_Ring}.
--NOTE: Don't let any those above IDs are empty, you if you don't have a specific item, just put NINEs -> 99999 (Infinity).
--NOTE: Remove its module if you won't use rings.
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|

-----------------------------------------------| Runner      |------------------------------------------------------------|
Module.New ('Ring Changer',    function(Module)
    if Automaion_State
        and Creature:HealthPercent() <= HP_Equip
        and Self.ItemCount (3051) > 0 --~ Energy Ring
        and Self.Ring().id ~= 3088    --~ Equiped Energy Ring
        then
        Self.Equip (3051, "ring")     --~ Energy Ring

    elseif Automaion_State
        and Creature:HealthPercent() >= HP_Dequip
        and Self.ItemCount (Normal_R_ID) > 0
        and Self.Ring().id ~= 3099
        then
        Self.Equip (Normal_R_ID, "ring")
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
                    Active_State = "ON:  Ring Changer.D [L.HP]"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Ring Changer.D [L.HP]")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Ring Changer.D [L.HP]"
                    HudUpdateState()
                    print("OFF:  Ring Changer.D [L.HP]")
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
data.Active_State   = "ON:  Ring Changer.D [L.HP]"
data.DeActive_State = ""
-------------------------------------------------------------------------------------------------------------------------
data.Active   = HUD.CreateTextDisplay(10, 360, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 360, data.DeActive_State, colorD.r, colorD.g, colorD.b)
-------------------------------------------------------------------------------------------------------------------------
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
-------------------------------------------------------------------------------------------------------------------------