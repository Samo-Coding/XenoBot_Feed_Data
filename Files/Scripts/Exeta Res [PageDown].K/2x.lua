-- - - - - - - -- ~---------------------~ 2x Exeta Res ~-------------|-~__________________________________________________|
Exeta_Res      = false                                               --~ Auto Casting "Exeta Res", Enabled By Default
Hotkey_Enabled = 34                                                  --~ {PageDown.Button} NO.34 {Registered.Hotkey}

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

---------------------------------------------------~ Hotkeys Register ~---------------------------------------------------|
if not Hotkeys.Register(Hotkey_Enabled)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Enabled .. ") is Valid")
end
---------------------------------------------------~ Hotkeys Register Function ~------------------------------------------|
function pressHandler(key, control, shift)
    if Exeta_Res
        then
        print ("OFF ..  '(2x) Exeta Res'")

        Exeta_Res = false

    else
        print ("ON ..  '(2x) Exeta Res'")

        Exeta_Res = true
    end
end
Hotkeys.AddPressHandler(pressHandler)

---------------------------------------------------~ 2x Exeta Res ~-------------------------------------------------------|
Module.New('2x Exeta Res', function(Module)
	if Exeta_Res
		and not Self.isInPz()
		then
		Self.Cast("Exeta Res", 30)

		Module:Delay (2000)
	end
	end)