local Items = {
    {Container = "Backpack",        List = {3031, 3035, 3043}},
    {Container = "Blue Backpack",   List = {823,  8050, 9666, 3029}},
    {Container = "Red Backpack",    List = {3098}},
	{Container = "Golden Backpack", List = {3583}},
	{Container = "Golden Backpack", List = {3583}},
	{Container = "Golden Backpack", List = {3583}}
}

local Ping = 0
local IgnoreUnlisted = true -- will ignore monsters don't looted item from Items.List;
local OpenRange = 8 -- selfDistance to open cropse;
local OpenTries = 5 -- [optional]: if OpenRange > 1 and there is no way to open cropse, func change cropse dist to 1sqm after Tries*(300+Ping)ms;
local CropseTime = 13 -- how long after kill monster can open cropse in minutes;

local Indexs = {}
local Cropses = {}
local Tt = os.time()

luaGetArgumentInTable = function (argument, table, value)
    for i, v in ipairs(table) do
        if v[argument] == value then
            return true
        end
    end
    return false
end

luaGetCropsePosition = function (x, y, z)
    for i, v in ipairs(Cropses) do
        if (v[1]==x and v[2]==y and v[3]==z) then
            return true
        end
    end
end

luaInsertAliveMonsters = function ()
    local c = Self.GetSpectators()
    for i = 1, #c do
        if c[i]:isMonster() and c[i]:isOnScreen() and not c[i]:isSummon() then
            if not luaGetArgumentInTable(1, Indexs, c[i]:Index()) then
                table.insert(Indexs, {c[i]:Index(), os.time()+750})
            end
        end
    end
end

luaCropseIsOpen = function ()
    local cont = nil
    for i = 1, 15 do
        if (Container.New(i):isOpen() and table.isStrIn({"The", "Dead", "Slain", "Dissolved", "Remains", "Elemental"}, string.match(Container.New(i):Name(), "%a+"))) then
            cont = Container.New(i)
        end
    end
    return cont
end

luaGetLastContainerSlot = function ()
    local last = 0
    local browse = Container.New('Browse Field')
    if browse:isOpen() then
        for spot = 0, browse:ItemCount() do
            browse = Container.New('Browse Field')
            local slot = browse:GetItemData(spot)
            if slot.id == 0 then
                last = spot-1
                break
            end
        end
    end
    return last
end

luaSelfCloseContainer = function(container)
    if container:isOpen() then
        container:Close()
        wait(100+Ping)
    end
end

luaInsertDeadMonsters = function ()
    for i, j in ipairs(Indexs) do
        local c = Creature.GetFromIndex(j[1])
        if c:HealthPercent() == 0 and c:isOnScreen() and not c:isVisible() then
            if not luaGetCropsePosition(c:Position().x, c:Position().y, c:Position().z) then
                table.insert(Cropses, {c:Position().x, c:Position().y, c:Position().z, j[1], 0, OpenRange, nil, os.time()+(CropseTime*60)})
                table.remove(Indexs, i)
            end
            if luaGetCropsePosition(c:Position().x, c:Position().y, c:Position().z) then
                for k, v in ipairs(Cropses) do
                    if not luaGetArgumentInTable(4, Cropses, c:Index()) then
                        if (v[1] == c:Position().x and  v[2] == c:Position().y and v[3] == c:Position().z) then
                            setPos, setIndex, setGround = {v[1], v[2], v[3]}, v[4], v[5]
                            table.remove(Indexs, i)
                            table.remove(Cropses, k)
                            table.insert(Cropses, {setPos[1], setPos[2], setPos[3], c:Index(), setGround + 1, OpenRange, nil, os.time()+(CropseTime*60)})
                        end
                    end
                end
            end
        end
    end
end

luaRemoveSpecificIndex = function (index)
    for v, k in ipairs(Cropses) do
        if k ~= (0 and nil) then
            if k[4] == index  then
                table.remove(Cropses, v)
            end
        end
    end
end

luaRemoveDeadMonsters = function ()
    for v, k in ipairs(Indexs) do
        local c = Creature.GetFromIndex(k[1])
        if c:HealthPercent() == 0 and c:isOnScreen() and not c:isVisible() then
            table.remove(Indexs, v)
            break
        end
    end
end

luaGetItemData = function (id, container)
    local slot = 0
    if container:isOpen() then
        for i = 0, 19 do
            if container:GetItemData(slot).id ~= id then
                slot = slot + 1
            else
                return slot
            end
        end
    end
end

luaGetItemsInContainer = function (container)
    local count = 0
    if container:isOpen() then
        for k = 1, #Items do
            for SPOT, item in container:iItems() do
                if table.find(Items[k].List, item.id) then
                    setSlot, setID, setBP, setCap = SPOT, item.id, Items[k].Container, Item.GetWeight(item.id)
                    count = count + 1
                end
            end
        end
    end
    return count
end

luaSelfCollectItems = function ()
    if luaCropseIsOpen() ~= nil then
        local cropse = luaCropseIsOpen() 
        if luaGetItemsInContainer(cropse) > 0 then
            local destination = Container.New(setBP)
            if destination:isOpen() then
                if not destination:isFull() and (Self.Cap()-1) >= setCap then
                    cropse:MoveItemToContainer(setSlot, destination:Index(), 19)
                    wait(300+Ping)
                else
                    local newContainer = luaGetItemData(Item.GetID(setBP), destination)
                    destination:UseItem(newContainer, true)
                    wait(300+Ping)
                end
            else
                print("lua:signal (" ..setBP:lower().. " is closed)")
            end
        end
    end
