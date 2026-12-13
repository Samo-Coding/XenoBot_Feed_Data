local healing = {
    {spell = "Exura Gran Ico", percent = 35, mana = 200},
    {spell = "Exura Ico", percent = 95, mana = 40}}

local hpPercent = 0

while (true) do
    hpPercent = (Self.Health() / Self.MaxHealth()) * 100
    for i = 1, #healing do
        if (hpPercent <= healing[i].percent) then
            if (getSelfSpellCooldown(healing[i].spell) == 0 and Self.Mana() >= healing[i].mana) then
                Self.Say(healing[i].spell)
            end
        end
    end
end