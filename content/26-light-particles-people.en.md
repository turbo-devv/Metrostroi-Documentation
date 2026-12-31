# Light, particles, beams, people

    world.light({ type = "spot", position = pos, range = 40, angle = 70, face = "Bottom" })
    local smoke = world.particles({ position = pos, rate = 30, size = 2, size2 = 6, color = Color3.new(0.6, 0.6, 0.6) })
    smoke:burst(50)
    world.beam({ position = a, to = b, width = 0.2, sag = 3 })
    world.trail({ train = 5, car = 1, width = 2 })
    world.outline({ player = player.id, color = colors.red, through = true })
    part:animate({ size = Vector3.new(8, 1, 8), alpha = 0.5 }, 2, "bounce")
    part:move(pos, 3, "sineInOut")

Light: type ("point", "spot", "surface"), range, angle, color, power, shadow, face.

Particles: image, area, rate, life, speed, spread, size and size2 (at the start and at the end), color and color2, alpha and alpha2, gravity, drag, spin, glow, face, on.

Beam: to, width, width2, color, alpha, image, tile, speed, sag (how a wire hangs), glow. Trail: width, life, color, alpha, image, glow, on.

All of them ride with a train (train, car) and walk with a player (player, bone), as parts do.

Easings for move and animate: linear, sine, quad, cubic, quart, quint, expo, circ, back, bounce, elastic, with In, Out or InOut at the end.

A person (server):

    local n = npc({ position = pos, name = "Guard", look = 1, prompt = "Talk" })
    n.used:connect(function(player) n:face(player) n:pose("wave") n:say("Hello") end)
    n:patrol({ a, b, c }, 2)          -- or n:walk({ a, b }), n:go(pos), n:follow(player), n:stop()

look: the number of the Roblox player whose looks to take, 0: a plain one. shirt, pants, skin, scale. pose: "wave", "sit", "dance", "point", "cheer", "laugh" or the number of an animation. n:go walks round the walls. Without walking and talking world.npc({ ... }) is enough, a client has it too.

world.path(from, to) gives a list of points of the way, world.ground(place): the floor under it, world.sees(a, b): nothing stands between, world.clear() removes all the things of the script.
