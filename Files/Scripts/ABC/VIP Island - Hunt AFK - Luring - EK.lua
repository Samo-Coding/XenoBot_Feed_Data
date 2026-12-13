--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Ambient ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
Monster_Range = 7                                                    --~ Range of Targetable Monsters which are in Screen
Monster_Count = 3                                                    --~ Amount of Monsters which are Existed
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Stand.1 Spot ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
Stand_1_X_Axis = 32620                                                --~ {X-Point} of the Stand Position Spot
Stand_1_Y_Axis = 30906                                                --~ {Y-Point} of the Stand Position Spot
Stand_1_Z_Axis = 11                                                   --~ {Z-Point} of the Stand Position Spot
--________________________________________________________________________________________________________________________|
--=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Stand.2 Spot ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
Stand_2_X_Axis = 32621                                                --~ {X-Point} of the Stand Position Spot
Stand_2_Y_Axis = 30906                                                --~ {Y-Point} of the Stand Position Spot
Stand_2_Z_Axis = 11                                                   --~ {Z-Point} of the Stand Position Spot


--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~-=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~ Fixed Inputs ~--|~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|
local Creature      = Creature.GetByID(Self.ID())                    --~ Fixed Local Input, Not to Edit or Change
local Main_BP       = Container.GetFirst()                           --~ Fixed Local Input, Not to Edit or Change
local Soft_Boots_ID = Item.GetID(Soft_Boots)                         --~ Fixed Local Input, Not to Edit or Change


-- - - - - - - - - -- ~--------------------~ Settings ~--------------|-~__________________________________________________|
Targeting.Start()                                                    --~ Set Targeting Option Enabled, else set to .Stop
Walker.Start()                                                       --~ Set Walker    Option Enabled, else set to .Stop
Looter.Stop()                                                        --~ Set Looter    Option Enabled, else set to .Stop


-- - - - - - - - - -- ~--------------------~ Registration ~----------|-~__________________________________________________|
registerEventListener(WALKER_SELECTLABEL, "onWalkerSelectLabel")     --~ Walker Labels Execution and Scripter Association


--*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.*.|
--_________________________________________________~ Labels ~_____________________________________________________________|
function onWalkerSelectLabel(Label)
------------~ P <--------------~ Start ~---------------------------------
    if Label == "Start"
        then
        print ("Back to the stack Position ..")
