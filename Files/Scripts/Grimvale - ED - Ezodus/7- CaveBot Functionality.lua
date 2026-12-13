--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Control            |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Hotkey_Controller = 34                                               --~ {PageDown_33.Button}   {Registered.Hotkey}
Automated_Casting = true                                             --~ Automatic Operation and Execution


--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*| Function |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--------------------------------------------------------------------------------------------------------------------------|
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

        if Automated_Casting
            then
            print ("OFF ..  'CaveBot'")
            Automated_Casting = false
            Targeting.Stop()
            Walker.Stop()
            Looter.Stop()
        else
            print ("ON  ..  'CaveBot'")
            Automated_Casting = true
            Targeting.Start()
            Walker.Start()
            Looter.Start()
        end
    end
end
--________________________________________________________________________________________________________________________|
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------------| 

--[[
______________________________________________________________|
Modification Date :
__________________|

XenoBot DataBase Scripting..

Editied on:
-----------
Tuesday, February 2, 2021 7:30 PM

Version_Code: 10.1 Parallel_ADVANCED Modulation.


______________________________________________________________|
Personal Contacts :
__________________|

Facebook : /Hassan.El3tar
Twitter  : /HassanEl3tar
Instagram: /Hassan.El3tar
Google+  : +HassanEl3tar
Linkedin : /in/HassanEl3tar

WhatsApp : +2001092072254

Yahoo    : Hassan.El3tar@yahoo.com
Gmail    : Hassan.Al3tar@Gmail.com
OutLook  : Hassan.El3tar@OutLook.com


__________________________________________________________________________________________________________________________|
Created.By :  Samoxx
_____________________:\>

© 2016-2018 Hassan El3tar (Samoxx), ALL RIGHTS RESERVED,
            FOR PERSONAL USE ONLY, NO OTHER PERMISSIONS GRANTED.

--]]
