# HTML, CSS, JavaScript

Интерфейс можно сделать обычной веб-страницей. Файлы проекта с окончанием .html, .css и .js: страница, стили и скрипт, .json и .txt: данные. Если в проекте есть index.html и нет файлов «клиент», страница откроется сама.

    -- client
    local page = gui.html({
        file = "page.html",            -- or html = "<h1>...</h1>", css = "...", js = "..."
        title = "Trains", size = Vector2.new(500, 400),
        -- layer = true                -- over the whole screen, without a window
        expose = { add = function(a, b) return a + b end },   -- add(1, 2) in JavaScript
        closed = function() print("closed") end,
    })
    page:send("speed", 40)                       -- to JavaScript
    page.message:connect(function(name, ...) end)  -- from JavaScript
    page:close()  page:open()  page:toggle()  page:destroy()

    <!-- page.html -->
    <link rel="stylesheet" href="style.css">
    <h1>Speed: <span id="v">0</span></h1>
    <button id="b">Stop</button>
    <script src="app.js"></script>
    
    // app.js
    page.on('speed', v => document.getElementById('v').textContent = v);
    b.addEventListener('click', async () => {
        const ok = await net.request('stop');   // net.handle on the server
        page.send('done', ok);                  // to the client script
    });
    net.on('news', text => alert(text));
    console.log(lua.trains.list().length);      // the whole client API of Lua: lua.name

HTML: заголовки, абзацы, списки, таблицы, формы и все поля, select, details, dialog, progress, canvas, картинки. CSS: селекторы, каскад, переменные, calc, flex, grid, таблицы, position, скругления, тени, градиенты, прозрачность, transform, transition, @keyframes, @media, :hover, ::before.

JavaScript: классы, стрелочные функции, async и await, генераторы, деструктуризация, модули import и export из файлов проекта, Promise, Map, Set, JSON, RegExp, Date, Proxy, таймеры, requestAnimationFrame, fetch, localStorage (до выхода игрока с сервера), DOM с событиями, FormData, canvas 2d.

Это не браузер, а свой движок игры. Нет: SVG, видео, iframe, WebGL, библиотек с чужих сайтов, float с обтеканием. Ссылка <a> ведёт только на #место той же страницы. Картинки только по номеру ассета Roblox: <img src="rbxassetid://123">. Canvas рисует фигуры прямоугольниками, до 2500 на кадр.

fetch("data.json") читает файл проекта. fetch("https://...") идёт через сервер и работает, когда сайт разрешён владельцем и серверный скрипт сказал http.pages(true) или http.pages(function(player, request) return true end). До 10 запросов в минуту на игрока, ответ до 50 КБ.

Шрифты: font-family принимает все шрифты Roblox, подробно в разделе «Шрифты».

Пределы: 8 страниц на проект, 2500 элементов на странице, время и память общие с клиентским скриптом. Текст, которого нет в файлах проекта, показывается после фильтра Roblox.
