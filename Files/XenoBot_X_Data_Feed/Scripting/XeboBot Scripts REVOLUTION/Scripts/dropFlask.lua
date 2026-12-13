local info = [[
     Script Created by Sonkis [Gabriel Lisboa]
     Version 0.0.1
     Last Update 15/07/2012
     Drop Flask ]]

	 --[[ Script Configuration ]]
	 flaskMIN = 5
	 x = 33228
	 y = 32534
	 z = 11
	 --[[ End Configuration ]]

--[[ 
     Warning, just change the codes below if you have experience in the subject.
     Aviso, só altere os códigos abaixo se você possuir experiencia no assunto.
--]]

print(info)
while(true) do
 if (Self.Flasks() >= flaskMIN) then
  Self.DropFlasks(x, y, z)
  end
 sleep(math.random(600,1400))
end