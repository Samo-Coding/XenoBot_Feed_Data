--[[ SETUP ]]--
_Players_MultiFloor = true
 
_Announce_Message = "$$ ESTÁ PENSANDO EM FICAR RICO SIMPLES E FACIL COMPRE SCRIPT DE ROSHAMUUL QUE FAZ 20 A 30KK POR DIA E DE DRAKEN TOWER QUE FAZ ENTRE 15 A 25KK POR DIA E ENTREGA TASK ( OLHA CAST SENHA CH )-(Manda Pm Pro Mito Dos Kks OU WPP) (82)996551930 $$"
_Announce_PrivateDelay = 3
_Announce_UpdateListDelay = 15
--[[ SETUP ]]--

local playerList = {}
local Announce = nil

Announce = Module.New('Announce PM', function(mod)
	Self.PrivateMessage(playerList[1], _Announce_Message)
	table.remove(playerList, 1)
mod:Delay(_Announce_PrivateDelay*1000)
end, false)

Module.New('Get player around', function(mod)
	local players = Self.GetSpectators(_Players_MultiFloor)
	Announce:Stop()
	for i, v in pairs(players) do
		if (not table.contains(playerList, v:Name()) and
			v:isPlayer()) then
			playerList[#playerList+1] = v:Name()
		end
	end
	if (not Announce:IsActive()) then
		Announce:Start()
	end
mod:Delay(_Announce_UpdateListDelay*1000)
end)