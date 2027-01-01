# Интерфейс игры

Клиентский скрипт может спрятать любую часть обычного интерфейса игры, поставить на её место свою или перекрасить. Игра при этом работает как раньше. Когда скрипт остановлен или игрок нажал «Скрыть окна скриптов», всё возвращается само.

    -- client
    interface.hide("hud")                    -- одна часть
    interface.hide({ "hud", "buttons" })     -- несколько
    interface.hide("all")                    -- весь интерфейс
    interface.show("hud")                    -- вернуть
    print(interface.hidden("hud"))
    for _, name in interface.parts() do print(name) end

Части: hud (текст в углу: FPS, скорость, станция), buttons (ряд кнопок по клавише Q и стрелка), tools (инструменты слева сверху), spawn (окно нового состава, F1), settings (F2), teleport (F3), console, admin, controls, keys, access, skins, server, schedule, dispatcher, telemetry, notices (объявления и голосования), tips (подсказки у дверей и кнопок), mobile (кнопки телефона), maps (выбор карты), dance, chat, players.

Замена. Если часть открывается клавишей или кнопкой, вместо неё откроется и закроется ваше окно:

    -- client: своя панель по клавише Q
    local bar = gui.html({ file = "bar.html", layer = true })
    bar:close()
    interface.replace("buttons", bar)     -- окно gui.window, страница gui.html или элемент

    interface.opened:connect(function(name)
        print("игрок хотел открыть:", name)
    end)

Открыть и закрыть обычные окна из своей панели, перейти на другую карту:

    interface.open("settings")
    interface.close("settings")
    for _, m in interface.maps() do print(m.id, m.title, m.players, m.here) end
    interface.join("mpl")                 -- не чаще раза в 10 секунд

Перекрасить, не меняя устройства:

    interface.style("settings", {
        back = Color3.fromRGB(30, 32, 36), button = Color3.fromRGB(60, 64, 70),
        text = Color3.fromRGB(240, 240, 240), border = Color3.fromRGB(20, 20, 20),
        font = Enum.Font.Oswald, corner = 6, transparency = 0.1,
    })
    interface.style("settings", nil)      -- как было

Общий вид для дополнений. Одно дополнение задаёт цвета, шрифт и углы, остальные читают их и перекрашиваются сами:

    -- client: задать (последний вызов главный; nil вернёт как было, при остановке скрипта это делается само)
    interface.theme({
        accent = Color3.fromHex("#E53935"), back = Color3.fromHex("#16191E"), text = Color3.new(1, 1, 1),
        font = Enum.Font.Oswald, corner = 14, transparency = 0.1,
        moving = false,       -- true: игрок сейчас расставляет панели, дайте ему двигать ваши
    })

    -- client: прочитать в своём дополнении
    local function paint()
        local t = interface.theme()          -- nil: вид никто не задал, рисуйте как обычно
        panel.color = t and t.back or Color3.fromRGB(163, 162, 165)
    end
    paint()
    interface.themed:connect(paint)

Любое поле можно не писать, поэтому проверяйте его перед чтением. Карточки gui.card берут этот вид сами. Так работают «Новый интерфейс» и все дополнения Metrostroi Roblox.

Своя строка в углу, среди FPS и скорости (до пяти на скрипт; уходит сама, когда скрипт остановлен):

    interface.line("informer", "Автоинформатор: включён")
    interface.line("informer", nil)       -- убрать
    interface.lines()                     -- строки всех скриптов, если вы спрятали hud и рисуете своё

Кнопка вашего дополнения в общем списке (клавиша F7, на телефоне кнопка «Дополнения»), чтобы не занимать экран и клавиши:

    local b = interface.action("Shop", function() win:toggle() end)
    b:remove()

Из JavaScript то же самое: lua.interface.hide("hud").

Спрятать нельзя: список запущенных скриптов (клавиша F7 или /scripts в чате), где игрок отключает окна скриптов и возвращает обычный интерфейс, редактор скриптов у тех, кому он разрешён, и окна самого Roblox. На телефоне не прячьте mobile, если не сделали свои кнопки: без них нельзя ходить.
