local MainBPname = "backpack"
local Itemname = "blue backpack"
local Goldname = "beach backpack"

function openBP()
local backpack3 = Container.GetByName(Goldname)
local backpack2 = Container.GetByName(Itemname)
local backpack1 = Container.GetByName(MainBPname)
if (backpack1:isOpen() == false) then
delayWalker(1000)
wait(500)
Self.UseItem(Self.Backpack().id)
        Container.Close(Itemname)
        wait(1000)        
        Container.GetFirst():OpenChildren(Itemname)
        wait(1000)
        Container.GetByName(Itemname):Minimize()
                Container.Close(Goldname)
        wait(1000)        
        Container.GetFirst():OpenChildren(Goldname)
        wait(1000)
        Container.GetByName(Goldname):Minimize()
wait(2000)
end
end

while(true) do
openBP()
wait(500,1000)
end