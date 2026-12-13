local info = [[
     Script Created by Sonkis [Gabriel Lisboa]
     Version 0.0.2
     Last Update 11/08/2012
     Hidden Tumb North - Ancient Scarab
     Vocation: Magician ]]
	 
--[[ Script Configuration ]]
--[[ Mana ]]
manaID = 237
manaMAX = 100
manaMIN = 25
manaCOST = 80
--[[ Cap ]]
capMIN = 50
--[[ Soft ]]
softID = 6529
softMAX = 1
softCOST = 10000
soft = true
--[[ Travels ]]
city1cost = 140
city2cost = 140
city1name = 'venore'
city2name = 'ankrahmun'
--[[ Food ]]
foodID = 3725
foodMIN = 10
foodMAX = 100
--[[ Backpack Config ]]
mainBPNAME = 'Jewelled Backpack'
mainBP = 5801
goldBP = 10326
stackBP = 9605
noStackBP = 10202
--[[ Depot Backpack Config ]]
stackDP = 0
rareDP = 1
--[[ End Configuration ]]

--[[ 
     Warning, just change the codes below if you have experience in the subject.
     Aviso, só altere os códigos abaixo se você possuir experiencia no assunto.
--]]

--[[ Start Functions ]]
dofile("Forgee.lua") 
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
print(info)
function onWalkerSelectLabel(labelName)
--[[ End Function ]]
--[[ Start Label Config ]]
if (labelName == "checkSupplies1") then
 setWalkerEnabled(false)
  print("Amount of Strong Mana Potion: " .. Self.ItemCount(manaID))
   if (Self.ItemCount(manaID) < manaMIN) or (Self.ItemCount(foodID) < foodMIN) or (Self.Cap() < capMIN ) then		
    setWalkerEnabled(true)
	gotoLabel("goExit")
    else
   setWalkerEnabled(true)
  gotoLabel("goSecond")
end
elseif (labelName == "checkSupplies2") then
 setWalkerEnabled(false)
  print("Amount of Strong Mana Potion: " .. Self.ItemCount(manaID))
   if (Self.ItemCount(manaID) < manaMIN) or (Self.ItemCount(foodID) < foodMIN) or (Self.Cap() < capMIN ) then
    setWalkerEnabled(true)
	gotoLabel("goExit")
    else
   setWalkerEnabled(true)
  gotoLabel("goThird")
end
elseif (labelName == "checkSupplies3") then
 setWalkerEnabled(false)
  print("Amount of Strong Mana Potion: " .. Self.ItemCount(manaID))
   if (Self.ItemCount(manaID) < manaMIN) or (Self.ItemCount(foodID) < foodMIN) or (Self.Cap() < capMIN ) then		
    setWalkerEnabled(true)
	gotoLabel("goExit")
    else
   setWalkerEnabled(true)
  gotoLabel("goFour")
end
elseif (labelName == "checkSupplies4") then
 setWalkerEnabled(false)
  print("Amount of Strong Mana Potion: " .. Self.ItemCount(manaID))
   if (Self.ItemCount(manaID) < manaMIN) or (Self.ItemCount(foodID) < foodMIN) or (Self.Cap() < capMIN ) then		
    setWalkerEnabled(true)
	gotoLabel("goExit")
    else
   setWalkerEnabled(true)
  gotoLabel("goFirst")
end
elseif (labelName == "checkSoftTrue") then
 setWalkerEnabled(false)
  if(soft == true) then		
   setWalkerEnabled(true)
    gotoLabel("checkSoft")
   else
  setWalkerEnabled(true)
 gotoLabel("goWithdraw")
end
elseif (labelName == "checkSoft") then
 setWalkerEnabled(false)
  print("Amount of Soft Boots: " .. Self.ItemCount(softID))
   if (Self.ItemCount(softID) < softMAX) then
     setWalkerEnabled(true)
    gotoLabel("goSoft")
   else
  setWalkerEnabled(true)
 gotoLabel("goWithdraw")
end
elseif (labelName == "checkSoft2") then
 setWalkerEnabled(false)
  print("Amount of Soft Boots: " .. Self.ItemCount(softID))
   if (Self.ItemCount(softID) >= softMAX) then
     setWalkerEnabled(true)
	 gotoLabel("goAnkrahmun")
   else
  setWalkerEnabled(true)
 gotoLabel("goRepair")
end
elseif (labelName == "checkPotions") then
 setWalkerEnabled(false)
  print("Amount of Strong Mana Potion: " .. Self.ItemCount(manaID))
   if (Self.ItemCount(manaID) >= manaMAX) then
     setWalkerEnabled(true)
    gotoLabel("exitPotions")
   else
  setWalkerEnabled(true)
 gotoLabel("returnBuy")
