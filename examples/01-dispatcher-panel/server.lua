-- Сервер: собирает сведения о поездах и выполняет приказы
local watching = {}   -- кто сейчас смотрит на пульт

local function report()
    local list = {}
    for _, t in trains.list() do
        local nextStation, distance = t:nextStation()
        table.insert(list, {
            train = t, id = t.id, name = t.name, speed = math.floor(t.speed + 0.5),
            station = t.station, nextStation = nextStation, distance = distance,
            red = t.signalRed, signal = t.signal and t.signal.name, doors = t.doorsOpen,
            driver = t.driver, auto = t.autopilot, people = t.passengers,
        })
    end
    return list
end

net.on("watch", function(player, on)
    watching[player.id] = on and player or nil
    if on then
        net.send(player, "trains", report(), player:can("tmove"))
    end
end)
players.left:connect(function(player)
    watching[player.id] = nil
end)

task.spawn(function()
    while true do
        task.wait(1)
        if next(watching) then
            local list = report()
            for _, player in watching do
                net.send(player, "trains", list, player:can("tmove"))
            end
        end
    end
end)

-- приказы: имя -> функция(игрок, поезд, значение)
local orders = {}
function orders.stop(player, t)
    t:stop()
end
function orders.doors(player, t)
    if t.doorsOpen then
        return t:closeDoors()
    elseif t.speed < 1 and t.station then
        return t:openDoors()
    end
    return false, "not at a platform"
end
function orders.signal(player, t)
    local s = t.signal
    if not s then
        return false, "no signal"
    end
    return s:open()
end
function orders.say(player, t, text)
    t:say(text)
end
function orders.go(player, t)
    if t.driver then
        return false, "there is a driver"
    end
    if not t.autopilot then
        t:start()              -- включает всё на пульте
        if not pcall(function() t.autopilot = true end) then
            return false, "this train has no autopilot"
        end
        task.wait(2)
    end
    if t.station then
        return t:go()          -- закрывает двери и отправляется
    end
end
function orders.remove(player, t)
    t:remove()
end

net.handle("order", function(player, name, t, value)
    if not player:can("tmove") then
        return false, "no right"
    end
    local f = orders[name]
    if not f or typeof(t) ~= "Train" or not t.exists then
        return false, "no such train"
    end
    local ok, why = f(player, t, value)
    print(player.name, name, t)
    return ok ~= false, why
end)

net.handle("spawn", function(player, station)
    if not player:can("mass") then
        return false, "no right"
    end
    local kind = trains.types()[1]
    for _, x in trains.types() do
        if x.id == "81-760" then     -- у этого поезда есть автопилот
            kind = x
        end
    end
    local t, why = trains.spawn({ type = kind.id, cars = 3, station = station })
    return t ~= nil, why
end)

net.handle("server", function(player, what, value)
    if what == "power" and player:can("power") then
        power.rail = not power.rail
        return power.rail
    elseif what == "weather" and player:can("time") then
        weather.kind = value
        return true
    end
    return nil
end)
