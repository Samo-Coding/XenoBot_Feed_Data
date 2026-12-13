function equipLifeRing()
    if (Self.ItemCount(3052) > 0 and Self.Ring().id ~= 3089) then
        Self.Equip(3052, "ring", 1)
    end
end

while (true) do
	wait(1000, 2000)
    equipLifeRing()
    wait(1000,1500)
end