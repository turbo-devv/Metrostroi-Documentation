# Сигналы, стрелки

У каждого игрока свои стрелки и сигналы. Без игрока последним значением скрипт меняет их всем, с игроком только ему.

    local s = signals.get("NK12")
    if s then
        local ok, why = s:open()        -- s:open(route), s:open(nil, player)
        s:close()
        s:reset()                       -- as the game wants it
        s.changed:connect(function(red) print(s.name, red) end)
    end
    local q = switches.get("1")
    if q then q:set(true) end           -- true: diverging. false in reply: occupied

Сигнал: name, position, red, code, routes, s:isRed(игрок). Стрелка: name, position, diverging, occupied, changed. Ещё: signals.list(), signals.near(место), signals.openRoute(имя), signals.closeRoute(имя), switches.list().
