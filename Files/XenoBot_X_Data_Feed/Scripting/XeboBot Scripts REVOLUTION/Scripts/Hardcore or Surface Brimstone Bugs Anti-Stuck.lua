Module.New('brimstone anti-stuck', function()
	if (Self.Position().y > 31008) and (Self.Position().y < 31235) and (Self.Position().x > 33111) and (Self.Position().x < 33254) and (Self.Position().z == 7) then
		Self.Step(math.random(0,3))
		wait(1000*20)
	end
end)