local containerFrom = Container.GetFromIndex(1)
local containerTo = Container.GetFromIndex(2)

while (true) do
	containerFrom:MoveItemToContainer(0, containerTo:Index(), 0)
end