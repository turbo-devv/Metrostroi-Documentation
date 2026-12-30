# Signals, switches

Every player has switches and signals of his own. Without a player as the last value a script changes them for all, with one only for him.

    local s = signals.get("NK12")
    if s then
        local ok, why = s:open()        -- s:open(route), s:open(nil, player)
        s:close()
        s:reset()                       -- as the game wants it
        s.changed:connect(function(red) print(s.name, red) end)
    end
    local q = switches.get("1")
    if q then q:set(true) end           -- true: diverging. false in reply: occupied

A signal: name, position, red, code, routes, s:isRed(player). A switch: name, position, diverging, occupied, changed. Also: signals.list(), signals.near(place), signals.openRoute(name), signals.closeRoute(name), switches.list().
