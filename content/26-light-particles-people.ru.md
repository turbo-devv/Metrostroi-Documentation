# Свет, частицы, лучи, люди

    world.light({ type = "spot", position = pos, range = 40, angle = 70, face = "Bottom" })
    local smoke = world.particles({ position = pos, rate = 30, size = 2, size2 = 6, color = Color3.new(0.6, 0.6, 0.6) })
    smoke:burst(50)
    world.beam({ position = a, to = b, width = 0.2, sag = 3 })
    world.trail({ train = 5, car = 1, width = 2 })
    world.outline({ player = player.id, color = colors.red, through = true })
    part:animate({ size = Vector3.new(8, 1, 8), alpha = 0.5 }, 2, "bounce")
    part:move(pos, 3, "sineInOut")

Свет: type ("point", "spot", "surface"), range, angle, color, power, shadow, face.

Частицы: image, area, rate, life, speed, spread, size и size2 (в начале и в конце), color и color2, alpha и alpha2, gravity, drag, spin, glow, face, on.

Луч: to, width, width2, color, alpha, image, tile, speed, sag (провис провода), glow. След: width, life, color, alpha, image, glow, on.

Все они, как и детали, ездят с поездом (train, car) и ходят с игроком (player, bone).

Движения для move и animate: linear, sine, quad, cubic, quart, quint, expo, circ, back, bounce, elastic, с окончанием In, Out или InOut.

Человек (сервер):

    local n = npc({ position = pos, name = "Guard", look = 1, prompt = "Talk" })
    n.used:connect(function(player) n:face(player) n:pose("wave") n:say("Hello") end)
    n:patrol({ a, b, c }, 2)          -- or n:walk({ a, b }), n:go(pos), n:follow(player), n:stop()

look: номер игрока Roblox, чей вид взять, 0: простой. shirt, pants, skin, scale. pose: "wave", "sit", "dance", "point", "cheer", "laugh" или номер анимации. n:go обходит стены. Без ходьбы и речи хватит world.npc({ ... }), он есть и на клиенте.

world.path(откуда, куда) даёт список точек пути, world.ground(место): пол под ним, world.sees(a, b): нет ли преграды, world.clear() убирает все предметы скрипта.
