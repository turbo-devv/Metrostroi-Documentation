-- Живая схема: где стоят и едут поезда. Подходит любой карте
local watching = {}

local function report()
    local list = {}
    for _, t in trains.list() do
        local station, distance = t:nextStation()
        if t.station or station then
            table.insert(list, {
                id = t.id, name = t.name, driver = t.driver and t.driver.name, speed = math.floor(t.speed),
                at = t.station and t.station.id, next = station and station.id, distance = distance,
            })
        end
    end
    return list
end

net.handle("line", function()
    local list = {}
    for _, s in stations.line() do
        table.insert(list, { id = s.id, name = s.name, en = s.nameEn, waiting = s.waiting })
    end
    return list
end)
net.on("watch", function(player, on) watching[player.id] = on and player or nil end)
players.left:connect(function(player) watching[player.id] = nil end)

net.handle("go", function(player, id)
    local s = stations.get(id)
    if not s or player.driving then
        return false
    end
    player:teleport(s)
    return true
end)

timer.Create("map", 1, 0, function()
    if next(watching) then
        local list = report()
        for _, player in watching do
            net.send(player, "trains", list)
        end
    end
end)
