# Сеть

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

Передаются числа, строки, true/false, таблицы, Vector3, CFrame, Color3, поезда, игроки, станции, сигналы, стрелки. Функции не передаются.

Не верьте клиенту: он может прислать что угодно. Проверяйте тип и право, player:can("..."), на сервере.
