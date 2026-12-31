# Станции, погода

stations.list(), stations.line() по порядку линии, stations.get(номер или имя), stations.nearest(место). Станция: id, name, nameEn, position, platforms, waiting (людей ждёт), trains.

    clock.hour = 22.5            -- clock.moving = true: goes on by itself
    weather.kind = "rain"        -- weather.kinds: all of them; weather.auto = true
    power.rail = false           -- power.stations, power.tunnels: lights
    passengers.density = 150     -- percent; passengers.rush
    timetable.interval = 120     -- seconds between trains
