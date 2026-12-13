--[[

Lever Modules:
____________________||
______________________________________________[ Variables ]____________________________________________________________________________|
Illustration:
____________|
-~ { Self_# (X, Y, Z) Axis }   -> Self Position
--~ { Lever_# (X, Y, Z) Axis } -> Lever Position                                                      --~ { Levers Index By Numbers } ]]

--============================================[ Lever 1 ]===========================|==================================================|
Self_1_X_Axis, Self_1_Y_Axis, Self_1_Z_Axis    = 00000, 00000, 4                    --~ { Self_1 (X, Y, Z) Axis }
Lever_1_X_Axis, Lever_1_Y_Axis, Lever_1_Z_Axis = 00000, 00000, 4                    --~ { Lever_1 (X, Y, Z) Axis }

--============================================[ Lever 2 ]===========================|==================================================|
Self_2_X_Axis, Self_2_Y_Axis, Self_2_Z_Axis    = 00000, 00000, 0                    --~ { Self_1 (X, Y, Z) Axis }
Lever_2_X_Axis, Lever_2_Y_Axis, Lever_2_Z_Axis = 00000, 00000, 0                    --~ { Lever_1 (X, Y, Z) Axis }

--============================================[ Lever 3 ]===========================|==================================================|
Self_3_X_Axis, Self_3_Y_Axis, Self_3_Z_Axis    = 00000, 00000, 0                    --~ { Self_1 (X, Y, Z) Axis }
Lever_3_X_Axis, Lever_3_Y_Axis, Lever_3_Z_Axis = 00000, 00000, 0                    --~ { Lever_1 (X, Y, Z) Axis }

--============================================[ Lever 4 ]===========================|==================================================|
Self_4_X_Axis, Self_4_Y_Axis, Self_4_Z_Axis    = 00000, 00000, 0                    --~ { Self_1 (X, Y, Z) Axis }
Lever_4_X_Axis, Lever_4_Y_Axis, Lever_4_Z_Axis = 00000, 00000, 0                    --~ { Lever_1 (X, Y, Z) Axis }

--============================================[ Lever 5 ]===========================|==================================================|
Self_5_X_Axis, Self_5_Y_Axis, Self_5_Z_Axis    = 00000, 00000, 0                    --~ { Self_1 (X, Y, Z) Axis }
Lever_5_X_Axis, Lever_5_Y_Axis, Lever_5_Z_Axis = 00000, 00000, 0                    --~ { Lever_1 (X, Y, Z) Axis }

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*|
--_____________________________________________________________________________________________________________________________________|
-----------------------------------------------------| Lever 1                      |--------------------------------------------------|
Module.New ('Lever 1', function(Module)
    if (Self.Position().x == Self_1_X_Axis and Self.Position().y == Self_1_Y_Axis and Self.Position().z == Self_1_Z_Axis)
            then
            Self.UseItemFromGround(Lever_1_X_Axis, Lever_1_Y_Axis, Lever_1_Z_Axis)
        end
    end)
-----------------------------------------------------| Lever 2                      |--------------------------------------------------|
Module.New ('Lever 2', function(Module)
    if (Self.Position().x == Self_2_X_Axis and Self.Position().y == Self_2_Y_Axis and Self.Position().z == Self_2_Z_Axis)
            then
            Self.UseItemFromGround(Lever_2_X_Axis, Lever_2_Y_Axis, Lever_2_Z_Axis)
        end
    end)
-----------------------------------------------------| Lever 3                      |--------------------------------------------------|
Module.New ('Lever 3', function(Module)
    if (Self.Position().x == Self_3_X_Axis and Self.Position().y == Self_3_Y_Axis and Self.Position().z == Self_3_Z_Axis)
            then
            Self.UseItemFromGround(Lever_3_X_Axis, Lever_3_Y_Axis, Lever_3_Z_Axis)
        end
    end)
-----------------------------------------------------| Lever 4                      |--------------------------------------------------|
Module.New ('Lever 4', function(Module)
    if (Self.Position().x == Self_4_X_Axis and Self.Position().y == Self_4_Y_Axis and Self.Position().z == Self_4_Z_Axis)
            then
            Self.UseItemFromGround(Lever_4_X_Axis, Lever_4_Y_Axis, Lever_4_Z_Axis)
        end
    end)
-----------------------------------------------------| Lever 5                      |--------------------------------------------------|
Module.New ('Lever 5', function(Module)
    if (Self.Position().x == Self_5_X_Axis and Self.Position().y == Self_5_Y_Axis and Self.Position().z == Self_5_Z_Axis)
            then
            Self.UseItemFromGround(Lever_5_X_Axis, Lever_5_Y_Axis, Lever_5_Z_Axis)
        end
    end)
--_____________________________________________________________________________________________________________________________________|
