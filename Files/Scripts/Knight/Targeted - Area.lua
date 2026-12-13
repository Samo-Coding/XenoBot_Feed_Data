-- From Strongest to Weakest

Strike_Spells = {
	"ExorI Gran Ico",
	"ExorI Gran",
	"ExorI",
	"ExorI Ico"
}

--_________________________________________________________|______________________________________________________________|
Cast_Range = 1                                             --~ Square Range you can shoot your spells 

--_________________________________________________________|______________________________________________________________|
Mana_Percent_To_Cast = 10                                  --~ Casting Mana Percent %

--_________________________________________________________|______________________________________________________________|
Auto_Cast_Spells = false                                   --~ Automatic Performence, Action and Ecxecution

--_________________________________________________________|______________________________________________________________|
Hotkey_Enabled = 33                                        -- 35_End, 36_Home, PageUp_33, PageDown_34, Insert_45, Delete_46



--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
Module.New('saySpell', function(saySpell)

	if( Auto_Cast_Spells ) then

		local curTargetID = Self.TargetID()

		if( curTargetID ~= 0 ) then

			local enemyPos = Creature.New(curTargetID):Position()

			local manaPercent = math.floor(( Self.Mana() * 100 ) / Self.MaxMana())

			if( Self.DistanceFromPosition(enemyPos.x, enemyPos.y, enemyPos.z) <= Cast_Range and 

				Self.Position().z == enemyPos.z and manaPercent >= Mana_Percent_To_Cast ) then

				for spellIndex = 1, #Strike_Spells do

					if( Self.CanCastSpell(Strike_Spells[spellIndex] ) ) then

						Self.Cast(Strike_Spells[spellIndex] )

						break

					end

				end

			end

		end

	end

end)



if not Hotkeys.Register(Hotkey_Enabled) then

    print("Could not enable hotkey, check that Hotkey_Enabled (" .. Hotkey_Enabled .. ") is valid.")

end



function pressHandler(key, control, shift)

    if( Auto_Cast_Spells ) then

    	print("OFF ..  'Targeted - Area'")

    	Auto_Cast_Spells = false

    else

    	print("ON ..  'Targeted - Area'")

    	Auto_Cast_Spells = true

    end

end

Hotkeys.AddPressHandler(pressHandler)