# Things in hands

As a weapon in GMod: a thing is described once and then given. The player gets a button below, a click into the world calls used.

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

The place of the click comes from the client of the player: for what matters check the distance and the walls yourself, with world.ray for instance.
