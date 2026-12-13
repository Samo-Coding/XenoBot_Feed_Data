for i=0,getmessages("Server Log") .count-1  
do 
    if getmessages("Server Log")[getmessages("Server Log") .count-1 ].text:find("Warning! The murder of .+ was not justified.") 
    then 
        setcavebot("off") 
        settargeting("off")
        setsettings("Settings\\Alerts\\Disconnect\\PlaySound", "no")
        setsettings("Settings\\Actions\\List\\Auto Reconnect\\Enabled", "no")
        wait(5000,10000) 
        closetibia() 
    end 
end