-- - - - - - - -- ~-------------------~ Backpack Opener ~------------|-~__________________________________________________|
Open_Next_BP = true                                                  --~ Auto Open Next Backpack ?
Open_In_PZ   = true                                                  --~ Auto Open Next Backpack in Protection Zone Too ?
Hotkey_Enabled = 35                                                  --~ {END.Button} NO.35 {Registered.Hotkey}

--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|

---------------------------------------------------~ Hotkeys Register ~---------------------------------------------------|
if not Hotkeys.Register(Hotkey_Enabled)
    then
    print ("XenoBot couldn't enable hotkey\nmake sure that\nHotkey_Enabled (" .. Hotkey_Enabled .. ") is Valid")
end
---------------------------------------------------~ Hotkeys Register Function ~------------------------------------------|
function pressHandler(key, control, shift)
    if Open_Next_BP
        then
        print ("Pause ..  'Next Backpack Opener'")

        Open_Next_BP = false

    else
        print ("Start ..  'Next Backpack Opener'")

        Open_Next_BP = true
    end
end
Hotkeys.AddPressHandler(pressHandler)
---------------------------------------------------~ Backpack Opener ~----------------------------------------------------|
Module.New ('Backpack Opener',    function(Module)
    for c = 0, #Container.GetAll()-1 do
        cont = Container.New(c)
        
        if Open_Next_BP
            and Open_In_PZ
            and Self.isInPz()
            and (cont:EmptySlots() == 0
            and Item.isContainer(cont:GetItemData(cont:ItemCapacity()-1).id))
            
            then
            cont:UseItem(cont:ItemCapacity()-1, true)
            print("Opening Next Backpack in Container #" .. c .. ".")

        elseif  Open_Next_BP
            and not Self.isInPz()
            and (cont:EmptySlots() == 0
            and Item.isContainer(cont:GetItemData(cont:ItemCapacity()-1).id))
            
            then
            cont:UseItem(cont:ItemCapacity()-1, true)
            print("Opening Next Backpack in Container #" .. c .. ".")
        end
    end
end)