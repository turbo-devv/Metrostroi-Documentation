# Points, statistics, teams, rounds

On the server. Points, statistics, items and roles are kept between visits. Points cannot be bought for Robux.

    economy.add(player, 50)    economy.take(player, 20)    economy.pay(a, b, 10)
    print(economy.get(player), economy.top(10)[1].name)

    stats.add(player, "km", 5)    stats.best(player, "speed", 78)    stats.top("km", 10)

    inventory.define("tea", { name = "Tea", max = 5, use = function(player) player.health = 100 end })
    inventory.add(player, "tea", 2)    inventory.open(player)

    teams.create({ id = "red", name = "Red", color = colors.red, max = 10 })
    teams.join(player, "red")    teams.balance()    teams.tell("red", "Go!")

    roles.give(player, "inspector")    roles.has(player, "inspector")

    rounds({ players = 2, wait = 10, length = 120,
        start = function(r) ui.banner(nil, "Round " .. r.number) end,
        tick = function(left, r) ui.hud(nil, "t", string.time(left)) end,
        stop = function(r, why) print(why) end })

    bus.on("sold", function(project, what) end)     -- other projects of the server
    bus.emit("sold", "tea")

Statistics are written once a minute and when a player leaves. Also: players.near(place, radius), players.nearest, players.random, players.count, players.byRank, trains.near, trains.count.
