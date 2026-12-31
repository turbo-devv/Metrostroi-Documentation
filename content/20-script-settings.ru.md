# Настройки скрипта

Автор описывает настройки в файле settings.json, а владелец сервера меняет их в готовом окне: переключатели, ползунки, списки, цвета и тексты. Код для этого править не нужно. Окно открывается кнопкой «Настройки» в редакторе скриптов и во вкладке «Установленное» Воркшопа.

    [
      { "type": "title", "name": { "ru": "Скорость", "en": "Speed" } },
      { "key": "on", "type": "toggle", "name": { "ru": "Ограничивать", "en": "Limit it" }, "default": true },
      { "key": "max", "type": "number", "name": "Max", "default": 60, "min": 20, "max": 90, "step": 5, "needs": "on" },
      { "key": "hello", "type": "text", "name": "Hello", "default": "Добро пожаловать", "max": 100 },
      { "key": "place", "type": "choice", "name": "Place", "default": "left",
        "options": [ "left", { "value": "right", "name": { "ru": "справа", "en": "right" } } ] },
      { "key": "color", "type": "color", "name": "Color", "default": "#E53935" }
    ]

Поля каждой настройки:

type: title (заголовок, без key), toggle (да или нет), number (с min и max это ползунок, step задаёт шаг), text (max: сколько знаков, до 1000), choice (options: до 30 строк, чисел или { value, name }), color ("#RRGGBB").

key: имя для скрипта, латинские буквы, цифры и _. name: подпись, одна строка или { ru, en }. about: пояснение мелким шрифтом. default: значение по умолчанию. needs: показывать, только пока включён этот toggle. private: true: значение не уходит на клиенты.

В скрипте, на сервере и на клиенте:

    print(settings.get("max"))              -- что сейчас выбрано
    for key, value in settings.all() do print(key, value) end

    settings.changed:connect(function(key, value)   -- владелец что-то поменял, скрипт уже работает
        if key == "color" then
            panel.color = Color3.fromHex(value)
        end
    end)

Только на сервере скрипт может поменять настройку сам, значение сохранится:

    settings.set("max", 70)

Изменения приходят сразу, перезапускать скрипт не нужно. На экране загрузки в loading.html настройки лежат в переменной settings: settings.color.

Если у под-сервера включены свои настройки, у него и свои значения. При обновлении дополнения из Воркшопа выбранные значения остаются. Не меняйте key между версиями: по нему значение и находится.

Чем это отличается от cvar: cvar меняют командой в чате, settings меняют в окне. Для дополнений Воркшопа используйте settings.
