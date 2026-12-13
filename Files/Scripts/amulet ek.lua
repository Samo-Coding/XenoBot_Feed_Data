local AmuletID = 23544

while true do
if Self.isInPz() == false and Self.Amulet().id == 0 then
Self.Equip(AmuletID, "amulet")
end
wait(100,600)
end