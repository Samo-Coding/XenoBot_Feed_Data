-- Configuração do item pra usar como Trasher
VARIAVEIS = {
 
ITEM_WORM = 3492,
ITEM_GOLD = 3031,
MAIN_BP = "Backpack",
TRASHER = false,
CONFIGURADO = false,
NORTE = false,
 
}
function onSpeak(CANAL, message)
CANAL:SendYellowMessage("You", message)
message = message:lower()
  if (message == "/start" and VARIAVEIS.TRASHER == false) then
  if (VARIAVEIS.CONFIGURADO == false) then
  CANAL:SendYellowMessage("TRASHER", "Trasher não configurado, digite /norte pra jogar no norte ou /sul pro sul.")
  else
  CONFIGURADO = true
  VARIAVEIS.TRASHER = true
  CANAL:SendYellowMessage("TRASHER", "INICIADO!")
  if (VARIAVEIS.TRASHER == true) then
  CANAL:SendYellowMessage("TRASHER", "Script acionado")
  end
  end
   elseif (message == "/sul") then
   VARIAVEIS.CONFIGURADO = true
   VARIAVEIS.NORTE = false
   CANAL:SendYellowMessage("TRASHER", "Configurado pro SUL")
   elseif (message == "/norte") then
   VARIAVEIS.CONFIGURADO = true
   VARIAVEIS.NORTE = true
   CANAL:SendYellowMessage("TRASHER", "Configurado pro NORTE")
  elseif (message == "/stop") then
  VARIAVEIS.TRASHER = false
  CANAL:SendYellowMessage("TRASHER", "STOPPED!!")
  if (VARIAVEIS.TRASHER == false) then
  CANAL:SendYellowMessage("TRASHER", "Script parado")
  end
  end
  end
  CANAL = Channel.Open("TRASHER By Ch4rl3s", onSpeak, onClose)
  CANAL:SendYellowMessage("TRASHER", "Escreva /start ou /stop pra iniciar/parar")
Module.New("LIXO NOS CASINO", function(moduleObject)
BP = Container.New(VARIAVEIS.MAIN_BP)
if (VARIAVEIS.TRASHER == true) then
 for FirstItem = BP:ItemCount() - 1,  0, - 1  do
        if (VARIAVEIS.ITEM_WORM == BP:GetItemData(FirstItem).id) then
                if (VARIAVEIS.NORTE == true) then
BP:MoveItemToGround(FirstItem, Self.Position().x, Self.Position().y-3, Self.Position().z, 1)
wait(200)
else
BP:MoveItemToGround(FirstItem, Self.Position().x, Self.Position().y+3, Self.Position().z, 1)
wait(200)
end
end
end
 for SecondItem = BP:ItemCount() -1, 0, -1 do
 if (VARIAVEIS.ITEM_GOLD == BP:GetItemData(SecondItem).id) then
 if (VARIAVEIS.NORTE == true) then
 BP:MoveItemToGround(SecondItem, Self.Position().x, Self.Position().y-3, Self.Position().z, 1)
 wait(200)
else
BP:MoveItemToGround(SecondItem, Self.Position().x, Self.Position().y+3, Self.Position().z, 1)
wait(200)
end
end
end
end
end)