 -- Items that have no NPC value or should have their own value can be added here
local customValues = {
    --Template: [ID] = value
 
    [19083] = 150000, -- silver raid token
}
 
-- Items that should not be displayed can be added here
local disabledItems = {"amphora", "arrow", "axe", "banana skin", "banana", "battle axe", "battle shield", "beetroot", "blank rune", "blue rose", "blue tapestry", "blueberry", "bolt", "bone club", "bone shield", "bone sword", "bone", "bottle", "bowl of glooth soup", "bowl", "brass helmet", "brass legs", "brass shield", "bread", "broom", "brown bread", "brown flask", "brown mushroom", "bulb of garlic", "bunch of wheat", "burst arrow", "candlestick", "candy cane", "cape", "carrot", "chain armor", "chain helmet", "chain legs", "cheese", "cherry", "cleaver", "closed trap", "coat", "coconut", "coloured egg", "combat knife", "concentrated demonic blood", "cookie", "copper shield", "corncob", "crowbar", "crystalline arrow", "cucumber", "dagger", "deepling filet", "dirty fur", "doublet", "dragon ham", "drill bolt", "earth arrow", "egg", "envenomed arrow", "fish tail", "fish", "fishing rod", "flaming arrow", "flash arrow", "fur bag", "glooth sandwich", "glooth spear", "glooth steak", "gold coin", "grapes", "grave flower", "green tapestry", "green tunic", "ham", "hand axe", "hatchet", "haunch of boar", "hunting spear", "inkwell", "insectoid eggs", "jalapeño pepper", "katana", "knife", "lamp", "leather armor", "leather boots", "leather helmet", "leather legs", "longsword", "lute", "lyre", "mace", "machete", "mango", "meat", "melon", "mirror", "mouldy cheese", "mushroom pie", "onyx arrow", "orange", "orichalcum pearl", "panpipes", "party hat", "party trumpet", "pear", "pick", "piece of iron", "piercing bolt", "pirate bag", "pitchfork", "plate shield", "plate", "plum", "poison arrow", "potato", "power bolt", "prismatic bolt", "pumpkin", "rapier", "raspberry", "rat cheese", "red apple", "red rose", "roll", "rolling pin", "rope", "royal spear", "rum flask", "sabre", "sandals", "saw", "scale armor", "scarf", "scroll", "scythe", "shiver arrow", "short sword", "shovel", "sickle", "simple arrow", "simple dress", "simple fanfare", "skull candle", "skull", "small axe", "small blue pillow", "small pitchfork", "small stone", "small white pillow", "sniper arrow", "soft cheese", "soldier helmet", "spear", "spellbook", "staff", "steel shield", "strawberry", "studded armor", "studded club", "studded helmet", "studded legs", "studded shield", "swampling club", "sword", "tarsal arrow", "tomato", "torch", "viking helmet", "viper star", "vortex bolt", "war drum", "watch", "waterskin", "white mushroom", "wooden flute", "wooden hammer", "wooden shield", "wooden spoon", "worm", "yellow pillow"}
 
-- Do you want to show the amount of the looted item next to the icon?
local showAmount = true
 
-------------------------
-------------------------
--  DO NOT EDIT BELOW  --
-------------------------
-------------------------
 
local itemExceptions = {
    ["cookies"] = "cookie",
    ["mushroom pies" ] = "mushroom pie",
    ["gooey masses" ] = "gooey mass",
}
 
local pluralExceptions = {
    {"knives", "knife"},
    {"pieces of *", "piece of "},
    {"*pieces of", "piece of "},
    {"bunches of *", "bunch of "},
    {"haunches of *", "haunch of "},
    {"flasks of *", "flask of "},
    {"veins of *", "vein of "},
    {"bowls of *", "bowl of "},
    {"sandwiches", "sandwich"}
}
 
local pluralEndings = {
    {"che", "ch"},
    {"she", "sh"},
    {"ie", "y"},
    {"ve", "fe"},
    {"oe", "o"},
    {"ze", "z"}
}
 
function string:explode(div)
    if (div == '') then
        return false
    end
    local pos, arr = 0, {}
    for st, sp in function() return string.find(self, div, pos, true) end do
        table.insert(arr, string.sub(self, pos, st - 1))
        pos = sp + 1
    end
    table.insert(arr, string.sub(self, pos))
    for i = 1, #arr do
        arr = arr:trim()
    end
    return arr
end
 
function sortTableByKeys(t, f)
    local a = {}
    for n in pairs(t) do
        table.insert(a, n)
    end
    table.sort(a, f)
    local i = 0
    local iter = function ()
        i = i + 1
        if type(a) == "nil" then
            return nil
        else
            return a, t[a]
        end
    end
    return iter
