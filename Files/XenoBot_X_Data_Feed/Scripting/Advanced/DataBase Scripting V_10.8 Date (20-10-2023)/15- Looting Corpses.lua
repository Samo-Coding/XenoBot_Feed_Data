-- Increase these if the script misses loot. Decrease them to increase speed.
MinWait = 1
MaxWait = 1
OpenCorpses = true
--________________________________________________________________________________________________________________________|
-- POSITION HASHING
local function ToNumber(pos)
    return 10000000000*pos.x+100000*pos.y+pos.z
end
--________________________________________________________________________________________________________________________|
local function ToPos(num)
    local x = math.floor(num/10000000000)
    local y = math.floor(num/100000)%100000
    local z = num%100000
    return {x=x, y=y, z=z}
end
--________________________________________________________________________________________________________________________|
-- WAITING
local MinWait = MinWait
local MaxWait = MaxWait
local function Wait()
    local ping = 0 --Self.Ping()
    wait(MinWait + ping, MaxWait + ping)
end
--________________________________________________________________________________________________________________________|
-- LOOTER
local Corpses = {}
local Monsters = {}
-- - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - - -|
Module("Find Corpses", function(find)
    for _, monster in pairs(Monsters) do
        if not monster:isAlive() and monster:DistanceFromSelf() <= 1 and Self.Position().z == monster:Position().z then
            local posHash = ToNumber(monster:Position())
            Corpses[posHash] = (Corpses[posHash] or 0) + 1
        end
    end
     
    Monsters = {}
    for _, monster in Creature.iMonsters(7) do
        Monsters[ToNumber(monster:Position())] = monster
    end
end)
--________________________________________________________________________________________________________________________|
local CorpseNames = {"The", "Demonic", "Dead", "Slain", "Dissolved", "Remains", "Elemental", "Split"}
local function IsCorpseByName(name)
    for _, CPartName in ipairs(CorpseNames) do
        if name:find(CPartName) then
            return true
        end
    end
    return false
end
--________________________________________________________________________________________________________________________|
local function CotainerIsCorpse(c)
    return Item.isCorpse(c:ID()) or IsCorpseByName(c:Name())
end
--________________________________________________________________________________________________________________________|
local function OpenCorpse(pos, count)
    if Item.isCorpse(Map.GetTopUseItem(pos.x, pos.y, pos.z).id) and count == 1 then
        -- We need slightly longer waits when opening corpses, or the script falls apart. However, I'd still like the user to be able to slow down the looter. Thus we use both a static wait and a user configured wait.
        local success = Self.UseItemFromGround(pos.x, pos.y, pos.z)
        return 0
    else
        -- Open the browse field container
        local Browse = Container.GetByName("Browse Field")
        Self.BrowseField(pos.x, pos.y, pos.z)
        Wait()
        if not Browse:isOpen() then return count end

        -- For each corpse in the browse, loot it
        for Spot = Browse:ItemCount() - 1, 0, -1 do
            if Item.isCorpse(Browse:GetItemData(Spot).id) then
                if not Browse:UseItem(Spot) then 
                    Browse:Close() 
                    return count 
                end
                wait(40, 50)
                Wait()
                count = count - 1
            end
            if count == 0 then break end
        end

        Browse:Close()
        return 0
    end
end
--________________________________________________________________________________________________________________________|
if OpenCorpses then
    Module("Open Corpses", function(open)
        local UpdatedCorpses = {}
        for numPos, count in pairs(Corpses) do
            local pos = ToPos(numPos)
            if Self.DistanceFromPosition(pos.x, pos.y, pos.z) <= 1 and Self.Position().z == pos.z then
                local remaining = OpenCorpse(pos, count)
                if remaining > 0 then
                    UpdatedCorpses[numPos] = remaining
                end
            else
                UpdatedCorpses[numPos] = count
            end
        end
        Corpses = UpdatedCorpses
    end)
end
--________________________________________________________________________________________________________________________|
Module("Loot Corpses", function(loot)
    for _, c in Container.iContainers() do
        if (Item.isCorpse(c:ID()) or IsCorpseByName(c:Name())) and c:isOpen() then
            Wait() 
            c:Close()
        end
    end
end)
--________________________________________________________________________________________________________________________|
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 420, "ON: Looting Corpses", 255,0,127)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Looting Corpses")
end)
--________________________________________________________________________________________________________________________|
local HUDText = HUD.CreateTextDisplay(1, 430, "-----------------------------", 128,128,128)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("-----------------------------")
end)