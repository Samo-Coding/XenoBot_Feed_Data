CONFIG = {

  --ITEM NAME, AMOUNT TO DROP

  TRASH_ITEMS = {{"gold coin", 2}, {"worm", 2}, {"platinum coin", 2}}

}



function onSpeak(CHANNEL, message)

CHANNEL:SendYellowMessage("You", message)

  if (message == "Start") then

    DropItemsModule:Start()

    CHANNEL:SendOrangeMessage("[Anti-Push]", "TrashItems - ON!")

  elseif (message == "Stop") then

    DropItemsModule:Stop()

    CHANNEL:SendOrangeMessage("[Anti-Push]", "TrashItems - OFF.")

  end

end

 

CHANNEL = Channel.Open("[Anti-Push]", onSpeak, onClose)

CHANNEL:SendYellowMessage("[Anti-Push]", "Welcome!")



DropItemsModule = Module("MAIN MODULE", function(moduleObject)

  for k, v in pairs(CONFIG.TRASH_ITEMS) do

    if Map.GetTopMoveItem(Self.Position().x, Self.Position().y, Self.Position().z).id ~= Item.GetID(v[1]) then

      Self.DropItem(Self.Position().x, Self.Position().y, Self.Position().z, v[1], v[2])

    end

  end

end, false)