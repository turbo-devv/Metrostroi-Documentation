# HTML, CSS, JavaScript

Интерфейс можно сделать обычной веб-страницей. Файлы проекта с окончанием .html, .css и .js: страница, стили и скрипт, .json и .txt: данные. Если в проекте есть index.html и нет файлов «клиент», страница откроется сама.

    -- client
    local page = gui.html({
        file = "page.html",            -- or html = "<h1>...</h1>", css = "...", js = "..."
        title = "Trains", size = Vector2.new(500, 400),
        -- layer = true                -- over the whole screen, without a window
        -- modal = true                -- with layer: the mouse is free while the page is seen, in a cab too; it stands over the pages of other projects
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

HTML разбирается по правилам браузеров: незакрытые теги, таблицы, сущности. Есть заголовки, списки, таблицы, формы со всеми полями, select, details, dialog, popover, progress, template, canvas, картинки, SVG, video, audio, iframe, свои элементы (customElements) с shadow DOM.

CSS: селекторы, каскад, переменные, calc, flex, grid, position, скругления, тени, градиенты (linear, radial, conic), transform, transition, @keyframes, @media, :hover, ::before.

JavaScript: классы, async и await, генераторы, модули import и export из файлов проекта, Promise, Map, Set, RegExp, Date, Proxy, BigInt, таймеры, fetch, localStorage (до выхода игрока с сервера), DOM с событиями, Range, TreeWalker, MutationObserver, IntersectionObserver, ResizeObserver, element.animate, FormData, canvas 2d, Path2D.

    <video src="123456" controls autoplay muted></video>      <!-- the number of a video of Roblox -->
    <audio src="123456" controls></audio>                     <!-- the number or the name of a sound of the game -->
    <img src="icon.svg">  <img src="123456">                  <!-- a file of the project or the number of a picture -->
    <svg viewBox="0 0 10 10"><circle cx="5" cy="5" r="4" fill="red"/></svg>
    <iframe src="other.html"></iframe>                        <!-- a file of the project or srcdoc -->

Это не браузер: страницу рисует движок игры из элементов Roblox. Поэтому нет WebGL, WebSocket, Worker и библиотек с чужих сайтов, float не обтекает текст, <a> ведёт только на #место той же страницы. iframe не показывает сайты из интернета. Видео, звук и картинки только по номеру Roblox, адрес .mp4 или .png не подойдёт. В canvas нельзя прочитать пиксели, clip обрезает по прямоугольнику, конический градиент рисуется линейным.

fetch("data.json") читает файл проекта. fetch("https://...") идёт через сервер и работает, когда сайт разрешён владельцем и серверный скрипт сказал http.pages(true) или http.pages(function(player, request) return true end). До 10 запросов в минуту на игрока, ответ до 50 КБ.

Шрифты: font-family принимает все шрифты Roblox, подробно в разделе «Шрифты».

Пределы: 8 страниц на проект, 2500 элементов на странице, время и память общие с клиентским скриптом. Текст, которого нет в файлах проекта, показывается после фильтра Roblox.
