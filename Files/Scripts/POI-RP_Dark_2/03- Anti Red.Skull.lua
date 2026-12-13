--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Anti Red-Skull         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_Red_Skull = true                                                --~ Perform {Anti_Red_Skull} System
-----------------------------------------------| A.Red-Skull |------------------------------------------------------------|
Module.New ('Anti Red-Skull', function(Module)
    GenericTextMessageProxy.OnReceive("", function(proxy, message)
        if Anti_Red_Skull
            and (string.find(string.lower(message), "not justified"))
            then
                os.exit()
            end
        end)
    end)
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 320, "ON: Anti Red.Skull", 0,255,0)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Anti Red.Skull")
end)
