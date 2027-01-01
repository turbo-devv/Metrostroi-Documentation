# HTML, CSS, JavaScript

An interface can be a usual web page. Files of the project ending in .html, .css and .js are the page, the styles and the script, .json and .txt are data. If the project has index.html and no "client" files, the page opens by itself.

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

HTML is read by the rules of browsers: tags left open, tables, entities. There are headings, lists, tables, forms with all the fields, select, details, dialog, popover, progress, template, canvas, pictures, SVG, video, audio, iframe, elements of your own (customElements) with shadow DOM.

CSS: selectors, the cascade, variables, calc, flex, grid, position, round corners, shadows, gradients (linear, radial, conic), transform, transition, @keyframes, @media, :hover, ::before.

JavaScript: classes, async and await, generators, modules import and export from the files of the project, Promise, Map, Set, RegExp, Date, Proxy, BigInt, timers, fetch, localStorage (until the player leaves the server), the DOM with events, Range, TreeWalker, MutationObserver, IntersectionObserver, ResizeObserver, element.animate, FormData, canvas 2d, Path2D.

    <video src="123456" controls autoplay muted></video>      <!-- the number of a video of Roblox -->
    <audio src="123456" controls></audio>                     <!-- the number or the name of a sound of the game -->
    <img src="icon.svg">  <img src="123456">                  <!-- a file of the project or the number of a picture -->
    <svg viewBox="0 0 10 10"><circle cx="5" cy="5" r="4" fill="red"/></svg>
    <iframe src="other.html"></iframe>                        <!-- a file of the project or srcdoc -->

It is not a browser: the engine of the game draws the page with elements of Roblox. So there is no WebGL, WebSocket, Worker and no libraries of other sites, text does not flow round a float, <a> leads only to a #place of the same page. An iframe does not show sites of the internet. Video, sound and pictures go only by a number of Roblox, an address of .mp4 or .png does not fit. The pixels of a canvas cannot be read, clip cuts by a rectangle, a conic gradient of a canvas is drawn as a linear one.

fetch("data.json") reads a file of the project. fetch("https://...") goes through the server and works when the owner allowed the site and the server script said http.pages(true) or http.pages(function(player, request) return true end). Up to 10 requests a minute for a player, an answer up to 50 KB.

Fonts: font-family takes every font of Roblox, see the part "Fonts".

Limits: 8 pages for a project, 2500 elements on a page, time and memory are shared with the client script. A text that is not in the files of the project is shown after the filter of Roblox.
