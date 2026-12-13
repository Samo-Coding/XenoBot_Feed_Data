--[[
╒═════════════════════════════════════════════════════════════════════╕
│Port Hope Hydras by iScripts                                         │
│Level 150+                                                           │
│Master Sorcerer & Elder Druid                                        │
│Version 1.0                                                          │
├─────────────────────────────────────────────────────────────────────┤
│ -- [Contact] --                                                     │
│Skype: jelledb412                                                    │
│Xenobot PMs: Xeromex                                                 │                                                      
│http://forums.xenobot.net/showthread.php?17304                       │  
╘═════════════════════════════════════════════════════════════════════╛
 
 
 
═════════════════════════════════════[ Settings ]══════════════════════════════════════════╕]]
-- [Spawns] --                                                                             │
local SouthSpawn = true          -- Do you want to go to this spawn?                       │
--─────────────────────────────────────────────────────────────────────────────────────────┤
-- [Potions] --                                                                            │
local ManaPotID = 237             -- What Item ID has your mana potion?                    │                      
local ManaPotPrice = 80           -- How many gold coins cost your mana potion?            │
local MinManaPot = 75             -- How many mana potions needs the bot to leave the cave?│
local MaxManaPot = 180            -- How many mana potions needs the bot to buy?           │
local UseSD = true                -- You want to use SD or spells?                         │
local MinSD = 60                  -- How many SDs needs the bot to leave the cave?         │
local MaxSD = 800                 -- How many SDs needs the bot to buy?                    │
--─────────────────────────────────────────────────────────────────────────────────────────┤
-- [Misc] --                                                                               │
local MinCap = 20                  -- At how many capacity needs the bot to leave?         │
local LogoutStamina = true         -- Logout when 16 hours stamina?                        │
local DoTask = true                -- Do you want to complete the Hydra task?              │
-- The script will open up a chat where you can fill in the amount of Hydra's killed.      │
local UseSofts = true              -- Do you want to refill soft boots?                    │
local ManaToEquip = 90             -- At how many % needs soft boots to be equipped?       │    
local NormalBoots = 813            -- What is the Item ID of your regular boots?(NO BOH)   │
--─────────────────────────────────────────────────────────────────────────────────────────┤
-- [Backpacks] --                                                                          │
local MainBP = "Backpack of Holding" -- What is the name of your main backpack?            │
local LootBP = "Golden Backpack"     -- What is the name of the backpack for items?        │
local GoldBP = "Brocade Backpack"    -- What is the name of the backpack with the gold?    │
--─────────────────────────────────────────────────────────────────────────────────────────┤
-- [Depot] --                                                                              │
local StackDP = 0      -- In which slot does the stackable items need to be deposited?     │
local RaresDP = 1      -- In which slot does the non-stackable items need to be deposited? │
-- Please note that slot 0 is the first slot, slot 1 is the second slot and so on.         │
--─────────────────────────────────────────────────────────────────────────────────────────┤
--[[                                                                                       │
ID     Name                   Price                                                        │
[266]  Health Potion          45gp                                                         │
[236]  Strong Health Potion   100gp                                                        │
[239]  Great Health Potion    190gp                                                        │
[7643] Ultimate Health Potion 310gp                                                        │
[268]  Mana Potion            50 gp                                                        │
[237]  Strong Mana Potion     80gp                                                         │
[238]  Great Mana Potion      120gp                                                        │
[7642] Great Spirit Potion    190gp                                                        │
═══════════════════════════════════════════════════════════════════════════════════════════╛
############################################################################################
################################[*** END OF SETTINGS ***]###################################
############################################################################################]]
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
setTargetingEnabled(true)
setLooterEnabled(true)
HUD.New(23, 10, "[Mage] Port Hope Hydras by iScripts", 81, 200, 81)
HUD.New(23, 26, "Version: 1.0", 81, 200, 81)
HUD.New(23, 42, "User: " .. getUserName(), 81, 200, 81)
HUD.New(20, 74, "[Task Progress]",81,200,81)
local TotalKillHUD = HUD.New(20, 90,"",81,200,81)
local HydraKillCount = 0
function onSpeak(c, msg)
c:SendYellowMessage('You', msg)
if type(tonumber(msg)) == "number" then
c:SendOrangeMessage('Tasker','Okay, so you have killed ' .. msg .. ' Hydras.')
HydraKillCount = msg
Self.ResetCreatureKills("Hydra")
else
c:SendOrangeMessage('Tasker','You must fill in a number!')
end
end
 
if DoTask then
local c = Channel.Open('Tasker', onSpeak, onClose)
c:SendOrangeMessage('Tasker', 'How many Hydras have you killed?')
end
 
function onClose(c)
    print('Closing Chat...')
end
 
function onWalkerSelectLabel(labelname)
-- [CHECKERS] --
if (labelname == "CheckPosition") then
if (Self.DistanceFromPosition(33125, 32839, 7) < 15) then
gotoLabel("checkSupplies")
else
gotoLabel("KeepHunting")
end                  
                       
elseif (labelname == "huntCheck") then
if (Self.Cap() < MinCap) or (Self.ItemCount(ManaPotID) < MinManaPot) or ((UseSD == true) and (Self.ItemCount(3155) < MinSD)) then
gotoLabel("leaveHunt")
else
gotoLabel("keepHunting")
end
Walker.Start()
                       
elseif (labelname == "midCheck") then
Walker.Stop()
if(Self.Cap() < MinCap) or (Self.ItemCount(ManaPotID) < MinManaPot) or (UseSD and Self.ItemCount(3155) < MinSD) then
gotoLabel("leaveHunt")
else
Walker.Start()
end
Walker.Start()
                       
elseif (labelname == "checkAll") then
local manacheck = (MaxManaPot-20)
Walker.Stop()
if (Self.ItemCount(ManaPotID) < MaxManaPot) or (UseSD and Self.ItemCount(3155) < MaxSD) then
gotoLabel("getSupplies")
end
Walker.Start()
                       
elseif (labelname == "checkSupplies") then
if (Self.ItemCount(ManaPotID) < MaxManaPot) or (UseSD and Self.ItemCount(3155) < MaxSD) then
gotoLabel("getSupplies")
end
                       
elseif (labelname == "checkSoft") then
if (Self.ItemCount(6530) > 0) and (UseSofts == true) then
print("Renewing Soft Boots")
else
gotoLabel("noSoft")
end
                       
-- [SPAWN CHECK] --
elseif (labelname == "checkSpawnS") then
Walker.Stop()
if (SouthSpawn == true) then
Walker.Start()
else
gotoLabel("skipSpawnS")
end
Walker.Start()
               
-- [DEPOSITER, REFILLER] --
elseif (labelname == "deposit") then
Walker.Stop()
Self.ReachDepot()
Self.DepositItems({10282,StackDP},
{3029,StackDP},
{3392,StackDP},
{3061,StackDP},
{9058,StackDP},
{3098,RaresDP},
{3370,RaresDP},
{3081,RaresDP},
{3369,RaresDP},
{9302,RaresDP},
{9606,RaresDP},
{4839,RaresDP},
{3079,RaresDP},
{3436,RaresDP})
if (LogoutStamina) and (Self.Stamina() < 960) then
Walker.Stop()
else
Walker.Start()
end

elseif (labelname == "bank") then
local potamount = (MaxManaPot-Self.ItemCount(ManaPotID))*ManaPotPrice
local softamount = (Self.ItemCount(6530)*10000)+350
local sdamount = (MaxSD-Self.ItemCount(3155))*108
Walker.Stop()
Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
if (potamount > 0) then
Self.SayToNpc({"withdraw " .. potamount}, 65)
wait(500)
Self.SayToNpc({"yes"}, 65)
wait(500)
end
if UseSD == true then
if (sdamount > 1) then
wait(1000)
Self.SayToNpc({"withdraw " .. sdamount}, 65)
wait(500)
Self.SayToNpc({"yes"}, 65)
end
end
                           
if (softamount > 351) then
wait(1500)
Self.SayToNpc({"withdraw " .. softamount}, 65)
wait(500)
Self.SayToNpc({"yes"}, 65)
end
if DoTask then
if Self.GetCreatureKills("Hydra") + HydraKillCount >= 650 then
Self.SayToNpc({"withdraw 400", "yes"}, 65)
end
end
Walker.Start()
elseif (labelname == "buyPotions") then
Walker.Stop()
Self.SayToNpc({"hi", "trade"}, 65)
wait(1000)
if (Self.ItemCount(ManaPotID) < MaxManaPot) then
BuyItems(ManaPotID, MaxManaPot)
wait(500)
end
Walker.Start()
elseif (labelname == "checkforSD") then
if UseSD then
Walker.Start()
else
gotoLabel("noSD")
end

elseif (labelname == "buySD") then
Walker.Stop()
Self.SayToNpc({"hi", "trade"}, 65)
wait(1000)
if (Self.ItemCount(3155) < MaxSD) then
BuyItems(3155, MaxSD)
wait(500)
end
Walker.Start()

elseif (labelname == "resetBP") then
Walker.Stop()
Self.CloseContainers()
Self.OpenMainBackpack():OpenChildren(LootBP, GoldBP)
wait(1000)
Container.Minimize(MainBP)
wait(890)
Container.Minimize(LootBP)
wait(900)
Container.Minimize(GoldBP)
wait(750,1500)
Walker.Start()
wait(500)

elseif (labelname == "tankMana") then
repeat
Self.UseItemWithMe(ManaPotID)
until Self.ManaPercent() > 80

elseif (labelname == "checkKills") then
if DoTask then
if Self.GetCreatureKills("Hydra") + HydraKillCount >= 650 then
gotoLabel("goPortHope")
else
gotoLabel("goHunt")
end
else
gotoLabel("goHunt")
end

elseif (labelname == "GrizzlyAdams") then
Self.SayToNpc({"Hi", "task", "promotion","tasks", "hydras", "yes"}, 65)
HydraKillCount = 0
Self.ResetCreatureKills("Hydra")
elseif (labelname == "checkBossPos") then
Self.Step("south")
Walker.Stop()
wait(1500)
if (Self.Position().y == 32881) and (Self.Position().x == 32920) then
alert()
print("Something went wrong, you can't reach the boss!")
gotoLabel("BossFailed")
end
wait(1000)
Walker.Start()					
end
end
------------------------------- Modules -------------------------------------------
Self.ManaPercent = function ()
    return math.abs(Self.Mana() / (Self.MaxMana() * 0.01))
end
Module.New('equip softs', function(module)
if UseSofts then
    if (Self.ManaPercent() <= ManaToEquip) and (Self.Feet().id ~= 3549) and (Self.ItemCount(6529) > 0) then
        Self.Equip(6529, "feet")
        module:Delay(1000)
    elseif (Self.ManaPercent() >= ManaToEquip) or (Self.Feet().id == 6530) and (Self.Feet().id ~= NormalBoots) then
        Self.Equip(NormalBoots, "feet")
        module:Delay(1000)
    end
end
end)
 
Module.New('vial-dropper', function()
local vialContainer = Container.GetFirst()
while vialContainer:isOpen() do
        if vialContainer:CountItemsOfID(flaskID) > 0 then
                break
        end
        vialContainer = vialContainer:GetNext()
        end
        if Self.Cap() < 200 or vialContainer:EmptySlots() < 5 then
                Self.DropFlasks(Self.Position().x, Self.Position().y, Self.Position().z)
        end
end)
 
Module.New('Kill HUD', function()
if DoTask then
totalkills = Self.GetCreatureKills("Hydra") + HydraKillCount
TotalKillHUD:SetText("You have currently killed " .. totalkills .. "/650 Hydras.")
else
TotalKillHUD:SetText("You are not making the task.")
end
wait(2000)
end)
 
if DoTask then
     function onSpeak(c, msg)
         c:SendYellowMessage('You', msg)
             if type(msg) == "number" then
             c:SendOrangeMessage('Tasker','Okay, so you have killed ' .. msg .. 'Hydras.')
                         HydraKillCount = msg
             Self.ResetCreatureKills("Hydra")
             else
             c:SendOrangeMessage('Tasker','You must fill in a number!')
             end
    end
function onClose(c)
    print('Closing Chat...')
end
 
end
------------------------------- Functions by Forgee -------------------------------
 
function closeBackpacks()
    local displayName = "CloseBackpacks"
    local tmpBP = Container.GetFirst()
    local cascaded = {}
    while tmpBP:isOpen() do
        for spot = 0, tmpBP:ItemCount() do
            local item = tmpBP:GetItemData(spot)
            if item.id == tmpBP:ID() then
                table.insert(cascaded, tmpBP:ID())
                tmpBP = tmpBP:GetNext()
            end
        end
        tmpBP = Container.GetFirst()
        if not table.contains(cascaded, tmpBP:ID()) or tmpBP:ItemCount() == 0 then -- Backpack is main or last cascaded. Closing...
            Self.UseItem(tmpBP:ID())
            wait(500, 900)
        end
        if #cascaded > 0 then -- Any cascaded backpacks?
            for i = 1, #cascaded do
                if tmpBP:ID() == cascaded[i] then -- Found cascaded backpack.
                    if tmpBP:ItemCount() > 0 then -- Backpack contains atleast one item, check for another bp.
                        for spot = 0, tmpBP:ItemCount() do
                            local item = tmpBP:GetItemData(spot)
                            if item.id == tmpBP:ID() then -- Found anoter cascade bp, opening...
                                tmpBP:UseItem(spot, true)
                                break
                            end
                        end
                    end
                end
            end
        end
        wait(500, 900)
        tmpBP = Container.GetFirst() -- Get a new bp to check.
        if tmpBP:ID() == 0 then -- No more open backpacks.
            print("All backpacks were successfully closed.")
        end
    end
    return true
end
 
function openBackpacks(...)
    local displayName = "OpenBackpacks"
    local backpacks = {...}
    Self.UseItem(Self.Backpack().id) -- Open main backpack.
    print("Opening main backpack.")
    wait(500, 900)
    main = Container.GetFirst()
    if #backpacks > 0 then
        for i = 1, #backpacks do
            if type(backpacks[i]) == 'table' then -- Is parent container specified?
                tmpBP = Container.GetByName(backpacks[i][1])
                for spot = 0, tmpBP:ItemCount() do
                    item = tmpBP:GetItemData(spot)
                    if item.id == backpacks[i][2] then
                        tmpBP:UseItem(spot)
                        print("Opening backpack from list. " .. backpacks[i][1] .. ", " .. backpacks[i][2])
                        wait(500, 800)
                    end
                end
            else -- If there is no parent specified we will use the main bp.
                for spot = 0, main:ItemCount() do
                    item = main:GetItemData(spot)
                    if item.id == backpacks[i] then
                        main:UseItem(spot)
                        print("Opening backpack from list, " .. backpacks[i])
                        wait(500, 800)
                    end
                end
            end
        end
        local indexes = Container.GetIndexes()
        for i = 1, #indexes do
            if type(backpacks[i]) == "table" then
                if Container.GetFromIndex(indexes[i]):ID() ~= backpacks[i][1] then
                    return false
                end
            else
                if Container.GetFromIndex(indexes[i]):ID() ~= backpacks[i] then
                    return false
                end
            end
        end
        return true
    end
end
 
function getOpenBackpacks()
    local indexes = Container.GetIndexes() -- Find index for all open backpacks
    local open = {} -- Create a place to store our open backpacks
    for i = 1, #indexes do -- Search all open backpacks
        tmpBP = Container.GetFromIndex(indexes[i])
        table.insert(open, tmpBP:ID()) -- Store this backpack
    end
    return open -- Return found backpacks
end
 
function resetBackpacks(tries)
    setWalkerEnabled(false)
    local open = getOpenBackpacks() -- Save a list of open backpacks
    local tries = 3 -- Give the script 3 tries to achieve a successful reset.
    repeat
        closeBackpacks() -- Close all backpacks
        wait(600, 800) -- wait a little bit
        local reopen = openBackpacks(unpack(open)) -- I store the return from openBackpacks, true if successfull, false otherwise
        if tries == 0 then -- Check how many tries function has left
            print("BackpackReset failed!") -- Tell the user reset has failed
            return false
        end
        tries = tries - 1 -- One try has been spent
    until reopen -- If reopen is true it means all backpacks were opened successfully and function is done
    print("BackpackReset was successfull!") -- Tell user reset was successful
    setWalkerEnabled(true)
    return true
end
 
function SellItems(item) -- item = item ID
        wait(300, 1700)
        Self.ShopSellItem(item, Self.ShopGetItemSaleCount(item))
        wait(900, 1200)
end
 
function BuyItems(item, count) -- item = item id, count = how many you want to buy up to
        wait(900, 1200)
        if (Self.ItemCount(item) < count) then
        Self.ShopBuyItem(item, (count-Self.ItemCount(item)))
        wait(200, 500)
        end
end
 
Self.ReachDepot = function (tries)
        local tries = tries or 3
        Walker.Stop()
        local DepotIDs = {3497, 3498, 3499, 3500}
        local DepotPos = {}
        for i = 1, #DepotIDs do
                local dps = Map.GetUseItems(DepotIDs[i])
                for j = 1, #dps do
                        table.insert(DepotPos, dps[j])
                end
        end
        local function gotoDepot()
                local pos = Self.Position()
                print("Depots found: " .. tostring(#DepotPos))
                for i = 1, #DepotPos do
                        location = DepotPos[i]
                        Self.UseItemFromGround(location.x, location.y, location.z)
                        wait(1000, 2000)
                        if Self.DistanceFromPosition(pos.x, pos.y, pos.z) >= 1 then
                                wait(5000, 6000)
                                if Self.DistanceFromPosition(location.x, location.y, location.z) == 1 then
                                        Walker.Start()
                                        return true
                                end
                        else
                                print("Something is blocking the path. Trying next depot.")
                        end
                end
                return false
        end
       
        repeat
                reachedDP = gotoDepot()
                if reachedDP then
                        return true
                end
                tries = tries - 1
                sleep(100)
                print("Attempt to reach depot was unsuccessfull. " .. tries .. " tries left.")
        until tries <= 0
 
        return false
end
 
Map.GetUseItems = function (id)
    if type(id) == "string" then
        id = Item.GetID(id)
    end
    local pos = Self.Position()
        local store = {}
    for x = -7, 7 do
        for y = -5, 5 do
            if Map.GetTopUseItem(pos.x + x, pos.y + y, pos.z).id == id then
                itemPos = {x = pos.x + x, y = pos.y + y, z = pos.z}
                                table.insert(store, itemPos)
            end
        end
    end
    return store
end