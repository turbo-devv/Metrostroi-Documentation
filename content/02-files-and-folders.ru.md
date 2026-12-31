# Файлы и папки проекта

Проект раскладывается по папкам. При создании файла выбирается окончание: .lua, .html, .css, .js, .json, .txt или .md. Папка пишется в имени: web/style.css.

    server/main.lua        client/main.lua        shared/util.lua
    web/index.html         web/style.css          web/app.js
    data/prices.json       server/secret.json     README.md

    local util = require("../shared/util")            -- from the file that asks; "/shared/util" from the top
    local prices = files.json("/data/prices.json")
    local text = files.read("/README.md")
    for _, name in files.list("data") do print(name, files.size("/" .. name)) end
    print(files.exists("/data/x.json"), #files.lines("/README.md"))

Где работает .lua, решает первая папка: server, client или shared. Файлы из server/ игрокам не отправляются, даже .json.

Редактор раскрашивает все эти языки и сразу подчёркивает ошибку с номером строки.

Страница находит свои файлы как обычный сайт: в web/index.html хватит href="style.css" и src="app.js". fetch("/data/prices.json") читает файл проекта.
