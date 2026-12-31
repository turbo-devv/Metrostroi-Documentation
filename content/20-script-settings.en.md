# Settings of a script

The author describes the settings in the file settings.json, the owner of a server changes them in a ready window: switches, sliders, lists, colours and texts. Nobody has to edit the code for that. The window opens with the button Settings in the script editor and on the tab Installed of the Workshop.

    [
      { "type": "title", "name": { "ru": "Скорость", "en": "Speed" } },
      { "key": "on", "type": "toggle", "name": { "ru": "Ограничивать", "en": "Limit it" }, "default": true },
      { "key": "max", "type": "number", "name": "Max", "default": 60, "min": 20, "max": 90, "step": 5, "needs": "on" },
      { "key": "hello", "type": "text", "name": "Hello", "default": "Welcome", "max": 100 },
      { "key": "place", "type": "choice", "name": "Place", "default": "left",
        "options": [ "left", { "value": "right", "name": { "ru": "справа", "en": "right" } } ] },
      { "key": "color", "type": "color", "name": "Color", "default": "#E53935" }
    ]

The fields of a setting:

type: title (a heading, no key), toggle (yes or no), number (with min and max it is a slider, step is the step), text (max: how many characters, up to 1000), choice (options: up to 30 strings, numbers or { value, name }), color ("#RRGGBB").

key: the name for the script, latin letters, digits and _. name: the caption, one string or { ru, en }. about: an explanation in small letters. default: the value at first. needs: shown only while this toggle is on. private: true: the value is not sent to the clients.

In a script, on the server and on a client:

    print(settings.get("max"))              -- what is chosen now
    for key, value in settings.all() do print(key, value) end

    settings.changed:connect(function(key, value)   -- the owner changed something while the script runs
        if key == "color" then
            panel.color = Color3.fromHex(value)
        end
    end)

Only on the server a script may change a setting itself, the value is kept:

    settings.set("max", 70)

Changes come at once, the script need not be started again. On the loading screen the settings are in the variable settings of loading.html: settings.color.

A sub-server with settings of its own has values of its own too. When an addon of the Workshop is updated, the chosen values stay. Do not change a key between versions: the value is found by it.

How it differs from cvar: a cvar is changed by a command in the chat, settings are changed in a window. Use settings for addons of the Workshop.
