local use_gran = true --Use exori gran
local gran_amount = 4 --Amount of monsters for exori gran
local use_exori = true --Use exori
local exori_amount = 3 --Amount of monsters for exori
  
local use_ico = true --Use exori ico
local ico_hppc = 100 --Hp percentage of monster to use exori ico
local use_hur = true --Use exori hur
local hur_hppc = 20 --Hp percentage of monster to use exori hur
  
local monstersnames = {'Dragon', 'Dragon Lord', 'Frost Dragon'} --Names of monsters, need to be with capital letters in correct spot
  
for i=1,#monstersnames do
  
if (paround(10, true) == 0 and lasttimeplayeronscreen > 4000) then -- Will only cast if 0 players on screen and no player has been on screen for 4seconds
  
   if cancast('exori gran') and use_gran and maround(1,unpack(monstersnames)) >= gran_amount then
      cast('exori gran')
      updateworld()
   elseif cancast('exori') and use_exori and maround(1, unpack(monstersnames)) >= exori_amount then
      cast('exori')
      updateworld()
   elseif cancast('exori ico') and use_ico and target.dist == 1 and target.hppc <= ico_hppc and target.name == monstersnames[i] then
      cast('exori ico')
      updateworld()
   elseif cancast('exori hur') and use_hur and target.dist <= 5 and target.hppc <= hur_hppc and target.name == monstersnames[i] then
      cast('exori hur')
      updateworld()
   end
  
end
end