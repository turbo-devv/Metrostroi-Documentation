# Интернет

Только на сервере и только сайты, которые разрешил владелец сервера: проект, кнопка «Интернет». Проект покажет там адреса, найденные в коде.

    local ok, r = pcall(http.request, {
        url = "https://api.site.com/scores", method = "POST",
        headers = { Authorization = "Bearer abc" }, body = { points = 5 },   -- a table goes as JSON
    })
    if ok and r.ok then
        print(r.status, json.decode(r.body))
    end
    local page = http.get("https://api.site.com/list?" .. http.query({ page = 1 }))
    print(page.status, #page.body)
    
    http.Fetch("https://api.site.com/a", function(body, size, headers, code)   -- as in GMod
        print(code, size)
    end, function(why) print("failed", why) end)

Ещё: http.post(адрес, тело), http.Post(адрес, поля, успех, ошибка), HTTP(таблица), http.encode(строка), http.allowed(адрес).

Пределы: 30 запросов в минуту на проект, 120 на сервер, 4 сразу, отправить до 100000 знаков, получить до 500000, ждать 15 с. IP-адреса, другие порты, локальные имена и сайты Roblox закрыты. Код из интернета запускать нельзя: у проекта с интернетом выключен loadstring.

Не отправляйте на сайты личные сведения игроков и их переписку. Ключи пишите в серверный файл: игрокам он не передаётся, но его видят все, у кого есть право на скрипты. Проверяйте то, что пришло: сайт может прислать что угодно.
