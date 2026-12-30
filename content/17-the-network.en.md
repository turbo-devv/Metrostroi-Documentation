# The network

    -- server
    net.send(player, "name", 1, "text", { a = 5 }, train)
    net.sendAll("name", 1)
    net.on("name", function(player, ...) end)
    net.handle("price", function(player, what) return 100 end)   -- answers request
    local answer = net.request(player, "ready?")                 -- asks a client, 10 s
    state.set("score", 5)                                        -- all clients see it, newcomers too
    
    -- client
    net.send("name", 1)
    net.on("name", function(...) end)
    local price = net.request("price", "lamp")
    print(state.get("score"))
    state.changed:connect(function(name, value) end)

Numbers, strings, true/false, tables, Vector3, CFrame, Color3, trains, players, stations, signals and switches can be sent. Functions cannot.

Do not trust a client: it can send anything. Check the type and the right, player:can("..."), on the server.
