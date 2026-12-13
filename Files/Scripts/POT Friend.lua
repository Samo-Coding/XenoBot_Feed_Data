function pumpMana()
    local charToPump = Creature.New("Demerta")
    local charToPumpPos = charToPump:Position()
    local manaId = 23373  -- Rune, Pot ID etc...
    local manapercent = 50  -- Friends HP % Below this Value to Heal
    local bpName = "beach backpack" -- Name of the Container Where The Pots Are
    local distance = 1  -- Range to Target, If u want to limit it, Otherwise Set to 8
    local backpack = Container.GetByName('backpack of holding')
    if (Self.DistanceFromPosition(charToPumpPos.x, charToPumpPos.y, charToPumpPos.z) <= distance) and (Self.Position().z == charToPumpPos.z) and (charToPump:manapercent() < manapercent) then
        for spots = 0, backpack:ItemCount() do
            local item = backpack:GetItemData(spots)
            if (item.id == manaId) then
                backpack:UseItemWithCreature(spots, charToPump:ID())
                break
            end
        end
    end
end 
while true do
pumpMana()
wait(900,1100)
end