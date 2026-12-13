MESSAGE= {
    text='| CASINO HOUSE WITH AUTO INVITER ON |    | MIN 5 CC MAX 200 CC / 95 % PAYOUT |',
    delay=20000 -- +/- 2s
}

PLAYER_POS = {-2,0}
DICE_POS = {0,1}
PAYOUT_POS = {-1,1}
ACCEPT_POS = {-1,0}

BetCashBP = "camouflage backpack"
MoneyBP = "orange backpack"
Bet = {
  Value = 0,
  min = 5,
  max = 100
}
payo = 0.95
Module.New("OpenMainBP", function(module)
  while #Container.GetAll() < 2 do
    Container:Close()
    Self.Say("Starting Cassino.. please wait.")
    wait(500)
    Self.UseItemFromGround(Self.Position().x, Self.Position().y, Self.Position().z)
    Self.OpenMainBackpack(minimize)
    Self.Say("/cast on")
    wait(500)
    Self.Say("Cassino started succesful.")
    wait(100)
  end
end)
LocalSpeechProxy.OnReceive("DanceStatus", function(proxy, mtype, speaker, level, text)
  lowertext = string.lower(text)
  if speaker == Gambler_Name and text:lower() == "items" then
    Self.PrivateMessage(speaker, "No accept items now.")
    LastMessage = os.time()
  elseif speaker == Gambler_Name and text:lower() == "min" then
    Self.PrivateMessage(speaker, "Minimum bet is 50 k.")
    LastMessage = os.time()
  elseif speaker == Gambler_Name and text:lower() == "max" then
    Self.PrivateMessage(speaker, "Maximum bet is 1000k.")
    LastMessage = os.time()
  elseif speaker == Gambler_Name and text:lower() == "bye" then
    Self.PrivateMessage(speaker, "Good Bye.")
    LastMessage = os.time()
  elseif speaker == Gambler_Name and text:lower() == "bb" then
    Self.PrivateMessage(speaker, "Good Bye.")
    LastMessage = os.time()
  elseif speaker == Gambler_Name and text:lower() == "info" then
    Self.PrivateMessage(speaker, "MIN [5cc] MAX [100cc] [PAYOUT 95%] [CAST ON]")
    LastMessage = os.time()
  end
end)
cashposx = Self.Position().x
cashposy = Self.Position().y
cashposz = Self.Position().z
Players = {}
Rolls = {}
cc = 3043
Balance = 0
Gambler_Name = ""
money = Self.ItemCount(cc)
cash = Self.ItemCount(cc)
Players = {}
Rolls = {}
AntiSpamTimer = os.clock()
function AntiSpam(message, type)
  if os.difftime(os.clock(), AntiSpamTimer) >= 1.5 then
    Self.Speak(message, type)
    AntiSpamTimer = os.clock()
  end
