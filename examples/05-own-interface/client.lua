-- Свой интерфейс вместо обычного: приборы внизу, меню по клавише Q
local ru = screen.language == "ru"
local hud = gui.html({ file = "hud.html", layer = true, expose = { ru = ru } })
local menu = gui.html({ file = "menu.html", layer = true, expose = { ru = ru, maps = interface.maps } })
menu:close()

interface.hide({ "hud", "tools" })
interface.replace("buttons", menu)        -- клавиша Q открывает наше меню

menu.message:connect(function(what, value)
    menu:close()
    if what == "map" then
        interface.join(value)
    elseif what ~= "close" then
        interface.open(what)              -- обычные окна игры: settings, teleport...
    end
end)
hud.message:connect(function() menu:toggle() end)

net.on("ahead", function(info) hud:send("ahead", info) end)

while true do
    local t = player.train
    hud:send("state", {
        driving = t ~= nil and t.driver == player,
        riding = t ~= nil,
        speed = t and t.speed or 0,
        name = t and t.name,
        doors = t ~= nil and t.doorsOpen,
        time = string.format("%02d:%02d", math.floor(clock.hour), math.floor(clock.hour % 1 * 60)),
    })
    task.wait(0.1)
end
