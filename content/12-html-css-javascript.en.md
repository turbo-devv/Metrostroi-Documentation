# HTML, CSS, JavaScript

An interface can be a usual web page. Files of the project ending in .html, .css and .js are the page, the styles and the script, .json and .txt are data. If the project has index.html and no "client" files, the page opens by itself.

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

HTML: headings, paragraphs, lists, tables, forms and all fields, select, details, dialog, progress, canvas, images. CSS: selectors, the cascade, variables, calc, flex, grid, tables, position, round corners, shadows, gradients, opacity, transform, transition, @keyframes, @media, :hover, ::before.

JavaScript: classes, arrow functions, async and await, generators, destructuring, modules with import and export from the files of the project, Promise, Map, Set, JSON, RegExp, Date, Proxy, timers, requestAnimationFrame, fetch, localStorage (until the player leaves the server), the DOM with events, FormData, canvas 2d.

This is not a browser but an engine of the game. There is no SVG, video, iframe, WebGL, libraries from other sites, text around a float. A link <a> leads only to a #place of the same page. Images only by the number of a Roblox asset: <img src="rbxassetid://123">. Canvas draws by rectangles, up to 2500 at a time.

fetch("data.json") reads a file of the project. fetch("https://...") goes through the server and works when the owner allowed the site and the server script said http.pages(true) or http.pages(function(player, request) return true end). Up to 10 requests a minute for a player, an answer up to 50 KB.

Fonts: font-family takes every font of Roblox, see the part "Fonts".

Limits: 8 pages for a project, 2500 elements on a page, time and memory are shared with the client script. A text that is not in the files of the project is shown after the filter of Roblox.
