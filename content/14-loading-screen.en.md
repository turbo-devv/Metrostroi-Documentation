# The loading screen

Put a file loading.html into a project and switch on its "Autostart". The page takes the place of the black screen while the map loads for a player. If several projects have such a file, one of them is taken.

    <!-- loading.html -->
    <style>
      body { margin: 0; background: #14181d; color: #e8eaed; font-family: Montserrat; }
      .line { position: absolute; left: 10%; right: 10%; bottom: 80px; height: 6px; background: #2b323b; }
      #done { width: 0; height: 100%; background: #c8102e; transition: width .3s; }
      h1 { position: absolute; left: 10%; bottom: 100px; font-weight: 800; }
    </style>
    <h1 id="name"></h1>
    <div class="line"><div id="done"></div></div>
    <script>
      document.getElementById('name').textContent = map;      // the name of the map
      page.on('progress', p => document.getElementById('done').style.width = p + '%');
    </script>

There is no map yet at that time, so only HTML, CSS and JavaScript work here: map (its name), settings (the values of settings.json), ru (true for a Russian player), page.on("progress") (percent from 0 to 100), timers, animations, pictures by the number of the asset. No net, no lua.trains, no sites. The game writes at the bottom whose screen it is. If the page has an error, the usual loading screen stays.

The very first screen, before the server and the list of maps, cannot be replaced: the server has not sent anything yet.
