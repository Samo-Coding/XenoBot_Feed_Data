--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Options       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Sio_Health_Percent = 80                                    --~ Health Percent Amount.
local White_List = {""}                                    --~ Put your fixed friends list above
-- - - - - - - - - -- ~-------------: Ranges :-------------|-~______________________________________________________________|
local Players_List = {}                                    --~ Fixed Local Input, Not to Edit or Change.
local Various = Self.GetSpectators(false)                  --~ Fixed Local Input, Not to Edit or Change.
Players_List[#Players_List + 1] = { Fixed_Name = ""}       --~ Put the friend name that you used to play with him Between "".
--__________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Control       |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
-- - - - - - - - - -- ~-------------: Settings :-----------|-~______________________________________________________________|
Hotkey_Controller = 34                                     --~ {PageDown_34.Button} - {Registered.Hotkey}.
Automaion_State = false                                    --~ Operated automatically {Performence, Action and Ecxecution}.
--__________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Functions & Modules |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--__________________________________________________________________________________________________________________________|
----------------------------------| Smart Advanced Sio [1] |----------------------------------------------------------------|
Module.New ('Smart Advanced Sio [1]', function(Module)
    for k,v in ipairs(Players_List)
    do
        local Player = Creature(v.Fixed_Name)

        if Automaion_State
            and Player:isOnScreen(false) --~ Mode: Multi Floor is off (Fixed)
            and Player:HealthPercent() <= Sio_Health_Percent
            and Self.CanCastSpell("Exura Sio \"" .. Self.Name(), 120)
            and Self.Mana() >= 120
            and Self.Level() >= 18
            then
                Self.Cast("Exura Sio \"" .. v.Fixed_Name, 120)
            end
        end
    end)
--__________________________________________________________________________________________________________________________|
----------------------------------| Smart Advanced Sio [2] |----------------------------------------------------------------|
Module.New ('Smart Advanced Sio [2]', function(Module)
    for i = 1, #Various
    do
        if Automaion_State
            and Various[i]:isPlayer()
            then
                Player_Name = Various[i]:Name()
                Position = Various[i]:Position()

                if Various[i]:isWarAlly()
                    or Various[i]:isPartyMember()
                    or table.find(White_List, Player_Name, false)
                    then
                        if Various[i]:HealthPercent() <= Sio_Health_Percent
                            and (Self.DistanceFromPosition(Position.x, Position.y, Position.z) <= 7)
                            and (Self.Position().z == Position.z)
                            and Self.CanCastSpell("Exura Sio \"" .. Self.Name(), 120)
                            and Self.Mana() >= 120
                            and Self.Level() >= 18
                            then
                                Self.Cast("Exura Sio \""..Player_Name, 120)
                            end
                        end
                    end
                end
            end, false)
--__________________________________________________________________________________________________________________________|
function onSpeak(channel, message)

    channel:SendYellowMessage(Self.Name(), message)

    if     (message == "on") -- Small
        or (message == "On") -- Begnning
        or (message == "ON") -- Capital
        or (message == "1") -- #Number
        then
            print ("ON: (Party) and (WarAlly) Sio has been started")
            Module.Start ('Smart Advanced Sio [2]')
            channel:SendOrangeMessage("ON: (Party) and (WarAlly) sio")

    elseif (message == "off") -- Small
        or (message == "Off") -- Begnning
        or (message == "OFF") -- Capital
        or (message == "0")   -- #Number
        then
            print ("OFF: (Party) and (WarAlly) Sio has been stopped")
            Module.Stop ('Smart Advanced Sio [2]')
            channel:SendOrangeMessage("OF: (Party) and (WarAlly) sio")
        else
            Players_List[#Players_List + 1] = { Fixed_Name = message}
            print ("Added [ " .. message .. " ] to the healing list.")
            channel:SendOrangeMessage("Sio Channel", "Added [ " .. message .. " ] to the healing list.")
        end
    end
 --__________________________________________________________________________________________________________________________| 
function onClose(channel)
    print('Sio channel has been Re-Opened')
    local chat = Channel("Sio Channel", onSpeak, onClose)
end
 --__________________________________________________________________________________________________________________________| 
Sio_Channel = Channel.Open('Sio Channel', onSpeak, onClose)
function ProcessDebugMessage(speaker, message)
    Sio_Channel:SendOrangeMessage(speaker, message)
end

ProcessDebugMessage('Sio Channel', 'Instructions and Available commands:\n'..
                                                '[control]: {PageDown} - System.Hotkey\n'..
                                                '[on] or [1]: Turn on (Party + WarAlly) System Modulation\n'..
                                                '[off] or [0]: Turn off (Party + WarAlly) System Modulation\n'..
                                                'Players: Put your friend name one by one by typing a player name directly inside the (Sio Channel)')
--__________________________________________________________________________________________________________________________|
------------------------------------| Hotkeys Register     |-----------------------------------------------------------------
if not Hotkeys.Register(Hotkey_Controller)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Controller .. ") is Valid")
end
--__________________________________________________________________________________________________________________________|
------------------------------------|    Press Handler     |----------------------------------------------------------------|
function pressHandler(key, control, shift)
    if key == Hotkey_Controller
        then
            if Automaion_State == false
                then
                    Active_State = "ON:  Smart Advanced Sio"
                    DeActive_State = ""
                    HudUpdateState()
                    print("ON:  Smart Advanced Sio")
                    Automaion_State = true
                else
                    Active_State = ""
                    DeActive_State = "OFF:  Smart Advanced Sio"
                    HudUpdateState()
                    print("OFF:  Smart Advanced Sio")
                    Automaion_State = false
                end
            end
        end
--__________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------|
local HUDData = {}
local data = {}
HUDData = data
local colorA = {r=0, g=255, b=0}  --~ Green Color
local colorD = {r=255, g=0, b=0}  --~ Red Color
data.Active_State   = ""
data.DeActive_State = "OFF:  Smart Advanced Sio"
--__________________________________________________________________________________________________________________________|
data.Active   = HUD.CreateTextDisplay(10, 170, data.Active_State, colorA.r, colorA.g, colorA.b)
data.DeActive = HUD.CreateTextDisplay(10, 170, data.DeActive_State, colorD.r, colorD.g, colorD.b)
--__________________________________________________________________________________________________________________________|
function HudUpdateState()
HUDData.Active:SetText(Active_State)
HUDData.DeActive:SetText(DeActive_State)
end
--__________________________________________________________________________________________________________________________|
