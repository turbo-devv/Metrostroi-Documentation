-- Свой интерфейс вместо обычного: скорость внизу, меню по клавише Q. Клиент
local ru = screen.language == "ru"
local hud = gui.html({ file = "hud.html", layer = true, expose = { ru = ru } })
local menu = gui.html({ file = "menu.html", layer = true, expose = { ru = ru } })
menu:close()

interface.hide({ "hud", "tools" })
interface.replace("buttons", menu) -- клавиша Q открывает нашу панель

local OPEN = { spawn = true, settings = true, teleport = true, maps = true }
menu.message:connect(function(what)
    menu:close()
    if OPEN[what] then
        interface.open(what)
    end
end)
hud.message:connect(function()
    menu:toggle()
end)

while true do
    local t = player.train
    hud:send("state", {
        inTrain = t ~= nil,
        speed = t and math.floor(t.speed + 0.5) or 0,
        name = t and t.name or "",
        doors = t ~= nil and t.doorsOpen,
        time = string.format("%02d:%02d", math.floor(clock.hour), math.floor(clock.hour % 1 * 60)),
    })
    task.wait(0.25)
end
