local settings = data.get("settings", { on = true, minutes = 5, text = "Уважаемые пассажиры, не забывайте свои вещи" })

-- 1. Объявления в поездах
trains.arriving:connect(function(train, station)   -- поезд въезжает на платформу
    if settings.on and not train.traffic then
        local ok = train:announce("arrival")
        if not ok then            -- у этого состава нет информатора: текстом
            train:say(station.name)
        end
    end
end)
trains.doorsClosing:connect(function(train)         -- двери начали закрываться
    if not settings.on or train.traffic or not train.station then
        return
    end
    if not train:announce("departure") then
        local n = train:nextStation()
        if n then
            train:say("Следующая станция: " .. n.name)
        end
    end
end)

-- 2. Табло над станциями: сколько до ближайшего поезда
local boards = {}
for _, station in stations.list() do
    boards[station.id] = world.label({ position = station.position + Vector3.new(0, 9, 0), textSize = 18, distance = 120, text = station.name })
end

local function minutesTo(station)
    local best
    for _, t in trains.list() do
        if t.station == station then
            return 0
        end
        local n, meters = t:nextStation()
        if n == station and t.speed > 5 then
            local seconds = meters / math.max(8, t.speed / 3.6)
            best = math.min(best or math.huge, seconds)
        end
    end
    return best
end

task.spawn(function()
    while true do
        for _, station in stations.list() do
            local s = minutesTo(station)
            local line = station.name
            if s == 0 then
                line = line .. ": поезд у платформы"
            elseif s then
                line = line .. string.format(": через %d:%02d", s // 60, s % 60)
            end
            local board = boards[station.id]
            if board.text ~= line then
                board.text = line
            end
        end
        task.wait(2)
    end
end)

-- 3. Напоминание всем
task.spawn(function()
    local last = os.clock()
    while true do
        task.wait(1)
        if settings.on and os.clock() - last > settings.minutes * 60 then
            last = os.clock()
            chat.announce(settings.text)
        end
    end
end)

-- 4. Настройки из окна владельца
net.handle("settings", function(player, new)
    local may = player:can("announce")
    if new and may then
        if type(new.minutes) == "number" then
            settings.minutes = math.clamp(new.minutes, 1, 60)
        end
        if type(new.text) == "string" and #new.text > 0 then
            settings.text = string.sub(new.text, 1, 300)
        end
        settings.on = new.on == true
        data.set("settings", settings)
        print("settings by", player.name)
    end
    return settings, may
end)
net.on("now", function(player)
    if player:can("announce") then
        chat.announce(settings.text)
    end
end)
