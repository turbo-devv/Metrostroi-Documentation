# The start

A project is made of files. A "server" file runs once for the whole server, a "client" file for every player, a "module" is taken with require("name"). Run saves and starts the project, Autostart starts it together with the server. Errors are in the console, a press on the line leads to the place in the code.

    -- server
    chat.command("hello", function(player, args)
        player:tell("Hello, " .. player.name)
    end, "says hello")
    
    hook.Add("TrainArrived", "my", function(train, station)
        print(train.name, station.name)
    end)

    -- client
    local win = gui.window({ title = "Test", size = { 260, 120 } })
    win:button({ text = "OK", position = { 10, 10 }, clicked = function()
        net.send("pressed", 5)
    end })

The server gets it so: net.on("pressed", function(player, n) ... end). The first value is always the player.

After a stop all the script has made is gone: windows, things, its trains, the switches, signals and weather it changed.
