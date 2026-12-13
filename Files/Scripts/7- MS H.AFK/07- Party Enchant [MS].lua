CONFIG = {

  BUFF_SPELL = "Utori Mas Sio",

  RADIUS = 3

}



function getManaCost(count)

  return ((0.9 ^ (count - 1)) * 120) * count

end



function getPlayerDistanceWithParty(RADIUS)

  for n, c in Creature.iPlayers(RADIUS) do

    if c:isPartyMember() then

      return true

    end

  end

end



function getPlayerCountInParty(RADIUS)

local count = 1

  for n, c in Creature.iPlayers(RADIUS) do

    if c:isPartyMember() then

      count = count + 1

    end

  end

  return count

end



Module.New("BUFF:SET()", function(moduleObject)

  if getPlayerDistanceWithParty(CONFIG.RADIUS) then

    if Self.isInFight() and not Self.isBuffed() then

      Self.Cast(CONFIG.BUFF_SPELL, getManaCost(getPlayerCountInParty(CONFIG.RADIUS)))

    end

  end

end)
--________________________________________________________________________________________________________________________|
-----------------------------------------------------| HUD Active           |---------------------------------------------|
local HUDText = HUD.CreateTextDisplay(10, 400, "ON: Party Enchant [MS]", 0,255,0)
Module.New("HUD Lines Guide", function()
    HUDText:SetText("ON: Party Enchant [MS]")
end)