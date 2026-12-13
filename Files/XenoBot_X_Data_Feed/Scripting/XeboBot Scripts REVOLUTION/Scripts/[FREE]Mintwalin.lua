MinCap = 100 
MinManaPots = 50
MPID = 268
HPPotsID = 236
HPPotsPrice = 100
ManaPotsToBuy = 150
HealthPotsToBuy = 50
ManaPotsToBlock = 50 -- if lower than that amount the character will stay in depot
GoldBP = 9602 -- id of gold backpack, should be cascaded
loot1 = 2871 -- id of first loot backpack
MPotsToBuy = ((ManaPotsToBuy-Self.ItemCount(MPID)))
HPPotsToBuy = ((HealthPotsToBuy-Self.ItemCount(HPPotsID)))
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")

function onWalkerSelectLabel(labelName)

	if (labelName == "CheckCap") then	
                    if Self.Cap() < MinCap then
                    gotoLabel ("Deposit")
            else
                    gotoLabel ("CheckPots")
            end

            elseif (labelName == "CheckPots") then
                    delayWalker(2500)
                    if Self.ItemCount(268) < MinManaPots then
                    gotoLabel ("Deposit")
            else
                    gotoLabel ("KeepHunting")
            end
		sleep(math.random(100,5000))

		elseif (labelName == "Drzwi1") then
		delayWalker(3000)
		if tostring(Map.IsTileWalkable(32358, 32172, 7)) == "false" then
        Self.OpenDoor(32358, 32172, 7)
		end

		elseif (labelName == "Drzwi2") then
		delayWalker(3000)
		if tostring(Map.IsTileWalkable(32355, 32142, 9)) == "false" then
        Self.OpenDoor(32355, 32142, 9)
		end
		
		elseif (labelName == "AtBank") then
		setWalkerEnabled(false)
		delayWalker(4000)
		Self.Say("hi")
		wait(1500)
		Self.SayToNpc("deposit all")
		wait(1500)
		Self.SayToNpc("yes")
		wait(1500)
		Self.SayToNpc("withdraw 12500")
		wait(1500)
		Self.SayToNpc("yes")
		setWalkerEnabled(true)


	elseif (labelName == "ManaShop") then		
		setWalkerEnabled(false)
		Self.SayToNpc({"hi", "vials", "yes"}, 65)
		wait(900, 1200)
		Self.SayToNpc("trade", 65)
		MPotsToBuy = ((ManaPotsToBuy-Self.ItemCount(MPID)))
		wait(900, 1200)
		HPPotsToBuy = ((HealthPotsToBuy-Self.ItemCount(HPPotsID)))
		Self.ShopBuyItem(MPID, MPotsToBuy)
		wait(900, 1200)
		Self.ShopBuyItem(HPPotsID, HPPotsToBuy)
		setWalkerEnabled(true)

	elseif (labelName == "DrzwiManaShop") then		
		delayWalker(3000)
		if tostring(Map.IsTileWalkable(32400, 32217, 7)) == "false" then
		Self.OpenDoor(32400, 32217, 7)
		end

	elseif (labelName == "PotionCheck") then		
		delayWalker(2500)
		if Self.ItemCount(MPID) < ManaPotsToBlock then
			setWalkerEnabled(false)
			else
			gotoLabel ("ReturnToHunt")
		end
        
    elseif (labelName == "Depot") then
		Self.DepositItems({5878, 1}, {11479, 1}, {10196, 1}, {11483, 1}, {11451, 1}, {11472, 1}, {11473, 1}, {11482, 1})
		Self.DepositItems({3073, 2}, {7401, 2})
		
	elseif (labelName == "ResetBP") then
		Walker.Stop()
		Container.Close(GoldBP)
		wait(1000)		
		Container.GetFirst():OpenChildren(GoldBP)
		wait(1000)
		Container.GetByName(GoldBP):Minimize()
		Walker.Start()	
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