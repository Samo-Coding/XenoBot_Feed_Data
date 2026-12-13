    BetCashBP = "Orange Backpack" 
     MoneyBP = "Blue Backpack" 
Bet = 
{ 
    Value = 0, -- nie konfigurowalne 
    min = 5, -- w cc 10 = 10cc 
    max = 20000, -- w cc  10000 = 3kk 
} 

payo = 0.8 --    1 == 90%  ,  0.8 == 90%  
 yellActive = true 
yellMessage = ("Banco De elera>>>90%payout #Go Jogar?!!!") 

info =  'Min: ' .. Bet.min*10 .. "k. Max: " .. Bet.max*10 .. "k. \nMEUS $*Jogos*$ SAO {High/Low}" 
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
if os.difftime(os.clock(), AntiSpamTimer) >= 1.3 then 
Self.Speak(message, type) 
AntiSpamTimer = os.clock() 
end 
end 
function onSpeak(channel, msg) 
  if msg == 'balance' then 
    channel:SendOrangeMessage('DiceBot', Gambler_Name .. '\'s balance is ' .. Balance) 
  end 
  if msg == 'info' then 
    channel:SendOrangeMessage('DiceBot', "Bet.min = " .. Bet.min) 
    channel:SendOrangeMessage('DiceBot', "Bet.max = " .. Bet.max) 
    channel:SendOrangeMessage('DiceBot', "Gambler_Name = " .. Gambler_Name) 
    channel:SendOrangeMessage('DiceBot', "Balance = " .. Balance) 
  end 
end 
function onClose(channel, msg) 
  print("Leaving channel") 
