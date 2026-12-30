# Commands, settings

    concommand.Add("restart_round", function(player, args)   -- the console F6 and !restart_round in the chat
        if player.isOwner then print("restart", args[1]) end
    end, "restarts the round")
    
    local speed = cvar.create("max_speed", 60, "km/h, the fastest")
    print(speed.value)
    speed.changed:connect(function(v) print("now", v) end)

A setting is kept. Anybody can see it: !max_speed, those with the right to scripts change it: !max_speed 80. Names of commands in Latin letters. chat.announce(text) writes to all.
