# Экран загрузки

Положите в проект файл loading.html и включите проекту «Автозапуск». Эта страница встанет на место чёрного экрана, пока у игрока загружается карта. Нужен хотя бы один сохранённый проект с таким файлом, если их несколько, берётся один.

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
      document.getElementById('name').textContent = map;      // название карты
      page.on('progress', p => document.getElementById('done').style.width = p + '%');
    </script>

В это время карты ещё нет, поэтому здесь работают только HTML, CSS и JavaScript: map (название), settings (значения из settings.json), ru (true у русского игрока), page.on("progress") (проценты от 0 до 100), таймеры, анимации, картинки по номеру ассета. Нет net, lua.trains и сайтов. Внизу игра пишет, чей это экран. Если на странице ошибка, останется обычный экран загрузки.

Самый первый экран, до входа на сервер и списка карт, заменить нельзя: сервер ещё ничего не прислал.
