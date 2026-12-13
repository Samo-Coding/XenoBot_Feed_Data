--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|        Steps Definition        |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
N = "NORTH"                                                          --~ Automatic Dynamic Movement While Hunting.
S = "SOUTH"                                                          --~ Automatic Dynamic Movement While Hunting.
E = "EAST"                                                           --~ Automatic Dynamic Movement While Hunting.
w = "WEST"                                                           --~ Automatic Dynamic Movement While Hunting.
-- - - - - - - - - -- ~--------------------: Delay :-----------------|-~__________________________________________________|
Time_Delay = 500                                                     --~ Time_Delay for Every Step Movement.
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed.Registration.Input ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association.
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
--_________________________________________________________________________--
------------> F ~--------------| Leaving_X & Func & Leave_Hunt |----------|
    if     Label == "Leaving_1"
        or Label == "Leaving_2"
        or Label == "Leaving_3"
        or Label == "Leaving_4"
        or Label == "Leaving_5"
        ----------------------------
        or Label == "Leaving_1_Func"
        or Label == "Leaving_2_Func"
        or Label == "Leaving_3_Func"
        or Label == "Leaving_4_Func"
        or Label == "Leaving_5_Func"
        ----------------------------
        or Label == "Leave_Hunt"
        ----------------------------
        then
        Module.Stop ('Dynamics Movements_1')
        Module.Stop ('Dynamics Movements_2')
        Module.Stop ('Dynamics Movements_3')
        Module.Stop ('Dynamics Movements_4')
------------> F ~--------------| Start_Hunt & Reverse |-------------------|
        elseif Label == "Start_Hunt"
            or Label == "Start_Reverse"
            then
            Module.Start ('Dynamics Movements_1')
            Module.Start ('Dynamics Movements_2')
            Module.Start ('Dynamics Movements_3')
            Module.Start ('Dynamics Movements_4')
        end
    end
--________________________________________________________________________________________________________________________|
--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|  Modules  |*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Dynamics Movements_1', function(Module)
    if Self.TargetID() ~= 0
        then
            if Map.IsTileWalkable(Self.Position().x+1, Self.Position().y, Self.Position().z)
                then
                Self.Step (E) --~ East
            end
        end
        Module:Delay (Time_Delay)
    end, false)
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Dynamics Movements_2', function(Module)
    if Self.TargetID() ~= 0
        then
            if Map.IsTileWalkable(Self.Position().x-1, Self.Position().y, Self.Position().z)
                then
                Self.Step (W) --~ West
            end
        end
        Module:Delay (Time_Delay)
    end, false)
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Dynamics Movements_3', function(Module)
    if Self.TargetID() ~= 0
        then
            if Map.IsTileWalkable(Self.Position().x,   Self.Position().y-1, Self.Position().z)
                then
                Self.Step (N) --~ North
            end
        end
        Module:Delay (Time_Delay)
    end, false)
--------------------------------------------------------------------------------------------------------------------------|
Module.New ('Dynamics Movements_4', function(Module)
    if Self.TargetID() ~= 0
        then
            if Map.IsTileWalkable(Self.Position().x,   Self.Position().y+1, Self.Position().z)
                then
                Self.Step (S) --~ South
            end
        end
        Module:Delay (Time_Delay)
    end, false)
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 400, "ON: Dynamics Movements", 0,255,255)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Dynamics Movements")
end)
--________________________________________________________________________________________________________________________|
local HUDText = HUD.CreateTextDisplay(1, 410, "-----------------------------", 128,128,128)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("-----------------------------")
end)