end
channel = Channel.New("Dice Script", onSpeak, onClose)
Module.New("Casino_Turn", function(Mod)
  Casino_Loaded = true
  if Casino_Loaded then
    Player_Detected = false
    for name, creature in Creature.iPlayers(2) do
      if creature:Position().x == Self.Position().x+PLAYER_POS[1] and creature:Position().y == Self.Position().y + PLAYER_POS[2] and creature:Position().z == Self.Position().z then
        Player_Detected = true
        if Gambler_Name ~= creature:Name() and not table.contains(Players, Gambler_Name) then
          table.insert(Players, Gambler_Name)
          for i = 1, #Players do
            print(Players[i])
          end
        end
        Gambler_Name = creature:Name()
        if creature:Position().x < Self.Position().x then
          cashposx = Self.Position().x
          cashposy = Self.Position().y
          cashposz = Self.Position().z
          if Self.LookDirection() ~= WEST then
            Self.Turn(WEST)
          end
          break
        end
        if creature:Position().x < Self.Position().x then
          cashposx = Self.Position().x
          cashposy = Self.Position().y
          cashposz = Self.Position().z
          if Self.LookDirection() ~= WEST then
            Self.Turn(WEST)
          end
          break
        end
        if creature:Position().y < Self.Position().y then
          if Self.LookDirection() ~= WEST then
            Self.Turn(WEST)
          end
          break
        end
        if creature:Position().y > Self.Position().y and Self.LookDirection() ~= SOUTH then
          Self.Turn(WEST)
        end
        break
      end
    end
    if not Player_Detected then
      Balance = Balance
      if Self.LookDirection() ~= WEST then
        yellDelay = os.time()
        Self.Turn(WEST)
        Balance = Balance
      end
    end
  end
  Mod:Delay(700)
end)
EffectMessageProxy.OnReceive("DiceSignal", function(proxy, message, x, y, z)
  roll = string.match(message, Self.Name() .. " rolled a (.+).")
  if roll then
    dice = Signal.New("Dice")
    dice:Send(roll)
  end
end)
Module.New("Check-Bet", function(mod)
  BetBP = Container.New(BetCashBP)
  CashBP = Container.New(MoneyBP)
  if Map.GetTopMoveItem(cashposx+ACCEPT_POS[1], cashposy+ACCEPT_POS[2], cashposz).id == cc and not withdraw and not Casher then
    Casher = true
    d = Map.GetTopMoveItem(cashposx, cashposy, cashposz).count
    Map.PickupItem(cashposx+ACCEPT_POS[1], cashposy+ACCEPT_POS[2], cashposz, BetBP:Index(), 0)
    wait(500 + Self.Ping())
    Bet.Value = BetBP:CountItemsOfID(cc)
    Balance = Balance + Bet.Value
    repeat
      BetBP:MoveItemToContainer(0, CashBP:Index(), 19)
    until BetBP:CountItemsOfID(cc) == 0
    AntiSpam("Balance: " .. Balance * 0.01 .. "kk.", SPEAK_SAY)
    channel:SendOrangeMessage("DiceLog", "Bot added " .. Bet.Value * 0.01 .. "kk on " .. Gambler_Name .. "'s balance and its " .. Balance * 0.01 .. "kk.")
    wait(300 + Self.Ping())
    Casher = false
    Bet.Value = 0
  end
end)
LocalSpeechProxy.OnReceive("withdraw", function(proxy, mtype, speaker, level, text)
  if not Casher and not withdraw and speaker:lower() == Gambler_Name:lower() and Balance ~= 0 and not withdraw and not Bett and not Casher and (text:lower() == "pay" or text:lower() == ">" or text:lower() == "payout" or text:lower() == "payo" or text:lower() == "withdraw" or text:lower() == "<" and not withdraw) then
    withdraw = true
    channel:SendRedMessage("DiceLog", "Moving " .. Balance .. " Crystal Coins onto " .. Gambler_Name .. "'s locker.")
    repeat
      if CashBP:CountItemsOfID(cc) > 1 then
        if Balance >= 100 then
          lalunia = Self.ItemCount(cc)
          dupcia = CashBP:GetItemData(1)
          for _, value in pairs(dupcia) do
            if value == cc then
              CashBP:MoveItemToGround(1, cashposx+PAYOUT_POS[1], cashposy+PAYOUT_POS[2], cashposz, 100)
            end
          end
          if lalunia - Self.ItemCount(cc) == 100 then
            Balance = Balance - 100
          else
            Balance = Balance
          end
        else
          Self.DropItem(cashposx+PAYOUT_POS[1], cashposy+PAYOUT_POS[2], cashposz, cc, Balance)
          Balance = 0
        end
      else
        CashBP:GoBack()
        wait(1000)
      end
    until Balance == 0
    AntiSpam("Balance " .. Balance .. ".", SPEAK_SAY)
    wait(2000)
    withdraw = false
  end
end)
Module.New("openNextBackpack", function(m)
  for c = 0, #Container.GetAll() - 1 do
    cont = Container.New(c)
    if cont:EmptySlots() == 0 and Item.isContainer(cont:GetItemData(cont:ItemCapacity() - 1).id) then
      cont:UseItem(cont:ItemCapacity() - 1, true)
    end
  end
  m:Delay(400)
end)
LocalSpeechProxy.OnReceive("BalanceRolls", function(proxy, mtype, speaker, level, text)
  if speaker == Gambler_Name and (text:lower() == "h" or text:lower() == "l") and Balance < Bet.min then
    AntiSpam("Your bet is too low.")
  end
  if speaker == Gambler_Name and (text:lower() == "h" or text:lower() == "l") and Balance > Bet.max then
    AntiSpam("Your bet is too high.")
  end
  if speaker == Gambler_Name and ValidBet and not Casher then
    print(playerBet .. " playerBet " .. "playerType " .. playerType)
    if playerType:lower() == "h" and playerBet / 1 >= Bet.min and playerBet / 1 <= Bet.max and Balance ~= 0 and playerBet / 1 <= Balance and ValidBet == true and not Bett and not withdrawthen then
      Bett = true
      Self.UseItemFromGround(Self.Position().x+DICE_POS[1], Self.Position().y+DICE_POS[2], Self.Position().z)
      Signal.OnReceive("Dice", function(signal, data)
        if (data == "4" or data == "5" or data == "6") and playerType:lower() == "h" and playerBet / 1 >= Bet.min and not withdraw then
          Balance = math.floor(Balance + playerBet / 1 * payo)
          AntiSpam("[+" .. math.floor(playerBet * payo) .. "] Balance: " .. Balance * 0.01 .. " kk.", SPEAK_SAY)
          channel:SendYellowMessage("DiceLog", Gambler_Name .. ": " .. playerType .. " . Bet: " .. playerBet .. " Won:" .. playerBet .. " Balance = " .. Balance * 1)
          Bett = false
        else
          Bett = true
          Balance = math.floor(Balance - playerBet / 1)
          AntiSpam("[-" .. playerBet .. "] Balance: " .. Balance * 0.01 .. " kk.", SPEAK, SAY)
          channel:SendOrangeMessage("DiceLog", Gambler_Name .. ": " .. playerType .. " . Bet: " .. playerBet .. " Lost:" .. playerBet .. " Balance = " .. Balance * 1)
          Bett = false
        end
      end)
    elseif playerType:lower() == "l" and playerBet / 1 >= Bet.min and playerBet / 1 <= Bet.max and playerBet / 1 <= Balance and Balance ~= 0 and ValidBet == true and not Bett and not withdraw then
      Bett = true
      Self.UseItemFromGround(Self.Position().x+DICE_POS[1], Self.Position().y+DICE_POS[2], Self.Position().z)
      Signal.OnReceive("Dice", function(signal, data)
        if (data == "1" or data == "2" or data == "3") and playerType:lower() == "l" and playerBet / 1 >= Bet.min and not withdraw then
          Balance = math.floor(Balance + playerBet / 1 * payo)
          AntiSpam("[+" .. math.floor(playerBet * payo) .. "] Balance: " .. Balance * 0.01 .. " kk.", SPEAK_SAY)
          channel:SendYellowMessage("DiceLog", Gambler_Name .. ": " .. playerType .. " . Bet: " .. playerBet / 1.2 .. " Won:" .. playerBet * 0.8 .. " Balance = " .. Balance * 1)
          Bett = false
        else
          Bett = true
          Balance = math.floor(Balance - playerBet / 1)
          AntiSpam("[-" .. playerBet .. "] Balance: " .. Balance * 0.01 .. " kk.", SPEAK_SAY)
          channel:SendOrangeMessage("DiceLog", Gambler_Name .. ": " .. playerType .. " . Bet: " .. playerBet .. " Lost:" .. playerBet .. " Balance = " .. Balance * 1)
          Bett = false
        end
      end)
    end
  elseif speaker == Gambler_Name and not ValidBet then
    if text:lower() == "h" and Balance >= Bet.min and Balance <= Bet.max and not Bett and not withdraw then
      Bett = true
      Self.UseItemFromGround(Self.Position().x+DICE_POS[1], Self.Position().y+DICE_POS[2], Self.Position().z)
      Signal.OnReceive("Dice", function(signal, data)
        if (data == "4" or data == "5" or data == "6") and text:lower() == "h" then
          Balance = math.floor(Balance + Balance * payo)
          AntiSpam("[+" .. Balance * 0.01 .. "] Balance: " .. Balance * 0.01 .. " kk.", SPEAK_SAY)
          channel:SendYellowMessage("DiceLog", Gambler_Name .. ": " .. text:upper() .. " . Bet: " .. Balance * 1 .. " Won:" .. Balance * 1 .. " Balance = " .. Balance * 1)
          Bett = false
        else
          Bett = true
          cash = money + Balance
          AntiSpam("Balance: 0 kk.", SPEAK, SAY)
          Balance = 0
          channel:SendOrangeMessage("DiceLog", Gambler_Name .. ": " .. text:upper() .. " . Bet: " .. Balance * 0.01 .. " Lost:" .. Balance * 0.01 .. " Balance = 0")
          Bett = false
        end
      end)
    elseif text:lower() == "l" and Balance >= Bet.min and Balance <= Bet.max and not Bett and not withdraw then
      Bett = true
      Self.UseItemFromGround(Self.Position().x+DICE_POS[1], Self.Position().y+DICE_POS[2], Self.Position().z)
      Signal.OnReceive("Dice", function(signal, data)
        if (data == "1" or data == "2" or data == "3") and text:lower() == "l" then
          Balance = math.floor(Balance + Balance * payo)
          AntiSpam("[+" .. Balance * 0.01 .. "] Balance: " .. Balance * 0.01 .. " kk.", SPEAK_SAY)
          channel:SendYellowMessage("DiceLog", Gambler_Name .. ": " .. text:upper() .. " . Bet: " .. Balance .. " Won:" .. Balance * 0.01 .. " Balance = " .. Balance * 0.01)
          Bett = false
        else
          Bett = true
          AntiSpam("[-" .. Balance * 0.01 .. " kk] Balance: 0 kk.", SPEAK, SAY)
          Balance = 0
          channel:SendOrangeMessage("DiceLog", Gambler_Name .. ": " .. text:upper() .. " . Bet: " .. Balance * 10 .. " Lost:" .. Balance * 1 .. " Balance = 0")
          Bett = false
        end
      end)
    end
  end
end)
LocalSpeechProxy.OnReceive("bet", function(proxy, mtype, speaker, level, text)
  Cyfra = text:match("%d+")
  Litera = text:match("%a+")
  if speaker == Gambler_Name and Cyfra ~= nil and Litera ~= "" then
    Cyfra1 = tonumber(Cyfra) + 0
    if table.isStrIn({
      "l",
      "h",
      "L",
      "H"
    }, Litera) and Cyfra ~= nil then
      if Cyfra1 >= Bet.min * 1 and Cyfra1 <= Bet.max * 1 and Balance >= Cyfra1 / 1 and Litera == "h" or Litera == "l" or Litera == "L" or Litera == "H" and speaker == Gambler_Name then
        ValidBet = true
        playerBet = Cyfra1
        playerType = Litera
        print("valid " .. playerBet .. "valid " .. playerType)
      else
        ValidBet = false
      end
    else
      ValidBet = false
    end
  end
  if Cyfra == nil or Cyfra == 0 and Litera == "" then
    ValidBet = false
  end
end)
LocalSpeechProxy.OnReceive("Balance", function(proxy, mtype, speaker, level, text)
  if speaker == Gambler_Name and text:lower() == "balance" then
    AntiSpam("Balance: " .. Balance * 0.01 .. " kk.", SPEAK_SAY)
  end
end)

Module.New('Advertising', function(mod)
    if not Player_Detected then
        Self.Speak(MESSAGE.text, 2)
    end
    mod:Delay(MESSAGE.delay-2000, MESSAGE.delay+2000)
end)