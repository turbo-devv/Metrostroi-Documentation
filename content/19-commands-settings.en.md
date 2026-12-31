# Commands, settings

    concommand.Add("restart_round", function(player, args)   -- the console F6 and !restart_round in the chat
        if player.isOwner then print("restart", args[1]) end
    end, "restarts the round")
    
    local speed = cvar.create("max_speed", 60, "km/h, the fastest")
    print(speed.value)
    speed.changed:connect(function(v) print("now", v) end)

A setting is kept. Anybody can see it: !max_speed, those with the right to scripts change it: !max_speed 80. Names of commands in Latin letters. chat.announce(text) writes to all.

When a command has the name of a command of the game (!speed, !kick), the one of the script works on this server. Settings in a window instead of the chat: see the part Settings of a script.
