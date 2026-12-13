------------------------------------------------------------------
-------------------- CORE WAYPOINTS MANAGEMENT -------------------
------------------------------------------------------------------

local waypoints = {}

local function addWaypoint(wp)
    table.insert(waypoints, wp)
end

local function waypoint(text, tag)
    return string.format('\t<item text="%s" tag="%d"/>\n', text, tag)
end

local function node(pos)
    local pos = pos or Self.Position()
    local text = string.format('Node (%d, %d, %d)', pos.x, pos.y, pos.z)
    return waypoint(text, 0)
end

local function stand(pos, dir)
    local pos = pos or Self.Position()
    if dir then getPositionFromDirection(pos, dir) end
    local text = string.format('Stand (%d, %d, %d)', pos.x, pos.y, pos.z)
    return waypoint(text, 1)
end

local function hole(pos)
    local pos = pos or Self.Position()
    local text = string.format('Hole (%d, %d, %d)', pos.x, pos.y, pos.z)
    return waypoint(text, 4)
end

local function rope(pos)
    local pos = pos or Self.Position()
    local text = string.format('Rope (%d, %d, %d)', pos.x, pos.y, pos.z)
    return waypoint(text, 3)
end

local function ladder(pos)
    local pos = pos or Self.Position()
    local text = string.format('Ladder (%d, %d, %d)', pos.x, pos.y, pos.z)
    return waypoint(text, 2)
end

local function teleport(dir)
    local text = string.format('Enter Teleport(%s)', dir:titlecase())
    return waypoint(text, 246)
end

local function label(text)
    return waypoint(text..':', 255)
end

local reachDepot = waypoint('Reach Depot', 253)
local depositItems = waypoint('Deposit Items', 252)
local signore = waypoint('SIgnore', 10)
local eignore = waypoint('EIgnore', 11)

local function getWaypointPanel()
    local wps = table.concat(waypoints, '')
    return string.format('<panel name="Walker">\n\t<control name="WaypointList">\n%s\t</control>\n</panel>\n', wps)
end

------------------------------------------------------------------
------------------- TMP FILES & LOADING SETINGS ------------------
------------------------------------------------------------------

local tmpFile = "../shAdOwTmp_"..Self.Name():gsub(" ", "_")
local function loadDynamicSettings(contents, panel)
    local fp = io.open(tmpFile..".xbst", "w+")
    fp:write(contents)
    fp:close()
    loadSettings(tmpFile, panel)
    wait(100)
    os.remove(tmpFile..".xbst")
end

local function loadWaypoints()
    loadDynamicSettings(getWaypointPanel(), "walker")
end

------------------------------------------------------------------
--------------------- AUTOMATIC NODE RECORDING -------------------
------------------------------------------------------------------

local floorChangeRecorded = false
local lastNodePosition = false

local function needNewNode()
    local floorCheck = not lastNodePosition or floorChangeRecorded or lastNodePosition.z == Self.Position().z
    local distanceCheck = not lastNodePosition or Self.DistanceFromPosition(lastNodePosition.x, lastNodePosition.y, lastNodePosition.z) > 4
    return floorCheck and distanceCheck
end

Module("Record Nodes", function(self)
    if needNewNode() then
        local pos = Self.Position()
        addWaypoint(node(pos))
        lastNodePosition = pos
        floorChangeRecorded = false
    end
end, false)

------------------------------------------------------------------
-------------------------- USER INTERFACE ------------------------
------------------------------------------------------------------
local channel

function print(msg)
    channel:SendOrangeMessage("Control", msg)
end

local noArgumentCommands = {}

noArgumentCommands["load"] = loadWaypoints
noArgumentCommands["reset"] = function() waypoints = {} print("Cleared all recorded waypoints") end
noArgumentCommands["start"] = function() Module.Start("Record Nodes") print("Recording nodes") end
noArgumentCommands["stop"] = function() Module.Stop("Record Nodes") print("Stopped recording nodes") end

