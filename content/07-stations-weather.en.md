# Stations, weather

stations.list(), stations.line() in the order of the line, stations.get(id or name), stations.nearest(place). A station: id, name, nameEn, position, platforms, waiting (people), trains.

    clock.hour = 22.5            -- clock.moving = true: goes on by itself
    weather.kind = "rain"        -- weather.kinds: all of them; weather.auto = true
    power.rail = false           -- power.stations, power.tunnels: lights
    passengers.density = 150     -- percent; passengers.rush
    timetable.interval = 120     -- seconds between trains
