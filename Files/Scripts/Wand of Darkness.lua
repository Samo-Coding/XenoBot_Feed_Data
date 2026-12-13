--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|             Wand of Darkness   |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Wand_of_Darkness = true                                              --~ Auto Conjuring Wand of Darkness For Sorcerers.
Normal_Weapon_ID = 25700                                             --~ The ID of The Normal Wand or Rod. (Dream Blossom Staff)

-----------------------------------------------------| Wand of Darkness     |---------------------------------------------|
Module.New ('Wand of Darkness',     function(Module)

	if Wand_of_Darkness
		and Self.Weapon().id ~= 25760
		and Self.ItemCount (25760) >= 1
		then 
		print ("Equip Wand of Darkness ..")

		Self.Equip (25760, "weapon")
	end

    if Wand_of_Darkness
        and Self.Weapon().id ~= Normal_Weapon_ID
        and Self.ItemCount (25760) ~= 1
        then
        print ("Equip Normal Weapon ..\n{ Wand or Rod }")

        Self.Equip (Normal_Weapon_ID, "weapon")
    end

    if Wand_of_Darkness
        and not Self.isInPz()
        and Self.Mana() >= 250
        and Self.Weapon().id ~= 25760
	    and Self.ItemCount (25760) ~= 1
	    and Self.CanCastSpell ("Exevo Gran Mort")
	    then
	    print ("Conjuring Wand of Darkness ..")

	    Self.Cast ("Exevo Gran Mort", 250)
	end
	Module:Delay (10000) -- 10 Seconds
	end)
