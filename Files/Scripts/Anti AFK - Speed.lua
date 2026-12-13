local Direction = {"south", "east", "north", "west"}

local i = 0

Module.New("Anti-AFK", function(Module)

    i = (i + 1) % 4

    local Next_Direction = Direction[i + 1]

    Self.Turn(Next_Direction)

end)