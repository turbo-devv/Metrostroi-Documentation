-- Карьера машиниста: опыт за станции и километры, звания, рекорды.
-- Всё хранится в data и переживает перезапуск сервера
local ranks = require("ranks")
local people = data.get("people", {})      -- [номер игрока] = { name, xp, stations, km, reds, seconds }

local function card(player)
    local id = tostring(player.id)
    local c = people[id]
    if not c then
        c = { xp = 0, stations = 0, km = 0, reds = 0, seconds = 0 }
        people[id] = c
    end
    c.name = player.name
    return c
end
local function rankOf(xp)
    local best = 1
    for i, r in ranks do
        if xp >= r.need then
            best = i
        end
    end
    return best
end
local function add(player, xp)
    local c = card(player)
    local before = rankOf(c.xp)
    c.xp = math.max(0, c.xp + xp)
    local now = rankOf(c.xp)
    if now > before then
        chat.announce(player.name .. ": " .. ranks[now].name)
        net.send(player, "rank", now)
    end
end

-- опыт
trains.arrived:connect(function(train, station)
    local p = train.driver
    if p and p.vars.last ~= station.id then     -- дважды за одну станцию не платим
        p.vars.last = station.id
        card(p).stations += 1
        add(p, 25)
    end
end)
trains.signalPassed:connect(function(train, signal, red)
    if red and train.driver then
        card(train.driver).reds += 1
        add(train.driver, -100)
        train.driver:tell("Проезд красного: минус 100 опыта")
    end
end)
timer.Create("way", 1, 0, function()
    for _, p in players.list() do
        local t = p.driving
        if t and t.speed > 3 then
            local c = card(p)
            c.km += t.speed / 3600
            c.seconds += 1
            p.vars.way = (p.vars.way or 0) + t.speed / 3600
            if p.vars.way >= 1 then             -- целый километр
                p.vars.way -= 1
                add(p, 10)
            end
        end
    end
end)
timer.Create("save", 30, 0, function() data.set("people", people) end)
hook.Add("ShutDown", "save", function() data.set("people", people) end)

-- длинные составы только тем, кто дорос
hook.Add("CanSpawnTrain", "rank", function(player, kind, cars)
    local r = ranks[rankOf(card(player).xp)]
    if cars > r.cars and not player.isOwner then
        player:tell(r.name .. ": не больше " .. r.cars .. " вагонов")
        return false
    end
end)

-- страница
net.handle("profile", function(player)
    local top = {}
    for _, c in people do
        table.insert(top, { name = c.name, xp = c.xp, rank = rankOf(c.xp), stations = c.stations, km = c.km })
    end
    table.sort(top, function(a, b) return a.xp > b.xp end)
    return { me = card(player), rank = rankOf(card(player).xp), ranks = ranks, top = table.move(top, 1, 10, 1, {}) }
end)
chat.command("rank", function(player)
    local c = card(player)
    player:tell(ranks[rankOf(c.xp)].name .. ", " .. c.xp)
end, "звание и опыт")
