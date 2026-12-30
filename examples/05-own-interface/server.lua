-- Сервер: дважды в секунду говорит каждому, кто в кабине, что впереди
while true do
    for _, p in players.list() do
        local t = p.driving
        if t then
            local station, distance = t:nextStation()
            net.send(p, "ahead", {
                next = station and station.name,
                distance = distance and math.floor(distance),
                at = t.station and t.station.name,       -- стоим у платформы
                limit = t.limit,                         -- разрешённая скорость, км/ч
                red = t.signalRed,
                signal = t.signalDistance and math.floor(t.signalDistance),
                people = t.passengers,
            })
        end
    end
    task.wait(0.5)
end
