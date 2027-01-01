# The interface of the game

A client script can hide any part of the usual interface of the game, put its own in that place or repaint it. The game goes on working as before. When the script is stopped or the player presses "Hide the windows of the scripts", everything comes back by itself.

    -- client
    interface.hide("hud")                    -- one part
    interface.hide({ "hud", "buttons" })     -- several
    interface.hide("all")                    -- the whole interface
    interface.show("hud")                    -- back again
    print(interface.hidden("hud"))
    for _, name in interface.parts() do print(name) end

The parts: hud (the text in the corner: FPS, speed, station), buttons (the row of buttons of the key Q and its arrow), tools (the tools at the top left), spawn (the window of a new train, F1), settings (F2), teleport (F3), console, admin, controls, keys, access, skins, server, schedule, dispatcher, telemetry, notices (announcements and votes), tips (hints at doors and buttons), mobile (the buttons of a phone), maps (the choice of a map), dance, chat, players.

Replacing. If a part is opened by a key or a button, your window opens and closes in its place:

    -- client: an own panel on the key Q
    local bar = gui.html({ file = "bar.html", layer = true })
    bar:close()
    interface.replace("buttons", bar)     -- a gui.window, a page of gui.html or an element

    interface.opened:connect(function(name)
        print("the player wanted to open:", name)
    end)

Open and close the usual windows from your own panel, go to another map:

    interface.open("settings")
    interface.close("settings")
    for _, m in interface.maps() do print(m.id, m.title, m.players, m.here) end
    interface.join("mpl")                 -- at most once in 10 seconds

Repaint without changing how it is built:

    interface.style("settings", {
        back = Color3.fromRGB(30, 32, 36), button = Color3.fromRGB(60, 64, 70),
        text = Color3.fromRGB(240, 240, 240), border = Color3.fromRGB(20, 20, 20),
        font = Enum.Font.Oswald, corner = 6, transparency = 0.1,
    })
    interface.style("settings", nil)      -- as it was

A common look for the addons. One addon sets the colours, the font and the corners, the others read them and repaint themselves:

    -- client: set it (the last call wins; nil gives it back, the end of the script does it by itself)
    interface.theme({
        accent = Color3.fromHex("#E53935"), back = Color3.fromHex("#16191E"), text = Color3.new(1, 1, 1),
        font = Enum.Font.Oswald, corner = 14, transparency = 0.1,
        moving = false,       -- true: the player is arranging the panels now, let him move yours
    })

    -- client: read it in your addon
    local function paint()
        local t = interface.theme()          -- nil: nobody set a look, draw as usual
        panel.color = t and t.back or Color3.fromRGB(163, 162, 165)
    end
    paint()
    interface.themed:connect(paint)

Any field may be left out, so check it before you read it. The cards gui.card take this look by themselves. This is how "New interface" and all the addons of Metrostroi Roblox work.

A line of your own in the corner, among the FPS and the speed (up to five for a script; it goes by itself when the script is stopped):

    interface.line("informer", "Informer: on")
    interface.line("informer", nil)       -- take it away
    interface.lines()                     -- the lines of all the scripts, if you hid hud and draw your own

A button of your addon in the common list (the key F7, on a phone the button "Addons"), so that it takes no room on the screen and no keys:

    local b = interface.action("Shop", function() win:toggle() end)
    b:remove()

The same from JavaScript: lua.interface.hide("hud").

What cannot be hidden: the list of the running scripts (the key F7 or /scripts in the chat), where a player switches their windows off and gets the usual interface back, the editor of the scripts for those who may use it, and the windows of Roblox itself. On a phone do not hide mobile unless you made buttons of your own: nobody can walk without them.
