# Предметы в руках

Как оружие в GMod: предмет описывают один раз, потом выдают. У игрока внизу появляется кнопка, щелчок по миру вызывает used.

    items.register({
        id = "lamp", name = "Lamp", delay = 0.5,
        look = { size = Vector3.new(0.3, 0.3, 1), color = Color3.new(1, 1, 0), light = 20 },
        used = function(player, pos, normal, other)   -- left button or a tap
            world.part({ position = pos, size = 1, light = 10 })
            if other then other:tell("hello from " .. player.name) end
        end,
        used2 = function(player, pos) end,            -- right button
        taken = function(player) end, put = function(player) end,
    })
    players.joined:connect(function(p) p:give("lamp") end)

Место щелчка присылает клиент игрока: для важных вещей проверяйте расстояние и препятствия сами, например через world.ray.