local function handleChannelMessage(channel, text)
    local ltext = text:lower()
    if noArgumentCommands[ltext] then
        noArgumentCommands[ltext]()
    elseif text:match("^s") or text:match("^stand") then
        local dir = text:match("^s (.+)") or text:match("^stand (.+)")
        if dir then
            local index = table.find(DIRECTIONS, dir:lower())
            if index then
                addWaypoint(stand(Self.Position(), index - 1))
            end
        else
             addWaypoint(stand(Self.Position()))
        end
        floorChangeRecorded = true
        channel:SendOrangeMessage("Control", "Recorded a stand.")
    elseif text:match("^r") or text:match("^rope") then
        addWaypoint(rope(Self.Position()))
        floorChangeRecorded = true
        channel:SendOrangeMessage("Control", "Recorded a rope spot.")
    elseif text:match("^h") or text:match("^hole") then
        addWaypoint(hole(Self.Position()))
        floorChangeRecorded = true
        channel:SendOrangeMessage("Control", "Recorded a hole.")
    elseif text:match("^ladder") then
        addWaypoint(ladder(Self.Position()))
        channel:SendOrangeMessage("Control", "Recorded a ladder.")
    elseif text:match("^n") or text:match("^node") then
        addWaypoint(node(Self.Position()))
        channel:SendOrangeMessage("Control", "Recorded a node.")
    elseif text:match("^l") or text:match("^label") then
        local name = text:match("^l (.+)") or text:match("^label (.+)")
        if name then
            addWaypoint(label(name))
            channel:SendOrangeMessage("Control", "Recorded a label.")
        end
    elseif text:match("^d") or text:match("^deposit") then
        addWaypoint(reachDepot)
        addWaypoint(depositItems)
        channel:SendOrangeMessage("Control", "Recorded a deposit items waypoint.")
    elseif text:match("^t") or text:match("^tele") then
        local dir = text:match("^t (.+)") or text:match("^tele (.+)")
        if dir then
            addWaypoint(stand(Self.Position()))
            addWaypoint(teleport(dir))
        end
        floorChangeRecorded = true
        channel:SendOrangeMessage("Control", "Recorded a teleport waypoint.")
    elseif text:match("^ie") or text:match("^endignore") then
        addWaypoint(eignore)
        channel:SendOrangeMessage("Control", "Recorded an EIgnore waypoint.")
    elseif text:match("^i") or text:match("^ignore") then
        addWaypoint(signore)
        channel:SendOrangeMessage("Control", "Recorded an SIgnore waypoint.")
    end
end

local function createChannel() 
    channel = Channel.New("Console", handleChannelMessage, createChannel)
end
createChannel()

------------------------------------------------------------------
---------------------------- PRINT HELP --------------------------
------------------------------------------------------------------

local function printHelp(cmd, desc, alias)
    if alias then
        print(string.format("%s - %s (alias: %s)", cmd, desc, alias))
    else
        print(string.format("%s - %s", cmd, desc))
    end
end

print("Commands:")
printHelp("stand DIR", 'if DIR is left out youll create a stand where you stand. Valid options for DIR are: "north", "east", "south", "west", "southwest", "southeast", "northwest", "northeast"', "s")
printHelp("rope", "create a rope waypoint where you stand", "r")
printHelp("hole", "create a hole waypoint where you stand", "h")
printHelp("ladder", "create a ladder waypoint where you stand")
printHelp("label NAME", "create label with the name NAME", "l")
printHelp("deposit", "create a deposit items waypoint", "d")
printHelp("ignore", "create an SIgnore waypoint", "i")
printHelp("endignore", "create a EIgnore waypoint", "ie")
printHelp("load", "loads your waypoints into the walker")
printHelp("reset", "clears all recorded waypoints")
printHelp("start", "start recording waypoints")
printHelp("stop", "stop recording waypoints (you can resume where you left off with start)")