registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
	
GoldBP = 7342 -- id of gold backpack, should be cascaded
loot1 = 2869 -- id of first loot backpack
loot2 = 2870 -- id of first loot backpack
loot3 = 2871 -- id of first loot backpack
spears = 34 -- amount of spears to withdraw(it can withdraw from 1 to 4 more than that number)
minspears = 13 -- amount of spears to leave resp
manas = 100 -- amount of smp to buy
minmanas = 40 -- amount of smp to leave resp


	
    function onWalkerSelectLabel(labelName)
            if (labelName == "AtBank") then
			setWalkerEnabled(false)
                    Self.Say("hi")
                    wait(1000, 2000)
                    Self.SayToNpc("deposit all")
                    wait(1000, 2000)
                    Self.SayToNpc("yes")
                    wait(1000, 2000)
		Self.SayToNpc("withdraw " .. ((manas-Self.ItemCount(237))*80))
                    wait(1000, 2000)
                    Self.SayToNpc("yes")
                    wait(1000, 2000)
		Self.SayToNpc("withdraw " .. ((25-Self.ItemCount(7642))*190))
                   wait(1000, 2000)
                    Self.SayToNpc("yes")
                    wait(1000, 2000)
                    Self.SayToNpc("balance")
                    wait(1000, 2000)
			setWalkerEnabled(true)


	elseif (labelName == "ManaShop") then		
		setWalkerEnabled(false)
		Self.SayToNpc({"Hi", "Trade"}, 65)
		wait(900, 1200)
		Self.ShopBuyItemsUpTo(237, manas)
		wait(900, 1200)
		Self.ShopBuyItemsUpTo(7642, 25)
		setWalkerEnabled(true)

            elseif (labelName == "CheckPots") then
                    delayWalker(2500)
                    if Self.ItemCount(237) < minmanas then
                    gotoLabel ("DepositGold")
            else
                    gotoLabel ("CheckCap")
            end
            elseif (labelName == "CheckCap") then
                    delayWalker(2500)
                    if Self.Cap() < 70 then 
                    gotoLabel ("DepositGold")
            else
                    gotoLabel ("CheckAmmo")
            end
            elseif (labelName == "CheckAmmo") then
                    delayWalker(2500)
                    if Self.ItemCount(7378) < minspears then
                    gotoLabel ("DepositGold")
            else
                    gotoLabel ("KeepHunting")
            end
            elseif (labelName == "AmmoCheck") then
                    delayWalker(2500)
                    if Self.ItemCount(7378) < spears then
                    setWalkerEnabled(false)
            else
                    gotoLabel ("PotionCheck")
            end
            elseif (labelName == "PotionCheck") then
                    delayWalker(2500)
                    if Self.ItemCount(237) < minmanas then
                    setWalkerEnabled(false)
            else
                    gotoLabel ("ReturnToHunt")
            end
            elseif (labelName == "Drzwi") then
		delayWalker(3000)
                    Self.OpenDoor(33265, 32278, 7)
            elseif (labelName == "Depot") then
			setWalkerEnabled(false)
                    Self.DepositItems(3369, 3072) -- wod, warrior helmet
                    Self.DepositItems({3091,1}) -- sword rings
                    Self.DepositItems({3244,2}, {11479,2}, {11477,2}, {10196,2}, {7786,2}, {7395,2}, {11480,2}, {266,2}, {11478,2}, {11453,2}, {11452,2}) -- stack itemz
			setWalkerEnabled(true)
			

            elseif (labelName == "GetAmmo") then
			setWalkerEnabled(false)
                    if Self.ItemCount(7378) < spears then
                    Self.WithdrawItems(3, {7378, 0, 5})
					else
                    gotoLabel ("AmmoReady")	
end					
					wait(500)
			setWalkerEnabled(true)
			
			
	elseif (labelName == "ResetBP") then   
		setWalkerEnabled(false)
		closeBackpacks()
		wait(500)
		openBackpacks({GoldBP, 0}, {loot1, 0}, {loot2, 0}, {loot3, 0})
		setWalkerEnabled(true)
		wait(2000)
		
            end
    end
	
	
function NpcConv(...)
    for _, str in ipairs(arg) do
        wait((tostring(str):len() / 125) * 60000 * math.random(1.1, 1.8))
        Self.SayToNpc(str)
    end
end 

function closeBackpacks(...) 
	local tmpBP = Container.GetFirst() 
	local cascaded = {...}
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
					if tmpBP:ItemCount() > 0 then -- Backpack contains atleast one item, check for anoter bp.
						for spot = 0, tmpBP:ItemCount() do
							local item = tmpBP:GetItemData(spot)
							if item.id == tmpBP:ID() then -- Found anoter cascade bp, opening...
								tmpBP:UseItem(spot)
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

function openBackpacks(...)  -- openBackpacks(id1, id2, id3)
    Self.UseItem(Self.Backpack().id)
    wait(1900, 3700)
    for _, input in ipairs(arg) do
        local Bp = Container.GetFromIndex(input[2])
        for spot = 0, Bp:ItemCount() do
            local item = Bp:GetItemData(spot)
            if(item.id == input[1]) then
                Bp:UseItem(spot)
                break
            end
        end
        wait(900, 1700)
    end
end