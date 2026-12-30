# Начало

Проект состоит из файлов. Файл «сервер» работает один на весь сервер, файл «клиент» у каждого игрока отдельно, «модуль» подключается через require("имя"). Кнопка «Запустить» сохраняет и запускает проект, «Автозапуск» запускает его вместе с сервером. Ошибки видны в консоли, нажатие на строку ведёт к месту в коде.

    -- server
    chat.command("hello", function(player, args)
        player:tell("Hello, " .. player.name)
    end, "says hello")
    
    hook.Add("TrainArrived", "my", function(train, station)
        print(train.name, station.name)
    end)

    -- client
    local win = gui.window({ title = "Test", size = { 260, 120 } })
    win:button({ text = "OK", position = { 10, 10 }, clicked = function()
        net.send("pressed", 5)
    end })

Сервер получит нажатие так: net.on("pressed", function(player, n) ... end). Первым значением всегда идёт игрок.

После остановки всё, что сделал скрипт, исчезает: окна, предметы, его поезда, изменённые стрелки, сигналы, погода.
