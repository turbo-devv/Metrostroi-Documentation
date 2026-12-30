-- Клиент: окно пульта
local ru = screen.language == "ru"
local function L(a, b)
    return ru and a or b
end

local width = math.min(620, screen.size.X - 10)
local win = gui.window({ title = L("Пульт диспетчера", "Dispatcher panel"), size = { width, math.min(380, screen.size.Y - 60) }, visible = false })
win.padding = 6
win.gap = 4
win.layout = "list"
local list = win:scroll({ size = UDim2.new(1, 0, 1, -76) })
list.gap = 3
list.layout = "list"
local status = win:text({ textSize = 16, size = UDim2.new(1, 0, 0, 20) })
local low = win:frame({ size = UDim2.new(1, 0, 0, 34), alpha = 1 })
low.gap = 4
low.layout = "row"

local function order(name, train, value)
    task.spawn(function()
        local ok, why = net.request("order", name, train, value)
        status.text = ok and L("Выполнено", "Done") or L("Не вышло: ", "Failed: ") .. tostring(why)
    end)
end

-- одна строка на поезд; строки живут, пока жив поезд
local rows = {}
local function makeRow(id)
    local row = { root = list:frame({ size = UDim2.new(1, -10, 0, 58), order = id }) }
    row.root.padding = 3
    row.info = row.root:text({ size = UDim2.new(1, 0, 0, 24), textSize = 17, wrap = false })
    local buttons = row.root:frame({ position = UDim2.new(0, 0, 0, 25), size = UDim2.new(1, 0, 0, 28), alpha = 1 })
    buttons.gap = 3
    buttons.layout = "row"
    local w = math.floor((width - 50) / 5)
    for _, b in { { "stop", L("Стоп", "Stop") }, { "go", L("Пуск", "Go") }, { "doors", L("Двери", "Doors") }, { "signal", L("Сигнал", "Signal") }, { "remove", L("Убрать", "Remove") } } do
        buttons:button({ text = b[2], size = { w, 26 }, clicked = function()
            order(b[1], row.train)
        end })
    end
    row.buttons = buttons
    return row
end

net.on("trains", function(data, may)
    local seen = {}
    for _, t in data do
        seen[t.id] = true
        local row = rows[t.id] or makeRow(t.id)
        rows[t.id] = row
        row.train = t.train
        row.buttons.visible = may
        local place = t.station and t.station.name or t.nextStation and L("до ", "to ") .. t.nextStation.name or "-"
        local who = t.driver and t.driver.name or t.auto and L("автопилот", "autopilot") or L("без машиниста", "no driver")
        row.info.text = string.format("#%d %s, %d %s, %s, %s%s", t.id, t.name, t.speed, L("км/ч", "km/h"), place, who, t.red and L(", впереди красный", ", red ahead") or "")
        row.info.textColor = t.red and Color3.fromRGB(150, 0, 0) or Color3.new(0, 0, 0)
    end
    for id, row in rows do
        if not seen[id] then
            row.root:destroy()
            rows[id] = nil
        end
    end
    if #data == 0 then
        status.text = L("Поездов на карте нет", "No trains on the map")
    end
end)

local which = 0
low:button({ text = L("Новый поезд", "New train"), size = { 106, 30 }, clicked = function()
    local all = stations.list()
    which = which % #all + 1
    status.text = L("Ставлю на станцию ", "Placing at ") .. all[which].name
    local ok, why = net.request("spawn", all[which].id)
    status.text = ok and all[which].name .. L(": готово", ": done") or L("Не вышло: ", "Failed: ") .. tostring(why)
end })
low:button({ text = L("Напряжение", "Voltage"), size = { 100, 30 }, clicked = function()
    local on = net.request("server", "power")
    status.text = on == nil and L("Нет права", "No right") or on and L("Напряжение подано", "The voltage is on") or L("Напряжение снято", "The voltage is off")
end })
local kinds = { "clear", "rain", "snow", "fog" }
local k = 0
low:button({ text = L("Погода", "Weather"), size = { 80, 30 }, clicked = function()
    k = k % #kinds + 1
    net.request("server", "weather", kinds[k])
end })

local function toggle()
    win:toggle()
    net.send("watch", win.visible)
end
win.closed:connect(function()
    net.send("watch", false)
end)
input:bind("K", toggle)
gui.screen():button({ text = L("Пульт", "Panel"), size = { 80, 28 }, position = UDim2.new(1, -4, 0.5, -48), anchor = Vector2.new(1, 0), clicked = toggle })