end

luaGetBestCropse = function ()
    local setDistance = 7
    local tableIndex = 1
    for v, k in ipairs(Cropses) do
        if k ~= (0 and nil) then
            local dist = getDistanceBetween(getSelfPosition(), {x = k[1], y = k[2], z = k[3]})
            if dist < setDistance then
                setDistance, tableIndex = dist, v
            end
        end
    end
    return tableIndex
end

luaRemoveCouseOfGround = function ()
    for k,v in ipairs(Cropses) do
        if v[5] == -1 then
            table.remove(Cropses, k)
        end
    end
end

luaEndTimeCropseAndIndex = function ()
    for v, k in ipairs(Indexs) do
        if v ~= nil and v > 0  then
            if k[2] - os.time() <= 0 then
                table.remove(Indexs, v)
            end
        end
    end
    for i, j in ipairs(Cropses) do
        if i ~= nil and i > 0 then
            if j[8] - os.time() <= 0 then
                table.remove(Cropses, i)
            end
        end
    end
end

luaGetCapCondition = function ()
    if luaCropseIsOpen() ~= nil then
        if luaGetItemsInContainer(luaCropseIsOpen()) > 0 then
            if (Self.Cap()-1) < setCap then
                return true
            end
        end
    end
    return false
end

luaOpenCropse = function (distance)
    for v, k in ipairs(Cropses) do
        if k ~= (nil or 0) then
            if v == luaGetBestCropse() then
                if getDistanceBetween(getSelfPosition(), {x = k[1], y = k[2], z = k[3]}) <= k[6] then
                    local luaOpen = 0
                    while not Container.New("Browse Field"):isOpen() do
                        if getDistanceBetween(getSelfPosition(), {x = k[1], y = k[2], z = k[3]}) <= distance then
                            selfBrowseField(k[1], k[2], k[3])
                            wait(300+Ping)
                            luaOpen = luaOpen + 1
                        end
                        if Container.New("Browse Field"):isOpen() then
                            minimizeContainer(Container.New("Browse Field"):Index())
                            break
                        end
                        if luaOpen >= OpenTries then
                            reInsert = {k[1], k[2], k[3], k[4], k[5], 1, 1, os.time() +(k[8]-os.time())}
                            luaRemoveSpecificIndex(k[4])
                            table.insert(Cropses, reInsert)
                            break
                        end
                    end
                    if luaCropseIsOpen() == nil and Container.New("Browse Field"):isOpen() then
                        luaUse = 0
                        if k[7] == nil then
                            slotToUse = luaGetLastContainerSlot()
                        else
                            slotToUse = k[7]
                        end
                    end
                    while luaCropseIsOpen() == nil and Container.New("Browse Field"):isOpen() do
                        if slotToUse < 0 then
                            reInsert1 = {k[1], k[2], k[3], k[4], -1, 1, 7, os.time() +(k[8]-os.time())}
                            luaRemoveSpecificIndex(k[4])
                            table.insert(Cropses, reInsert1)
                            luaSelfCloseContainer(Container.New("Browse Field"))
                            break
                        end
                        Container.New("Browse Field"):UseItem(slotToUse, false)
                        wait(300+Ping)
                        luaUse = luaUse + 1
                        if luaUse >= 2 then
                            slotToUse = slotToUse -1
                        end
                        if luaCropseIsOpen() ~= nil then
                            luaUse = 0
                            if slotToUse > 0 then
                                last = {k[1], k[2], k[3], k[4], k[5]-1, 7, slotToUse-1, os.time() +(k[8]-os.time())}
                            else
                                last = {k[1], k[2], k[3], k[4], -1, 7, nil, os.time() +(k[8]-os.time())}
                            end
                            luaRemoveSpecificIndex(k[4])
                            table.insert(Cropses, last)
                            break
                        end
                    end
                    while luaCropseIsOpen() ~= nil do
                        cropse = luaCropseIsOpen()
                        if luaGetItemsInContainer(cropse) > 0 then
                            if not luaGetCapCondition() then
                                luaSelfCollectItems()
                            else
                                print("lua:signal (this object is too heavy)")
                                break
                            end
                        else 
                            break
                        end
                    end
                    while luaCropseIsOpen() ~= nil do
                        if last[5] < 0 then
                            luaRemoveCouseOfGround()
                            luaSelfCloseContainer(Container.New("Browse Field"))
                            luaSelfCloseContainer(luaCropseIsOpen())
                            break
                        else
                            luaSelfCloseContainer(luaCropseIsOpen())
                            break
                        end
                    end
                end
            end
        end
    end
end

Module.New("..", function()
    luaOpenCropse(OpenRange)
end)

Module.New(".", function()
    luaInsertAliveMonsters()
    luaRemoveCouseOfGround()
    luaEndTimeCropseAndIndex()
end)

function luaGetProxyLoot(proxy, message)
    local message = message:lower()
    if message:find("loot") then
        if not message:find("nothing") then
            if IgnoreUnlisted then
                local signal = 0
                for v, k in ipairs(Items) do
                    for i = 1, #k.List do
                        local item = Item.GetName(k.List[i]):lower()
                        if message:find(item) then
                            signal = signal + 1
                            Tt = os.time()
                            luaInsertDeadMonsters()
                            break
                        end
                    end
                end
                if signal == 0 then
                    luaRemoveDeadMonsters()
                end
            else
                luaInsertDeadMonsters()
            end
        else
            luaRemoveDeadMonsters()
        end
    end
end
LootMessageProxy.OnReceive("-", luaGetProxyLoot)