init start
    local shootCreatures = {'dragon', 'dragon lord'}
    table.lower(shootCreatures)
init end

auto(500)

foreach settingsentry s 'Targeting/Creatures' do
    local name = get(s, 'Name')

    if name and table.find(shootCreatures, name:lower()) then
        set(s, 'Setting1/FirstSpell', paround() == 0 and 'Divine Missile' or 'Ethereal Spear')
    end
end