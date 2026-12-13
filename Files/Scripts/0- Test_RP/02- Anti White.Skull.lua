--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|          Anti White Skull      |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_White_Skull = true                                              --~ Auto cast Exeta Loot Spell for Looting..
-----------------------------------------------| Anti White Skull |-------------------------------------------------------|
Module.New ('Anti White.Skull', function(Module)
    for i = CREATURES_LOW, CREATURES_HIGH
    do
        local creature = Creature.GetFromIndex(i) 

        if (creature:isValid() and creature:ID() == Self.ID())
            and Anti_White_Skull
            then

                if (creature:isOnScreen() and creature:isVisible() and creature:isAlive() and creature:isWhiteSkull())
                    then 
                        local name = creature:Name()
                        os.exit()
                    end
                end
            end
        end)
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 400, "ON: Anti White.Skull", 0,255,0)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Anti White.Skull")
end)