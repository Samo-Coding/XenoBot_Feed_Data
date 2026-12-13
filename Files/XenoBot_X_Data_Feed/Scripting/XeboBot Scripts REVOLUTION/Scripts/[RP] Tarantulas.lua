--------------------------------------
---- Tarantulas By Roy! ----
------------- Version 1.0 ------------
--------------------------------------

--Item IDs--
ManaPot = 268
AmmoID = 7378
FoodID = 3606

--Amount to Buy--
MaxMana = 50
MaxAmmo = 30
MaxFood = 100

--Amount to Refill--
MinCap = 50
MinMana = 15
MinAmmo = 10

--Price of Items--
ManaPrice = 50
AmmoPrice = 15
FoodPrice = 2

----DO NOT CHANGE ANYTHING BELOW IF YOUR NOT 100% SURE WHAT YOUR DOING----

--===========##[LABEL MANAGER]##===========--
     
displayInformationMessage("Lost Dwarves By Roy!")
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")
function onWalkerSelectLabel(labelName)
    local func = loadstring(labelName)
    if(func)then func()
    end
end  
 
--===========##[FUNCTIONS]##===========--
function Check()
	if ((Self.Cap() > MinCap)) and ((Self.ItemCount(ManaPot) > MinMana)) and ((Self.ItemCount(AmmoID) > MinAmmo))then
		gotoLabel("Hunt")
	end
end

-----------------Shops and Town------------------

function Bank()
	Walker.Stop()
	local withdrawManas = math.max(MaxMana - Self.ItemCount(ManaPot), 0)*ManaPrice
	local withdrawAmmo = math.max(MaxAmmo - Self.ItemCount(AmmoID), 0)*AmmoPrice
	local withdrawFood = math.max(MaxFood - Self.ItemCount(FoodID), 0)*FoodPrice
	local totalmoneyneeded = (withdrawManas + withdrawAmmo + withdrawFood)
	local MATHCEIL = (math.ceil((totalmoneyneeded/1000)))*1000
	Walker.Stop()
	Self.SayToNpc({"hi", "deposit all", "yes"}, 65)
	if (totalmoneyneeded > 0) then
		Self.SayToNpc({"withdraw " .. MATHCEIL, "yes"}, 65)   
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

function Ammo()
	Walker.Stop()
	Self.SayToNpc({"hi", "trade"}, 65)
	sleep(math.random(1200, 1700))
	if (Self.ItemCount(AmmoID) < MaxAmmo) then
		BuyItems(AmmoID, MaxAmmo)
		wait(500)
	end
	wait(200, 500)
	Walker.Start()	
end

function Food()
	Walker.Stop()
	Self.SayToNpc({"hi", "trade"}, 65)
	sleep(math.random(1200, 1700))
	if (Self.ItemCount(FoodID) < MaxFood) then
		BuyItems(FoodID, MaxFood)
		wait(500)
	end
	wait(200, 500)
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