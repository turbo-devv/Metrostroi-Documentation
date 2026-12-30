local ru = screen.language == "ru"
local function L(a, b)
    return ru and a or b
end
local settings, may = net.request("settings")
if not may then
    return     -- окно только у тех, кто может делать объявления
end

local win = gui.window({ title = L("Объявления", "Announcements"), size = { 340, 230 }, visible = false })
win.padding = 8
win.gap = 6
win.layout = "list"
local on = win:button({ size = UDim2.new(1, 0, 0, 30) })
local function showOn()
    on.text = settings.on and L("Объявления включены", "Announcements are on") or L("Объявления выключены", "Announcements are off")
end
on.clicked:connect(function()
    settings.on = not settings.on
    showOn()
end)
win:text({ text = L("Напоминание, раз в (минут):", "The reminder, every (minutes):") })
local minutes = win:input({ value = settings.minutes, maxLength = 3 })
local text = win:input({ value = settings.text, maxLength = 200, placeholder = L("Текст объявления", "The text") })
local row = win:frame({ size = UDim2.new(1, 0, 0, 34), alpha = 1 })
row.layout = "row"
local note = win:text({ textSize = 16 })
local function send()
    local result = net.request("settings", { on = settings.on, minutes = tonumber(minutes.value) or 5, text = text.value })
    note.text = result and L("Сохранено", "Saved") or L("Сервер не ответил", "No answer")
end
row:button({ text = L("Сохранить", "Save"), size = { 110, 30 }, clicked = send })
row:button({ text = L("Объявить сейчас", "Announce now"), size = { 140, 30 }, clicked = function()
    send()
    net.send("now")
end })
showOn()

gui.screen():button({ text = L("Объявления", "Announce"), size = { 96, 28 }, position = UDim2.new(1, -4, 0.5, 16), anchor = Vector2.new(1, 0), clicked = function()
    win:toggle()
end })