end
 
local creaturesKilled = {}
function _LootMessageProxy(proxy, message)
    if not message:find(": nothing") then
        local dimensionsHUD = HUD.GetMainWindowDimensions()
 
        for i = 1, #creaturesKilled do
            local creatureLoot = creaturesKilled
            creaturesKilled[3]:Destroy()
            for j = #creatureLoot[2], 1, -1 do
                local item = creatureLoot[2][j]
                creaturesKilled[4][#creaturesKilled[2] - j]:Destroy()
                if showAmount and item.amount > 1 then
                    creaturesKilled[5][#creaturesKilled[2] - j]:Destroy()
                end
            end
        end
 
        if creaturesKilled[math.floor(dimensionsHUD.gamewindowh/50)] then
            table.remove(creaturesKilled, 1)
        end
 
        local creature = message:match("Loot of .*:")
        local message = message:gsub("Loot of .*:", "")
        local message = message:lower()
        local messageSplit = message:explode(", ")
 
        local temp_itemsLooted = {}
        for i = 1, #messageSplit do
            local split = messageSplit
 
            local amount = tonumber(split:match("^(%d+)"))
            if amount then
                split = split:gsub("^%d+ ", "")
                if itemExceptions[split] then
                    split = split:gsub(split, itemExceptions[split])
                else
                    for j = 1, #pluralExceptions do
                        local pluralException = pluralExceptions[j]
                        if split:find(pluralException[1]) then
                            split = split:gsub(pluralException[1], pluralException[2])
                            break
                        end
                    end
                    if split:find("s$") then
                        split = split:sub(1, -2)
                        for j = 1, #pluralEndings do
                            local pluralEnding = pluralEndings[j]
                            if split:find(pluralEnding[1].."$") then
                                split = split:gsub(pluralEnding[1].."$", pluralEnding[2])
                                break
                            end
                        end
                    end
                end
            end
 
            amount = amount and amount or 1
            split = split:gsub("^a ", "")
            split = split:gsub("^an ", "")
 
            if not table.contains(disabledItems, split) then
                local itemID = Item.GetID(split)
                if itemID > 0 then
                    if not temp_itemsLooted[itemID] then
                        temp_itemsLooted[itemID] = amount
                    else
                        temp_itemsLooted[itemID] = temp_itemsLooted[itemID] + amount
                    end
                end
            end
        end
 
        local temp2_itemsLooted = {}
        for itemID, itemAmount in pairs(temp_itemsLooted) do
            local value = customValues[itemID] and customValues[itemID] or Item.GetValue(itemID)
            local totalValue = itemAmount * value
            while temp2_itemsLooted[totalValue] do totalValue = totalValue + 1 end
            temp2_itemsLooted[totalValue] = {id = itemID, value = value, amount = itemAmount}
        end
 
        local itemsLooted = {}
        for totalValue, itemData in sortTableByKeys(temp2_itemsLooted) do
            itemsLooted[#itemsLooted + 1] = itemData
        end
 
        if #itemsLooted > 0 then
            creaturesKilled[#creaturesKilled+1] = {creature, itemsLooted}
        end
 
        for i = 1, #creaturesKilled do
            local creatureLoot = creaturesKilled
            creaturesKilled[3] = HUD.New(dimensionsHUD.gamewindowx + dimensionsHUD.gamewindoww + 10, ((i - 1) * 50) + 10, creaturesKilled[1], 102, 102, 255)
            creaturesKilled[4], creaturesKilled[5] = {}, {}
            for j = #creatureLoot[2], 1, -1 do
                local item = creatureLoot[2][j]
                creaturesKilled[4][#creaturesKilled[2] - j] = HUD.New(((#creaturesKilled[2] - j) * 40) + dimensionsHUD.gamewindowx + dimensionsHUD.gamewindoww + 12, ((i - 1) * 50) + 23, item.id, 255, 255, 255)
                creaturesKilled[4][#creaturesKilled[2] - j]:SetItemSize(32)
                creaturesKilled[4][#creaturesKilled[2] - j]:SetItemCount(item.amount)
                if showAmount and item.amount > 1 then
                    creaturesKilled[5][#creaturesKilled[2] - j] = HUD.New(((#creaturesKilled[2] - j) * 40) - 1 + dimensionsHUD.gamewindowx + dimensionsHUD.gamewindoww + 12, ((i - 1) * 50) + 44, ((item.amount and item.amount > 0) and tostring(item.amount) or "?"), 255, 255, 255)
                end
            end
        end
    end
end
 
LootMessageProxy.OnReceive("LootMessageProxy", _LootMessageProxy)