------------> F ~--------------~ CH Monster ~----------------------------
        elseif Label == "CH Monster"
            then
            if (#Self.GetTargets(Monster_Range) < 1 )
                then
                print ("No Monsters Found, Start Luring ..")

                Module.Start ('Lurer')

                wait (100)

                Walker.Start()
            end

            if (#Self.GetTargets(Monster_Range) >= Monster_Count)
                then
                print ("Monsters Here, Wait for killing ..")


                Walker.Stop()
            end
        end
    end



--________________________________________________________________________________________________________________________|

--~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~ Scripts ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~|
--________________________________________________________________________________________________________________________|


---------------------------------------------------~ Stand Position ~-----------------------------------------------------|
Module.New ('Stand Position',     function(Module)
    if Self.Position().x == Stand_1_X_Axis and Self.Position().y == Stand_1_Y_Axis and Self.Position().z == Stand_1_Z_Axis
        then
        Module.Stop ('Lurer')
        if(#Self.GetTargets(Monster_Range) >= 1 )
            then
            Walker.Stop()
        end

        if (#Self.GetTargets(Monster_Range) < 1 )
            then
            Walker.Start()
        end
    else
        Module.Start ('Lurer')
    end
end)
---------------------------------------------------~ Stand Position ~-----------------------------------------------------|
Module.New ('Stand Position',     function(Module)
    if Self.Position().x == Stand_1_X_Axis and Self.Position().y == Stand_1_Y_Axis and Self.Position().z == Stand_1_Z_Axis
        then
        Module.Stop ('Lurer')
        if(#Self.GetTargets(Monster_Range) >= 1 )
            then
            Walker.Stop()
        end

        if (#Self.GetTargets(Monster_Range) < 1 )
            then
            Walker.Start()
        end
    else
        Module.Start ('Lurer')
    end
end)
---------------------------------------------------~ Lurer ~--------------------------------------------------------------|
Module.New ('Lurer',              function(Module)
    if (#Self.GetTargets(Monster_Range) >= Monster_Count)
        then
        Walker.Stop()
        gotoLabel ("Start")
        Walker.Start()
    end
    Module:Delay (1500)
end)
---------------------------------------------------~ Anti Stuck ~---------------------------------------------------------|
Module.New ('Anti Stuck',         function(Module)
    print ("Anti Walker Stuck System Enabled, Moving..")

    Walker.Start()

    Module:Delay (30000)
end)
---------------------------------------------------~ Turner ~-------------------------------------------------------------|
Module.New ('Turner',             function(Module)
    if Self.Position().x == Stand_1_X_Axis and Self.Position().y == Stand_1_Y_Axis and Self.Position().z == Stand_1_Z_Axis
        or Self.Position().x == Stand_2_X_Axis and Self.Position().y == Stand_2_Y_Axis and Self.Position().z == Stand_2_Z_Axis
        then
        Self.Turn(NORTH)
    end
end)
---------------------------------------------------~ Anti Red-Skull ~-----------------------------------------------------|
Module.New ('Anti Red-Skull',     function(Module)
    GenericTextMessageProxy.OnReceive("", function(proxy, message)

        if Anti_Red_Skull
            and (string.find(string.lower(message), "not justified"))
            then
            Self.Say (Frags_Checker)

            wait (100)
        end

        if Anti_Red_Skull
            and (string.find(string.lower(message), "have "..Running_Away_Frags.." unjustified"))
            then
            Self.Say ("lol, Running Away ..")  
            
            wait (2000)
            
            Self.Say ("Fucking noobs, Filho Da Puta")
            
            wait (100)

            Looter.Stop()
            wait (100)
            Targeting.Stop()
            wait (100)

            Module.Stop  ('Haster')
            wait (100)
            Module.Start ('Runner')
            wait (100)
            Module.Stop  ('Speller')
            
            wait (60000)

            Looter.Start()
            wait (100)
            Targeting.Start()
            wait (100)

            Module.Start ('Haster')
            wait (100)
            Module.Stop  ('Runner')
            wait (100)
            Module.Start ('Speller')
        end

        if Anti_Red_Skull
            and (string.find(string.lower(message), "have "..Leave_Hunt_Frags.." unjustified"))
            then
            Self.Say ("Really ?, Aha oki I am Leaving Hunt")
            
            wait (2000)

            Self.Say ("Fucking noobs, Filho Da Puta")
            
            wait (100)

            Looter.Stop()
            wait (100)
            Targeting.Stop()
            wait (100)

            gotoLabel ("Leave_Hunt")
        end

        if Anti_Red_Skull
            and (string.find(string.lower(message), "have "..EXIT_Tibia_Frags.." unjustified"))
            then
            Self.Say ("Anti Red-Skull System Enabled, Exiting Tibia")
            
            wait (2000)

            Self.Say ("Bye.., Son of Bitch, Kurwa Skurwysyn , Filho Da Puta")

            os.exit()
        end
    end)
    Module:Delay (1000)
end)
---------------------------------------------------~ Always Wearing ~-----------------------------------------------------|
Module.New ('Always Wearing',     function(Module)

    if Always_Wearing
        and not Self.isInPz()
        and Self.ItemCount (6529) > 0 -- OFF_ID
        and Self.Feet().id ~= 3549 -- ON_ID
        then
        Self.Dequip ("feet", Main_BP)

        wait (1000) --~ Dealy, Elasticity

        Self.Equip(6529, "feet") -- OFF_ID

        print ("The { Soft_Boots } was equipped Successfully")
    end

    if Always_Wearing
        and Self.ItemCount (6529) <= 0 -- OFF_ID
        and Self.ItemCount (3549) <= 0 -- ON_ID
        and Self.ItemCount (Normal_Boots_ID) >= 0
        or  Self.Feet().id == 6530 -- Worn
        or  Self.isInPz()
        then
        Self.Equip(Normal_Boots_ID, "feet")
    end

    if  Always_Wearing
        and Self.isInPz()
        and Self.Feet().id == 3549 -- ON_ID
        then
        Self.Dequip ("feet", Main_BP)

        print ("The { Soft_Boots } was dequipped Successfully")
    end
end)
---------------------------------------------------~ Self Say Repair ~----------------------------------------------------|
Module.New ('Self Say Repair',    function(Module)
    if Self_Say_Repair
        and Self.ItemCount (6530) > 0
        then
        print ("{ Soft_Boots } is worn, Self-Repairing..")
        wait (1500)
        
        Self.Say (Self_Repair_Spell)

        print ("{ Soft_Boots } was repaired Successfully")
    end
end)
---------------------------------------------------~ Inst Soft Dequiper ~-------------------------------------------------|
Module.New ('Inst Soft Dequiper', function(Module)
    if Inst_Soft_Dequiper
        and Self.ItemCount (6529) > 0
        and Self.Feet().id ~= 3549
        then
        Self.Dequip ("feet", Main_BP)

        print ("{ Soft_Boots }, Instantaneous Dequiper ..")
        
        Self.Equip (6529, "feet")
    end
    Module:Delay (120000)
end)

--[[
---------------------------------------------------~ Surround Stand Position ~-----------------------------------------------------|
Module.New ('Surround Stand Position', function(Module)
    if Self.Position().x == Stand_1_X_Axis - 1 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    if Self.Position().x == Stand_1_X_Axis - 2 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    if Self.Position().x == Stand_1_X_Axis - 3 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    --------------------------------------------------------------------------------------------------------------------------
    if Self.Position().x == Stand_1_X_Axis + 1 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    if Self.Position().x == Stand_1_X_Axis + 2 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    if Self.Position().x == Stand_1_X_Axis + 3 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    --======================================================================================================================--
    if Self.Position().y == Stand_1_Y_Axis - 1 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    if Self.Position().y == Stand_1_Y_Axis - 2 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    if Self.Position().y == Stand_1_Y_Axis - 3 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    --======================================================================================================================--
    if Self.Position().y == Stand_1_Y_Axis + 1 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    if Self.Position().y == Stand_1_Y_Axis + 2 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    if Self.Position().y == Stand_1_Y_Axis + 3 then gotoLabel ("CH Monster") wait (100) Walker.Start() end
    Module:Delay (1000)
end)
]]

--[[
---------------------------------------------------~ Stand Position ~-----------------------------------------------------|
Module.New ('Lure System', function(Module)
    if Self.Position().x == Stand_1_X_Axis and Self.Position().y == Stand_1_Y_Axis and Self.Position().z == Stand_1_Z_Axis
        and (#Self.GetTargets(Monster_Range) < Monster_Count)
        then
        --print ("No Monsters Found, Start Luring ..")
        Walker.Start()
        end

    if Self.Position().x == Stand_1_X_Axis and Self.Position().y == Stand_1_Y_Axis and Self.Position().z == Stand_1_Z_Axis
        and (#Self.GetTargets(Monster_Range) >= Monster_Count)
        then

        Walker.Stop()
        --print ("Waiting for kill ..")
    end
end)
]]