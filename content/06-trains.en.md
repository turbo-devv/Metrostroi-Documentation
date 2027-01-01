# Trains

trains.list(), trains.get(id), trains.types(). What can be chosen for a train of a type: trains.options(type), a list of { key, name, values }, the first value is the usual one. To place one (server, up to 12 for a project):

    local t, why = trains.spawn({ type = "81-717", cars = 4, station = 1, platform = 1, autopilot = false })
    if not t then print(why) end   -- "taken", "too long", "no track here"

Instead of station: position (a Vector3 near rails) and facing. owner = player gives it to him. cold = true places it without power.

To read: id, type, name, exists, owner, driver, speed (km/h), position, cframe, cars, cab, derailed, doorsLeft, doorsRight, doorsOpen, passengers, station, platform, direction, stopOffset (m from the head to the stopping mark: above 0 it is ahead, below 0 the train went past it), signal, signalDistance (m), signalRed, limit, controller, reverser, brake, route, sign, autopilot, traffic, timetable, announced (what the informer has already said at this platform: "arrival", "departure" or nil), departure (when the train is to leave, while it stands with its doors opened: { time, left (s), by = "timetable" or "interval" since the last train, last = the last station }, otherwise nil).

To set (server): route, sign, keep (stays without its owner), autopilot (the 81-760 and the other trains of the traffic have it; the 81-717 has none and gives an error).

Actions (server): t:start() switches the desk on, t:stop(), t:push(km/h), t:control(what, value): controller, reverser, brake, battery, horn, vigilance, resetRelay; t:press(button, s), t:openDoors("left"), t:closeDoors() (the doors obey only a train that is on and has its reverser out of 0: t:start(), then t:control("reverser", 1); the sides are those of the cab in use), t:go() sends the autopilot off, t:announce("arrival") or t:announce("departure") (at a platform the informer is first set to the station the train is at; with nothing to say it gives false, the reason and its kind: "end" the last station, "busy" the previous one still plays, "line" and "way" the informer is set to another line or direction), t:say(text), t:riders(), t:derail(), t:rerail(), t:makeTimetable(to station), t:nextStation() gives the station and the metres to it along the rails, t:distanceTo(station or point) the metres in a straight line, t:remove(). Many give true or false and the reason.

Events: trains.added, removed, arrived, departed, doorsOpened, doorsClosing, doorsClosed, arriving, signalPassed, driverChanged, derailed, started, stopped. Each has :connect(function).
