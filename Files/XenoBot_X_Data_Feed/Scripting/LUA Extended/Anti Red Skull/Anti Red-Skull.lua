--________________________________________________________________________________________________________________________|
--~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=|         Anti Red-Skull         |=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~=~|
Anti_Red_Skull = true                                               --~ Perform {Anti_Red_Skull} System
Frags_Checker  = "!frags"                                            --~ Say This Spell to Check, How Many of Your Frags ?
-- - - - - - - - - -- ~--------------------: Procedure :-------------|-~__________________________________________________|
Running_Away_Frags = 0                                               --~ Stop Hunting and Run Away, for 1 Minute
Leave_Hunt_Frags   = 0                                               --~ Stop Hunting and Goto Label {Leave_Hunt}
EXIT_Tibia_Frags   = 0                                               --~ Exit Tibia Game if you Reached this NO. of Frags
EXIT_Directly      = true                                            --~ Exit Game Once you Have Got a Frag, {Recommended}
--_____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____._____.|
--NOTE: Every function process will be executed when its number of frags exist, else set it to ZERO.
--NOTE: MAKE SURE THAT {YOUR NUMBER OF FRAGS} lower than THOSE ABOVE SETTINGS FRAGS, ELSE THE SCRIPT WON'T BE PERFORMED.
--NOTE: You can also apply the {EXIT_Directly} option, Which will exit the game directly once you have got any frag.



-----------------------------------------------| A.Red-Skull |------------------------------------------------------------|
Module.New ('Anti Red-Skull', function(Module)
    GenericTextMessageProxy.OnReceive("", function(proxy, message)

        if Anti_Red_Skull
            and (string.find(string.lower(message), "not justified"))
            then

            if EXIT_Directly
                then
                Self.Say ("Anti { Red-Skull } System Enabled\nExiting Tibia ..")
                
                os.exit()

            else
                Self.Say (Frags_Checker)
            end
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
            Self.Say ("Anti { Red-Skull } System Enabled\nExiting Tibia ..")
            
            wait (2000)

            Self.Say ("Bye.., Son of Bitch, Kurwa Skurwysyn , Filho Da Puta")

            os.exit()
        end
    end)
    Module:Delay (1000)
    end)