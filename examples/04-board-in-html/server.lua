-- Сервер: раз в секунду рассказывает страницам о поездах
task.spawn(function()
    while true do
        local list = {}
        for _, t in trains.list() do
            table.insert(list, {
                id = t.id, name = t.name, speed = math.floor(t.speed + 0.5),
                station = t.station and t.station.name or "",
                people = t.passengers or 0,
            })
        end
        net.sendAll("trains", list)
        task.wait(1)
    end
end)

net.handle("say", function(player, id, text)
    if not player:can("tmove") then
        return "no right"
    end
    for _, t in trains.list() do
        if t.id == id and type(text) == "string" and #text <= 200 then
            t:say(text)
            return "ok"
        end
    end
    return "no such train"
end)
