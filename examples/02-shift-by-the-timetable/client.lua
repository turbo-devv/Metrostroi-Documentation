local ru = screen.language == "ru"
local function L(a, b)
    return ru and a or b
end

-- полоса сверху: куда едем, сколько осталось, очки
local hud = gui.screen():frame({ anchor = Vector2.new(0.5, 0), position = UDim2.new(0.5, 0, 0, 4), size = { 330, 50 }, visible = false })
local where = hud:text({ position = { 8, 2 }, size = UDim2.new(1, -16, 0, 22), bold = true, wrap = false })
local score = hud:text({ position = { 8, 25 }, size = UDim2.new(1, -16, 0, 22), wrap = false })
local points, due, target = 0, nil, nil

local function show()
    score.text = L("Очки: ", "Points: ") .. points
end

screen.frame:connect(function()
    if not due then
        return
    end
    local left = math.floor(due - server.time())
    where.text = target.name .. ": " .. (left >= 0 and string.format("%d:%02d", left // 60, left % 60) or L("опоздание ", "late ") .. -left .. L(" с", " s"))
    where.textColor = left < 0 and Color3.fromRGB(170, 0, 0) or Color3.new(0, 0, 0)
end)

local win = gui.window({ title = L("Смена", "Shift"), size = { 300, 300 }, visible = false })
win.padding = 8
win.layout = "list"
local text = win:text({ size = UDim2.new(1, 0, 0, 66), valign = "top" })
local go = win:button({ text = "", size = UDim2.new(1, 0, 0, 32) })
win:text({ text = L("Рекорды сервера", "Records of the server"), bold = true })
local board = win:scroll({ size = UDim2.new(1, 0, 1, -140) })
board.layout = "list"
local onShift = false

local function showTop(list)
    board:clear()
    for i, r in list do
        board:text({ text = i .. ". " .. r.name .. ": " .. r.points })
    end
end
local function refresh()
    go.text = onShift and L("Закончить смену", "End the shift") or L("Выйти на смену", "Go on shift")
end
go.clicked:connect(function()
    net.send("shift")
end)

net.on("need", function()
    text.text = L("Сначала сядьте в кабину своего поезда.", "First take the cab of your train.")
end)
net.on("begin", function()
    onShift, points, due = true, 0, nil
    hud.visible = true
    where.text = L("Отправляйтесь по готовности", "Leave when ready")
    show()
    refresh()
    win:close()
end)
net.on("leg", function(station, time)
    target, due = station, time
end)
net.on("points", function(total, change, why)
    points = total
    show()
    if why == "arrival" then
        due = nil
        where.text = L("Прибытие: +", "Arrival: +") .. change
    end
    score.textColor = change < 0 and Color3.fromRGB(170, 0, 0) or Color3.fromRGB(0, 100, 0)
    task.wait(1.5)
    score.textColor = Color3.new(0, 0, 0)
end)
net.on("over", function(total, count, best, why, list)
    onShift, due = false, nil
    hud.visible = false
    text.text = L("Смена окончена. Станций: ", "The shift is over. Stations: ") .. count .. L(", очки: ", ", points: ") .. total .. (best and L(". Новый рекорд!", ". A new record!") or "")
    showTop(list)
    refresh()
    win:open()
end)

gui.screen():button({ text = L("Смена", "Shift"), size = { 80, 28 }, position = UDim2.new(1, -4, 0.5, -16), anchor = Vector2.new(1, 0), clicked = function()
    win:toggle()
    if win.visible then
        showTop(net.request("top") or {})
    end
end })
text.text = L("Ведите поезд от станции к станции и укладывайтесь во время.", "Take the train from station to station and keep to the time.")
refresh()
