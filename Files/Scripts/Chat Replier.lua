Alarm              = false -- Play an alarm when you receive a message that's likely for you?
Reply              = true  -- Automatically reply to messages that are likely for you?
ReplyLimit         = 3     -- Maximum number of replies per player.
MinLevelForReply   = 10    -- Won't reply or log messages from players below this level.
MaxPlayersOnScreen = 2     -- If the number of other players on the screen is higher than this we will not reply to local messages
MinResponseTime    = 1500
MaxResponseTime    = 3000
DefaultResponses   = {"BR?", "hmm..", "?", "what?", "I am here bro", "Relax"}

-- TheySay list case-insensitive prefixes, exact matches aren't required.
SpecificResponses =
{
	{TheySay = {"hi", "Here", "ey", "Ey", "hello", "hey"}, WeRespond = {"hi", "hello", "Hello", "ghaz"}},
	{TheySay = {"kill", "dont", "don't", "mine", "my", "me"}, WeRespond = {"sry", "sorry"}},
	{TheySay = {"bot", "cheat"}, WeRespond = {"i no cheat", "u bot?", "no bot", "lol no", "no", "LOL!!!"}},
	{TheySay = {"long", "how long"}, WeRespond = {"few hours", "long", "very long"}},
	{TheySay = {"first", "me first", "im first", "i'm first"}, WeRespond = {"?", "no", "what?", "really?"}},
	{TheySay = {"?"}, WeRespond = {"im here", "me hunt", "me first", "not leaving"}},
	{TheySay = {"leave"}, WeRespond = {"no", "no leave", "no bully"}},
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


-- We want the user to be able to toggle alarms and replies on/off via a channel.
local function channelMessageHandler(channel, msg)
	local msg = msg:lower()

	if msg == "+reply" then
		Reply = true
		channel:SendYellowMessage("Control", "Replies enabled.")
	elseif msg == "-reply" then
		Reply = false
		channel:SendYellowMessage("Control", "Replies disabled.")
	elseif msg == "+alarm" then
		Alarm = true
		channel:SendYellowMessage("Control", "Alarm enabled.")
	elseif msg == "-alarm" then
		Alarm = false
		channel:SendYellowMessage("Control", "Alarm disabled.")
	end
end

local channel = Channel.New("Chat Log", channelMessageHandler)

-- Print a help message after creating the channel.
channel:SendYellowMessage("Control", "In this channel all incoming messages will be logged.")
channel:SendYellowMessage("Control", "The following commands are available:")
channel:SendYellowMessage("Control", '"+reply" enables replies.')
channel:SendYellowMessage("Control", '"-reply" disables replies.')
channel:SendYellowMessage("Control", '"+alarm" enables alarms.')
channel:SendYellowMessage("Control", '"-alarm" disables alarms.')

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
