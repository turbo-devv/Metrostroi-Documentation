# Готовые окна, меню и голосования

Клиентский скрипт для этого не нужен. ui.confirm, ui.menu, ui.ask, ui.form и vote ждут ответа и возвращают nil, если игрок закрыл окно или время вышло.

    -- server
    ui.notify(player, "Hello", { title = "News", seconds = 5 })     -- nil instead of player: to all
    ui.banner(nil, "Start!", { seconds = 3 })
    ui.hud(player, "score", "Score: 5", { corner = "topRight" })    -- nil text removes it
    ui.progress(player, "work", 0.4, "Repair")
    ui.board(nil, "top", { title = "Top", columns = { "Name", "km" }, rows = { { "Ann", 12 } } })
    if ui.confirm(player, "Begin?") then
        local what = ui.menu(player, "What?", { "Tea", "Coffee" })
        local name = ui.ask(player, "Name?")
        local form = ui.form(player, "Order", {
            { key = "n", text = "Count", kind = "number", min = 1, max = 10 },
            { key = "hot", text = "Hot", kind = "check", value = true },
        })
    end
    local winner, counts = vote({ question = "Next?", options = { "A", "B" }, seconds = 20 })

corner: topLeft, top, topRight, left, right, bottomLeft, bottom, bottomRight. ui.clear(player) убирает всё.

На клиенте те же функции без игрока, и ещё детали окон:

    -- client
    local w = gui.window({ title = "Panel", size = UDim2.fromOffset(400, 300) })
    ui.tabs(w, {
        { "List", function(p) ui.table(p, { "Name", "km" }, { { "Ann", 5 }, { "Bob", 9 } }) end },
        { "Settings", function(p)
            ui.slider(p, { text = "Volume", min = 0, max = 10, step = 1, changed = print })
            ui.check(p, "Signals", true, print)
            ui.select(p, { "One", "Two" }, "One", print)
            ui.number(p, "Cars", 5, { min = 1, max = 8 })
            ui.chart(p, { 3, 5, 2, 8 }, { line = true })
        end },
    })

Ещё ui.button, ui.label, ui.input, ui.bar, ui.line (строка).