end 
channel = Channel.New('DiceBot log', onSpeak, onClose) 
Module.New('Casino_Turn', function(Mod) 
  Casino_Loaded = true 
    if (Casino_Loaded) then 
        Player_Detected = false 
  
        for name, creature in Creature.iPlayers(2) do 
  
            if (creature:Position().x == Self.Position().x + 2 and creature:Position().y == Self.Position().y and creature:Position().z == Self.Position().z) then 
                Player_Detected = true 
                    if Gambler_Name ~= creature:Name() and not table.contains(Players, Gambler_Name) then 
                    table.insert(Players, Gambler_Name) 
                    for i = 1, #Players do 
                    print(Players[i]) 
               end 
               end 
  
                Gambler_Name = creature:Name() 
                if (creature:Position().x < Self.Position().x) then 
                  cashposx = Self.Position().x - 1 
                  cashposy = Self.Position().y - 1 
                  cashposz = Self.Position().z 
                    if (Self.LookDirection() ~= WEST) then 
                        Self.Turn(WEST) 
                    end 
                elseif (creature:Position().x > Self.Position().x) then 
                                    cashposx = Self.Position().x + 1 
                                     cashposy = Self.Position().y  - 1 
                                     cashposz = Self.Position().z 
                                        if (Self.LookDirection() ~= EAST) then 


                        Self.Turn(EAST) 
                        welcomemsg = ("[Olá Brother ~~>" .. Gambler_Name .. "<~~\nMIN " .. Bet.min * 10 .. "K MAX " .. Bet.max *10 .. " K \n Fale: Info\n Agora 90% De Pagamento ") 
                                         AntiSpam(welcomemsg, SPEAK_SAY) 

                    end 


                else 
                    if (creature:Position().y < Self.Position().y) then 
                        if (Self.LookDirection() ~= NORTH) then 
                            Self.Turn(NORTH) 
                        end 
                    elseif (creature:Position().y > Self.Position().y) then 
                        if (Self.LookDirection() ~= SOUTH) then 
                            Self.Turn(SOUTH) 
                        end 
                    else 
                        print('Casino: Error. Self character is the potential gambler.') 
                    end 
                end 
                break 
            end 
        end 
        if not (Player_Detected) then 
                          Balance = 0 
            if (Self.LookDirection() ~= SOUTH) then 
              yellDelay = os.time() 
                Self.Turn(SOUTH) 
                Balance = 0 
                   AntiSpam("Quantos Jogaram Hoje ~~> : " .. #Players, SPEAK_SAY) 
            end 
        end 
    end 
    Mod:Delay(700) 
end) 

 EffectMessageProxy.OnReceive("DiceSignal", function(proxy, message, x, y, z) 
roll = string.match(message, Self.Name().." rolled a (.+).") 
if roll then 
dice = Signal.New('Dice') 
dice:Send(roll) 
end 
end) 
Module.New('Check-Bet', function(mod) 

      BetBP = Container.New(BetCashBP) 
      CashBP = Container.New(MoneyBP) 
            if (Map.GetTopMoveItem(cashposx, cashposy, cashposz).id == cc and not withdraw and not Casher) then 
              Casher = true 
             d =  (Map.GetTopMoveItem(cashposx, cashposy, cashposz)).count 
            Map.PickupItem(cashposx, cashposy, cashposz, BetBP:Index(), 0) 
            wait(700 + Self.Ping()) 
                             print(BetBP:CountItemsOfID(cc)) 
                  Bet.Value = BetBP:CountItemsOfID(cc) 
                  Balance   = Balance + Bet.Value 
                  repeat 
                  BetBP:MoveItemToContainer(0, CashBP:Index(), 0) 
                  until 
                    BetBP:CountItemsOfID(cc) == 0 
           --  AntiSpam("Bot added " .. Bet.Value * 10 .. " k to your balance. Your balance is " .. Balance * 10 .. "k.", SPEAK_SAY) 
             channel:SendOrangeMessage('DiceLog', 'Bot added ' .. Bet.Value *10 .. 'k on ' .. Gambler_Name .. '\'s balance and its ' .. Balance *10 .. 'k.') 
             print('Bet Value is ' .. Bet.Value * 10 .. " " .. Gambler_Name .. " balance is " .. Balance * 10) 
             wait(300 + Self.Ping()) 
             Casher = false 
             Bet.Value = 0 
              
end 
end) 
 LocalSpeechProxy.OnReceive('bet', function(proxy, mtype, speaker, level, text) 
  Cyfra = text:match('%d+') 
  Litera = text:match('%a+') 
  if speaker == Gambler_Name and Cyfra ~= nil and Litera ~= "" then 
    Cyfra1 = tonumber(Cyfra) + 0 
    if table.isStrIn({'l', 'h'}, Litera) and Cyfra ~= nil then 
      print(Cyfra1 .. " " .. Litera) 
      if Cyfra1 >= Bet.min * 10 and Cyfra1 <= Bet.max * 10 and Balance >= Cyfra1 / 10 and Litera == "h" or Litera == "l" and speaker == Gambler_Name then 
                ValidBet = true 
                playerBet = Cyfra1 
                playerType = Litera 
                print('valid ' .. playerBet .. 'valid ' .. playerType) 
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
 LocalSpeechProxy.OnReceive('Balance', function(proxy, mtype, speaker, level, text) 
  if speaker == Gambler_Name and text:lower() == 'balance' then 
    AntiSpam('Seu Saldo É ~~>: ' .. Balance *10 .. " K ", SPEAK_SAY) 
  end 
end)
LocalSpeechProxy.OnReceive('BalanceRolls', function(proxy, mtype, speaker, level, text) 
  if speaker == Gambler_Name and ValidBet and not Casher then 
    print(playerBet .. " playerBet " .. "playerType " .. playerType) 
                             
                                      if playerType:lower() == 'h' and playerBet / 10  >= Bet.min and playerBet / 10 <= Bet.max and Balance ~= 0 and playerBet /10 <= Balance and ValidBet == true and not Bett and not withdrawthen then 
                                        Bett = true 
                                           Self.UseItemFromGround(Self.Position().x, Self.Position().y -1, Self.Position().z) 
                         Signal.OnReceive('Dice', function(signal, data) 
                              if (data == "4" or data == "5" or data == "6") and playerType:lower() == 'h' and playerBet / 10 >= Bet.min and not withdraw then 
                                Self.UseItemFromEquipment('head') 
                                Self.UseItemFromEquipment('head') 
                                   Balance = math.floor(Balance + ((playerBet / 10) * payo)) 
                                   AntiSpam("Jogo : ~~>" .. playerType:upper() .. "<~~ Ganhou : " .. math.floor(playerBet * payo)  .. ".\nBalance: " ..  Balance * 10 .. " k." , SPEAK_SAY) 
                         channel:SendYellowMessage('DiceLog', Gambler_Name .. ": " .. playerType .. ' . Bet: ' .. playerBet .. ' Won:' .. playerBet  .. ' Balance = ' .. Balance * 10) 
                    
                         print('won') 
                         Bett = false 
                    else 
                      Bett = true 
                         Balance = math.floor(Balance - playerBet / 10) 
                         AntiSpam( "Jogo : ~~>" .. playerType:upper() .. "<~~ Perdeu Sinto Muito : " .. playerBet .. " \nBalance: " .. Balance *10 .. ' K ', SPEAK,SAY) 
                                                  channel:SendOrangeMessage('DiceLog', Gambler_Name .. ": " .. playerType .. ' . Bet: ' .. playerBet .. ' Lost:' .. playerBet  .. ' Balance = ' .. Balance * 10) 
                         print("Perdeu") 
                         Bett = false 
                       end 
                    end) 
                          elseif playerType:lower() == 'l' and playerBet / 10 >= Bet.min and  playerBet / 10 <= Bet.max  and playerBet /10 <= Balance and Balance ~= 0 and ValidBet == true and not Bett and not withdraw then 
                        -- browse:UseItem(0) 
                        Bett = true 
                         Self.UseItemFromGround(Self.Position().x, Self.Position().y -1, Self.Position().z) 
                         Signal.OnReceive('Dice', function(signal, data)  
                              if (data == "1" or data == "2" or data == "3") and playerType:lower() == 'l' and playerBet /10 >= Bet.min and not withdraw then 
                                Self.UseItemFromEquipment('head') 
                                Self.UseItemFromEquipment('head') 
                                   Balance = math.floor(Balance + ((playerBet / 10)*payo)) 
                                   AntiSpam( "YourType: " .. playerType:upper() .. ". You Won: " .. math.floor(playerBet * payo) .. ".\nBalance: " ..  Balance * 10 .. " k." , SPEAK_SAY) 
                                  channel:SendYellowMessage('DiceLog', Gambler_Name .. ": " .. playerType .. ' . Bet: ' .. playerBet / 1.2 .. ' Won:' .. playerBet * 0.8 .. ' Balance = ' .. Balance * 10) 
Bett = false 
                         print('won') 
                               else 
                                Bett = true 
                          Balance =math.floor(Balance - playerBet / 10) 
                          AntiSpam( "Jogo : ~~>" .. playerType:upper() .. "<~~ Perdeu Sinto Muito : " .. playerBet .. " \nBalance: " .. Balance *10 .. ' K ' , SPEAK_SAY) 
                                                channel:SendOrangeMessage('DiceLog', Gambler_Name .. ": " .. playerType .. ' . Bet: ' .. playerBet .. ' Lost:' .. playerBet  .. ' Balance = ' .. Balance * 10) 
                         print("Perdeu") 
                         Bett = false 
                       end 
                    end)      
                end 
            elseif speaker == Gambler_Name and not ValidBet then 
              if text:lower() == 'h' and Balance >= Bet.min and Balance <= Bet.max and not Bett and not withdraw then 
                Bett = true 
                                                           Self.UseItemFromGround(Self.Position().x, Self.Position().y -1, Self.Position().z) 
                         Signal.OnReceive('Dice', function(signal, data) 
                              if (data == "4" or data == "5" or data == "6") and text:lower() == 'h'   then 
                                 Self.UseItemFromEquipment('head') 
                                 Self.UseItemFromEquipment('head') 
                                   Balance = math.floor(Balance + (Balance * payo))  
                                   AntiSpam("Jogo : ~~>" .. text:upper() .. " Voce Venceu! : " .. Balance * 10 .. " \nBalance: " ..  Balance * 10 .. " K " , SPEAK_SAY) 
                         channel:SendYellowMessage('DiceLog', Gambler_Name .. ": " .. text:upper() .. ' . Bet: ' .. Balance * 10 .. ' Won:' .. Balance * 10 .. ' Balance = ' .. Balance * 10) 
                   Bett = false 
                         print('Ganhou') 
                    else 
                         Bett = true 
                         cash = money + Balance 
                         AntiSpam( "Jogo : ~~>" .. text:upper() .. "<~~  Perdeu Sino Muito : " .. Balance * 10 .. " k.\nBalance: 0K ", SPEAK,SAY) 
                         Balance = 0 
                                                  channel:SendOrangeMessage('DiceLog', Gambler_Name .. ": " .. text:upper() .. ' . Bet: ' .. Balance * 10 .. ' Lost:' .. Balance * 10  .. ' Balance = 0' ) 
                         print("Perdeu") 
                         Bett = false 
                       end 
                       end) 
 elseif   text:lower() == 'l' and Balance >= Bet.min and Balance <= Bet.max and not Bett and not withdraw then 
              Bett = true 
                                                           Self.UseItemFromGround(Self.Position().x, Self.Position().y -1, Self.Position().z) 
                         Signal.OnReceive('Dice', function(signal, data) 
                              if (data == "1" or data == "2" or data == "3") and text:lower() == 'l'   then 
                               Self.UseItemFromEquipment('head') 
                               Self.UseItemFromEquipment('head') 
                                   Balance = math.floor(Balance + (Balance * payo)) 
                                   AntiSpam("Jogo : ~~>" .. text:upper() .. "<~~ Voce Venceu! : " .. Balance * 10 .. " \nBalance: " ..  Balance * 10 .. " K " , SPEAK_SAY) 
                         channel:SendYellowMessage('DiceLog', Gambler_Name .. ": " .. text:upper() .. ' . Bet: ' .. Balance .. ' Won:' .. Balance * 10 .. ' Balance = ' .. Balance * 10) 
                   Bett = false 
                         print('Ganhou') 
                    else 
                         Bett = true 
                         AntiSpam( "Jogo : ~~>" .. text:upper() .. "<~~ Não Foi Dessa Vez: " .. Balance * 10 .. "K\nBalance: 0K", SPEAK,SAY) 
                         Balance = 0 
                                                  channel:SendOrangeMessage('DiceLog', Gambler_Name .. ": " .. text:upper() .. ' . Bet: ' .. Balance * 10 .. ' Lost:' .. Balance * 10  .. ' Balance = 0' ) 
                         print("Perdeu") 
                         Bett = false 
                       end 
                       end) 
end 
end 

end) 
  
LocalSpeechProxy.OnReceive('withdraw', function(proxy, mtype, speaker ,level ,text) 
  if not Casher and not withdraw then 
if (speaker:lower() == Gambler_Name:lower() and Balance ~= 0 ) and not withdraw and not Bett and not Casher then 

     if (text:lower() == 'pay' or text:lower() == '>' or text:lower() == 'payout' or text:lower() == 'payo' or text:lower() == 'withdraw' or text:lower() == '<' and not withdraw ) then 
     withdraw = true 
     Self.DropItem(cashposx, cashposy, cashposz, cc, Balance) 
     channel:SendOrangeMessage('DiceLog', 'Moved ' .. Balance .. " Crystal Coins onto " .. Gambler_Name .. '\'s locker.') 
          Balance = 0 
     AntiSpam( 'Seu Balance => ' .. Balance .. " <= Go Jogar Mais Uma ", SPEAK_SAY) 
     wait(5000) 
     withdraw = false 
     end 
   end 
     end 
     end ) 
 LocalSpeechProxy.OnReceive('info', function(proxy, mtype, speaker, level, text) 
  if (speaker == Gambler_Name and text:lower() == 'info') then 
AntiSpam(info , SPEAK_SAY) 
end 
end) 
Module.New('Yelling', function(mod) 
  if yellActive then 
    if not Player_Detected then 
     -- Timer2 = yellDelay 
        local Spam2 = os.difftime(os.time(), Timer2) 
        if Spam2 >= 120 then 
        Self.Yell(yellMessage) 
        Timer2 = os.time() 
    end 
    end 
  end 
    mod:Delay(1400) 
    end)  

print("SCRIPT CRACKIADO BY CHARLES SKYPE => AMADORES47")


 local LastMessage = os.time() -- this only runs once, it sets the LastMessage variable to the time
local MessageDelay = 2 -- your bot will only respond to a message every x seconds
local AdvertisementTimer = 15
LastAdvertisement = os.time()

-- Advertising, messagedelay means if player sends 2 messages within 1 sec you will answer only 1, it will send each message every 2 second
-- it will not reply to player when it's ready to advertise within 15 secs, after it did it will start again
Module.New('Advertisement', function(Mod)
if (os.time()-LastAdvertisement)>AdvertisementTimer then
Self.Say('Banco De Fortera>>Vamos Jogar? [90% Payout]')
LastAdvertisement = os.time()
end
end)

-- localspeechs are local messages
LocalSpeechProxy.OnReceive("DanceStatus", function(proxy, mtype, speaker, level, text)
if (os.time()-LastMessage)>MessageDelay then
-- lower text are if player writes like "Hi" it will understand, doesnt matter its uppercase or lower
lowertext = string.lower(text)
if text == 'hi' then
Self.PrivateMessage(speaker, 'Hello '..speaker..', welcome to my casino! Say: info!')
-- last messages means that when player sends a lot of messages, it will see the LAST one and reply to that one if it's added somewhere
LastMessage = os.time()
elseif text == 'info' then
Self.PrivateMessage(speaker, 'Opa Tudo Bem?? o Meu Minimo é De 5 CrystalCoins e o meu maximo é de 200 CrystalCoins!')
LastMessage = os.time()
elseif text == 'COMPRAR' then
Self.PrivateMessage(speaker, 'olá venha jogar e tente sua sorte!')
LastMessage = os.time()
elseif text == 'OUTRAS SCRIPTS' then
Self.PrivateMessage(speaker, 'TENHO DE CASSINO DEPOT,CASSINO HOUSE, ANTI-TRASH EX:ALGUEM JOGA LIXO NO SEU DP ASSIM COLOCANDO O LIXO ENCIMA DO DADO E ASSIM O SEU DADO NAO IRA PODER GIRAR !!')

LastMessage = os.time()
-- speaker is only x player written down which says text and it will follow that order, other people can't except speaker with name
-- if it's only speaker, it means all players, if speaker == 'name' then only Name can
elseif speaker == 'Wasouf Master' and text == 'yell' then
Self.Yell('Casino balance system 1.1 with ant trash by Batraw! it is available for free! Dont buy it from anyone! Say "new version".')
end
end
end)