Module.New ('Might Ring Equiper',     function(Module)
    if Self.Ring().id ~= 3048
        then
        Self.Equip (3048, "ring")
    end
    end)