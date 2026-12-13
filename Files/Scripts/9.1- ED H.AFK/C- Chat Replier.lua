Alarm              = true  --~ Play an alarm when you receive a message that's likely for you?
Reply              = false --~ Automatically reply to messages that are likely for you?
ReplyLimit         = 1     --~ Maximum number of replies per player.
MinLevelForReply   = 10    --~ Won't reply or log messages from players below this level.
MaxPlayersOnScreen = 100   --~ If the number of other players on the screen is higher than this we will not reply to local messages
MinResponseTime    = 1500
MaxResponseTime    = 3000
DefaultResponses   = {"Wait"}
 
-- TheySay list case-insensitive prefixes, exact matches aren't required.
SpecificResponses =
{
    {TheySay = {"Invite", "INVITE", "invite", "Party", "PARTY", "party", "PT", "pt", "Pt", "pT", "inv"}, WeRespond = {"Wait"}},
}
 
---------------------------------------------
-------------- END OF CONFIG ----------------
---------------------------------------------
 
local function selectResponse(text)
    for _, responseData in ipairs(SpecificResponses) do
        for _, prefix in ipairs(responseData["TheySay"]) do
            if text:match("^"..prefix) then
                return responseData["WeRespond"][math.random(1, #responseData["WeRespond"])]
            end
        end
    end
    return DefaultResponses[math.random(1, #DefaultResponses)]
end
 
-- If there's an npc on screen the player might be speaking to it rather than us.
local function npcsOnScreen()
    local count = 0
    for _, _ in Creature.iNpcs(7) do
        count = count + 1
    end
    return count
end
 
-- If there's too many players on screen they might be talking to each others. But we'll let the user configure how many that is too many.
local function playersOnScreen()
    local count = 0
    for name, _ in Creature.iPlayers(7) do
        if name ~= Self.Name() then
            count = count + 1
        end
    end
    return count    
end
 
local function isSafeToReply()
    return (not XenoBot.IsInRealTibia() or npcsOnScreen() == 0) and playersOnScreen() <= MaxPlayersOnScreen
end
 
-- We also filter out low levels as they often are spamming advertisements.
local function isValidSpeaker(name, level)
    return name ~= Self.Name() and level and level > MinLevelForReply
end
 
-- To avoid spamming we set a maximum number of replies per player.
local responseCounter = {}
local function withinReplyLimit(name)
    local repliesAreWithinLimit = (responseCounter[name] or 0) < ReplyLimit
    responseCounter[name] = (responseCounter[name] or 0) + 1
    return repliesAreWithinLimit
end
 
 
local channel = Channel.New("Chat Log", function() end)
 
 
-- Replies to local messages
LocalSpeechProxy.OnReceive("Chat Replier", function(_, msgType, speaker, level, text)
    local level = tonumber(level)
    if msgType == "say" and isValidSpeaker(speaker, level) and isSafeToReply() then
        channel:SendOrangeMessage(speaker .. " [" .. level .. "]", text)
 
        if Alarm then alert() end
 
        if Reply and withinReplyLimit(speaker) then
            local response = selectResponse(text)
            if response then
                wait(MinResponseTime, MaxResponseTime)
                Self.Say(response, 20)
                channel:SendOrangeMessage("You", response)
            end
        end
    end
end)
 
-- Replies to private messages
PrivateMessageProxy.OnReceive("Chat Replier", function (_, speaker, level, text)
    local level = tonumber(level)
    if isValidSpeaker(speaker, level) then
        channel:SendYellowMessage(speaker .. " [" .. level .. "]", text)
        if Alarm then alert() end
 
        if Reply and withinReplyLimit(speaker) then
            local response = selectResponse(text)
            if response then
                wait(MinResponseTime, MaxResponseTime)
                Self.PrivateMessage(speaker, response)
                channel:SendYellowMessage("You", response)
            end
        end
    end
end)