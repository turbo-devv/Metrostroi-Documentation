# Settings of a script

The author describes the settings in the file settings.json, the owner of a server changes them in a ready window: switches, sliders, lists, colours and texts. Nobody has to edit the code for that, the game draws the window itself.

How to make them:

1. Add a file named settings.json to the project, its kind is text.

2. Describe the settings in it as a list, like in the example below.

3. Read them in the script with settings.get("name").

4. Run the project and press Settings in the script editor. The same window is on the tab Installed of the Workshop.

An example of settings.json:

    [
      { "type": "title", "name": { "ru": "Скорость", "en": "Speed" } },
      { "key": "on", "type": "toggle", "name": { "ru": "Ограничивать", "en": "Limit it" }, "default": true },
      { "key": "max", "type": "number", "name": { "ru": "Не больше, км/ч", "en": "At most, km/h" },
        "default": 60, "min": 20, "max": 90, "step": 5, "needs": "on" },
      { "key": "hello", "type": "text", "name": { "ru": "Приветствие", "en": "Greeting" }, "default": "Welcome", "max": 100 },
      { "key": "place", "type": "choice", "name": { "ru": "Место", "en": "Place" }, "default": "left",
        "options": [
          { "value": "left", "name": { "ru": "слева", "en": "left" } },
          { "value": "right", "name": { "ru": "справа", "en": "right" } }
        ] },
      { "key": "color", "type": "color", "name": { "ru": "Цвет", "en": "Colour" }, "default": "#E53935" }
    ]

Fields that all settings have:

- type: the kind of the setting, required, the list is below
- key: the name for the script, required (but not for title). Latin letters, digits and _, up to 40 characters, no repeats
- name: the caption in the window, required, up to 60 characters. One string or { ru, en }
- about: an explanation in small letters, up to 300 characters, a string or { ru, en } too
- default: the value until the owner chooses one
- needs: the key of a toggle. The setting is shown only while it is on
- private: true when the value must not be sent to the players

Kinds of settings:

- title: a heading that divides the window into parts. It has no value
- toggle: yes or no. In the script it is true or false. The default is required here
- number: a number. With min and max it is a slider, step is the step. Without a default it is min, without min it is 0
- text: a string. max: how many characters can be typed, 1 to 1000, 200 if it is not given. Without a default it is empty
- choice: one of the list options, up to 30 of them. Each is a string, a number or { value, name }. The script gets value. Without a default it is the first one
- color: a colour as a string "#RRGGBB". Without a default it is white

Reading in a script, the same on the server and on a client:

    print(settings.get("max"))                       -- 60
    for key, value in settings.all() do
        print(key, value)
    end
    local color = Color3.fromHex(settings.get("color"))   -- the string "#E53935" to a colour

Changes come at once, the script need not be started again. If you call settings.get where the value is used, nothing else is needed. If something was built beforehand, listen to the event:

    settings.changed:connect(function(key, value)
        if key == "color" then
            panel.color = Color3.fromHex(value)
        end
    end)

A script may change a setting itself. Only on the server, the value is kept and the owner sees it in the window:

    concommand.Add("faster", function(player)
        if player.isOwner then
            settings.set("max", settings.get("max") + 5)
        end
    end, "adds 5 km/h")

A number is rounded to step and stays between min and max. Anything else must fit the kind of the setting, or there is an error. It can be changed at most 5 times a second, so keep counters and the progress of players in data, not here.

Hidden settings. The code of a client and the values of the settings are sent to the players. Mark a key to your site or a secret word as private:

    { "key": "token", "type": "text", "name": "Token", "private": true }

On the server settings.get("token") returns the value. A client has no such setting: get gives an error and all does not list it.

The loading screen. In loading.html the settings are in the ready variable settings, again without the private ones:

    <script>
      document.body.style.background = settings.color;
    </script>

Who changes them and where they are kept. The owner of the server and those given the right to scripts can change them. The values belong to the server where the script is. A sub-server with settings of its own has values of its own too. Texts go through the filter of Roblox. The reset button brings everything back to default.

Updates. When an addon of the Workshop is updated, the chosen values stay: the game finds them by key. So:

- do not change a key between versions, name and about may change
- give new settings a sensible default, everybody starts with it
- when an old value does not fit any more (an option was removed, another type), the default is used instead of it

If the project does not start, look at the console: the game writes the number of the setting and what is wrong with it. Common reasons:

- it is not JSON: a comma after the last line, a comment or wrong quotes
- a key is repeated or has a space, a hyphen or letters that are not Latin
- there is no name or it is longer than 60 characters
- max is not greater than min
- a toggle has no default, or the default does not fit: a text for a number, a colour without #, a value that is not in options

One file holds up to 60 items, headings count too. An addon with a mistake in settings.json cannot be sent to the Workshop.

How it differs from cvar: a cvar is changed by a command in the chat, settings are changed in a window. Use settings for addons of the Workshop. A whole ready project: the example Greeting with settings.