end
elseif (labelName == "checkFood") then
 setWalkerEnabled(false)
  print("Amount of Brown Mushroom: " .. Self.ItemCount(foodID))
   if (Self.ItemCount(foodID) < foodMIN) then
     setWalkerEnabled(true)
    gotoLabel("reachDEPOT2")
   else
  setWalkerEnabled(true)
 gotoLabel("goSupplies")
end
elseif (labelName == "targetingFalse") then
 setWalkerEnabled(false)
  setTargetingEnabled(false)
   Self.Say('utana vid')
  sleep(math.random(600,1400))
setWalkerEnabled(true)
elseif (labelName == "targetingTrue") then
 setTargetingEnabled(true)
sleep(math.random(600,1400))
--[[ End Labels Config ]]
--[[ Start Bank Config ]]
elseif (labelName == "depositAll") then
 setWalkerEnabled(false)
  local amount = 'all'
   Self.SayToNpc({'hi', 'deposit' .. amount, 'yes'}, 70, 5)
  sleep(math.random(600,1400))
 setWalkerEnabled(true)
elseif (labelName == "withdrawSoft") then
 setWalkerEnabled(false)
  local softWithdraw = ((softCOST*(softMAX-Self.ItemCount(softID))))
   local travelWithdraw = (city1cost + city2cost)
    local amount = (softWithdraw + travelWithdraw)
   Self.SayToNpc({'hi', 'withdraw ' .. amount, 'yes'}, 70, 5)
  sleep(math.random(600,1400))
 setWalkerEnabled(true)
elseif (labelName == "withdrawPotion") then
 setWalkerEnabled(false)
  local potionWithdraw = ((manaCOST*(manaMAX-Self.ItemCount(manaID))))
   local amount = (potionWithdraw)
  Self.SayToNpc({'hi', 'withdraw' .. amount, 'yes'}, 70, 5)
 sleep(math.random(600,1400))
setWalkerEnabled(true)
--[[ End Bank Config ]]
--[[ Start Depot Config ]]
--[[ Disabled function
elseif(labelName == "reachDEPOT") then
Self.ReachDepot()
wait(400, 800)
--]]
elseif(labelName == "depositItems") then
 setWalkerEnabled(false)
  Self.DepositItems(
	 {9631, stackDP},
	 {3032, stackDP},
	 {30033, stackDP},
	 {3042, stackDP},
	 {3033, stackDP},
	 {3025, rareDP},
	 {3018, rareDP},
	 {830, rareDP},
	 {3440, rareDP},
	 {3328, rareDP}
	 )
 wait(400, 800)
setWalkerEnabled(true)
--[[ Disabled function
elseif(labelName == "reachDEPOT2") then
  Self.ReachDepot()
    wait(400, 800)
--]]
elseif(labelName == "withdrawFood") then
  setBotEnabled(false)
 Self.WithdrawItems(2,{foodID,1,foodMAX})
setBotEnabled(true)	
--[[ End Depot Config ]]
--[[ Start Backpack Config ]]
elseif (labelName == "closeBackpacks") then
 setWalkerEnabled(false)
  Self.CloseBackpacks({mainBP}, {goldBP}, {stackBP}, {noStackBP}) 
 sleep(math.random(600,1400))
setWalkerEnabled(true)
elseif (labelName == "openBackpacks") then
 setWalkerEnabled(false)
  Self.OpenBackpacks(mainBP, {mainBPNAME, goldBP}, mainBP, {mainBPNAME, stackBP}, mainBP, {mainBPNAME, noStackBP})
 sleep(math.random(600,1400))
setWalkerEnabled(true)
--[[ End Backpack Config ]]
--[[ Start Refiller Supplies Config ]]
elseif (labelName == "buyPotions") then
 setWalkerEnabled(false)
  Self.SayToNpc({'Hi','trade'}, 70, 5)
   sleep(math.random(600,1400))
 Self.ShopBuyItem(manaID, (manaMAX-Self.ItemCount(manaID)))
setWalkerEnabled(true)
elseif (labelName == "repairSoft") then
 setWalkerEnabled(false)
  Self.SayToNpc({'Hi','repair','yes'}, 70, 5)
 sleep(math.random(600,1400))
setWalkerEnabled(true)
--[[ End Refiller Supplies Config ]]
--[[ Start Travels Config ]]
elseif (labelName == "goVenore") then
 setWalkerEnabled(false)
  Self.SayToNpc({'Hi',city1name,'yes'}, 70, 5)
 sleep(math.random(600,1400))
setWalkerEnabled(true)
elseif (labelName == "goAnkrahmun") then
 setWalkerEnabled(false)
  Self.SayToNpc({'Hi',city2name,'yes'}, 70, 5)
   sleep(math.random(600,1400))
  setWalkerEnabled(true)
 end
end