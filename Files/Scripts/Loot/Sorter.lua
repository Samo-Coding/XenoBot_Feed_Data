CONFIG = {
  [0] = {"Platinum Coin"},
  [1] = {"Waspoid Wing", "Waspoid Claw", "Swarmer Antenna", "Spitter Nose", "Spidris Mandible", "Kollos Shell", "Dung Ball", "Crawler Head Plating", "Compound Eye"},
  [2] = {"Carapace Shield", "Steel Boots", "Calopteryx Cape", "Grasshopper Legs", "Hive Scythe"},
  [3] = {"Violet Gem", "Gold Ingot", "Giant Shimmering Pearl", "Mastermind Potion", "Small Emerald", "Small Topaz", "Small Amethyst", "Black Pearl", "Small Ruby", "Gold Coin"}
}
 
list = {"The", "Dead", "Slain", "Dissolved", "Remains", "Elemental"}
while true do
  for i = 0, 15 do
  c = Container.New(i)
    for i = 1, #list do
      if (c:Name():find(list[i])) then
        for SPOT = c:ItemCount() - 1, 0, -1 do
          for BACKPACK, ITEMS in pairs(CONFIG) do
            if (table.contains(ITEMS, Item.GetName(c:GetItemData(SPOT).id):titlecase())) then
            tmp = Container.New(BACKPACK)
              c:MoveItemToContainer(SPOT, tmp:Index(), tmp:ItemCapacity() - 1)
              break
            end
          end
        end
      end
    end
  end
wait(5)
end