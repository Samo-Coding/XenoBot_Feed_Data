--Item IDs--
ManaPot = 268

--Amount to Buy--
MaxMana = 100

--Amount to Refill--
MinCap = 50
MinMana = 25

ManaPrice = 50

GoldBP = "Camouflage Backpack"

----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Made by Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  
 
--===========##[FUNCTIONS]##===========--
 
function Check()
    if ((Self.Cap() <= MinCap)) or ((Self.ItemCount(ManaPot) <= MinMana)) then
        gotoLabel("Leave")
    else
		gotoLabel("Hunt")
	end
end
 
function Depositer()
	Walker.Stop()
	Self.ReachDepot()
	Self.DepositItems({10275, 0}, {9692, 0})
	wait(1500,1900)
	Walker.Start()
end

function Bank()
	Walker.Stop()
	local withdrawManas = math.max(MaxMana - Self.ItemCount(ManaPot), 0)*ManaPrice
	Walker.Stop()
	Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
	if (withdrawManas > 0) then
		Self.SayToNpc({"withdraw " .. withdrawManas, "yes"}, 65)   
	end
	wait(2000)
	Walker.Start()
end

function Potions()
	Walker.Stop()
	Self.SayToNpc({"hi", "flasks", "yes", "trade"}, 65)
	sleep(math.random(1200, 1700))
	if (Self.ItemCount(ManaPot) < MaxMana) then
		BuyItems(ManaPot, MaxMana)
		wait(500)
	end
	wait(200, 500)
	Walker.Start()	
end

function ReopenBps()
	Walker.Stop()
	Container.Close(GoldBP)
	wait(1000)		
	Container.GetFirst():OpenChildren(GoldBP)
	wait(1000)
	Container.GetByName(GoldBP):Minimize()
	if (HideEquipment) then
		Client.HideEquipment()
		wait(1000)
	end
	Walker.Start()	
end

------------------------------------
----------Other Functions-----------
----------DO NOT MESS HERE----------
------------------------------------

function BuyItems(item, count) -- item = item id, count = how many you want to buy up to
 wait(900, 1200)
 if (Self.ItemCount(item) < count) then
  Self.ShopBuyItem(item, (count-Self.ItemCount(item)))
  wait(200, 500)
 end
end

Map.GetUseItems = function (id)
    if type(id) == "string" then
        id = Item.GetID(id)
    end
    local pos = Self.Position()
    local store = {}
    for x = -7, 7 do
        for y = -5, 5 do
            if Map.GetTopUseItem(pos.x + x, pos.y + y, pos.z).id == id then
                itemPos = {x = pos.x + x, y = pos.y + y, z = pos.z}
                table.insert(store, itemPos)
            end
        end
    end
    return store
end

Self.ReachDepot = function (tries)
	local tries = tries or 3
	Walker.Stop()
	local DepotIDs = {3497, 3498, 3499, 3500}
	local DepotPos = {}
	for i = 1, #DepotIDs do
		local dps = Map.GetUseItems(DepotIDs[i])
		for j = 1, #dps do
			table.insert(DepotPos, dps[j])
		end
	end
	local function gotoDepot()
		local pos = Self.Position()
		print("Depots found: " .. tostring(#DepotPos))
		for i = 1, #DepotPos do
			location = DepotPos[i]
			Self.UseItemFromGround(location.x, location.y, location.z)
			wait(1000, 2000)
			if Self.DistanceFromPosition(pos.x, pos.y, pos.z) >= 1 then
				wait(5000, 6000)
				if Self.DistanceFromPosition(location.x, location.y, location.z) == 1 then
					Walker.Start()
					return true
				end
			else
				print("Something is blocking the path. Trying next depot.")
			end
		end
		return false
	end
	
	repeat
		reachedDP = gotoDepot()
		if reachedDP then
			return true
		end
		tries = tries - 1
		sleep(100)
		print("Attempt to reach depot was unsuccessfull. " .. tries .. " tries left.")
	until tries <= 0

	return false
end