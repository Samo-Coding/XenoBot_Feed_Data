Module.New('Script Control', function(Sender)
    if talk == true
        then
            Self.PrivateMessage("Samoxx", "Botting [Samoxx] Script Drakens Wall")
            wait (500)
            Self.PrivateMessage("Samox", "Botting [Samoxx] Script Drakens Wall")
            wait (500)
            Self.PrivateMessage("Mini Samoxx", "Botting [Samoxx] Script Drakens Wall")
            wait (500)
            Self.PrivateMessage("Samoxx Knight", "Botting [Samoxx] Script Drakens Wall")
            wait (500)
            Self.PrivateMessage("Samoxx Mort", "Botting [Samoxx] Script Drakens Wall")
        end
        Sender:Delay(20000)
    end)

PrivateMessageProxy.OnReceive("Replier1", function (_, speaker, level, text)
    if speaker == "Samoxx"
        or "Samox"
        or "Mini Samoxx"
        or "Samoxx Knight"
        or "Samoxx Mort"
        then

            if text == "Shutup"
                then
                talk = false
            end

            if text == "Talk"
                then
                talk = true
            end

            if text == "Stop"
                then
                Cavebot.Stop()
            end

            if text == "Start"
                then
                Cavebot.Start()
            end

            if text == "Exit"
                then
                os.exit()
            end
        end
    end)