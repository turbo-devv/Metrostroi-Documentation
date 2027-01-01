# Окна

Только на клиенте. gui.window делает окно с заголовком, его можно двигать, крестик работает всегда. gui.screen() даёт весь экран для своих надписей.

    local win = gui.window({ title = "Shop", size = { 300, 220 }, visible = false })
    win.padding = 8
    win.layout = "list"                      -- row, wrap, grid, none
    local name = win:input({ placeholder = "Name" })
    local list = win:scroll({ size = UDim2.new(1, 0, 1, -80) })
    list.layout = "list"
    list:text({ text = "line", bold = true })
    win:button({ text = "Send", clicked = function() net.send("name", name.value) end })
    input:bind("K", function() win:toggle() end)

Элементы: frame, text, button, image, imageButton, input, scroll. Свойства: size, position, anchor, visible, color, alpha, border, borderColor, corner, padding, layout, gap, cell, order, z, rotation, clip, autosize, aspect, name, text, textColor, textSize, textScaled, font, bold, align, valign, wrap, image (номер), imageColor, imageAlpha, fit, placeholder, value, multiline, maxLength, enabled.

События: clicked, pressed, released, moved, entered, left, changed, submitted, focused, unfocused, closed. Методы: e:set(таблица), e:tween({ position = ... }, 0.3, "back"), e:find(имя), e:clear(), e:destroy(), e:focus(); у окна open, close, toggle.

Телефон: screen.phone, screen.size. Размеры берите от screen.size, кнопки не ниже 36.

Карточка: короткое сообщение сбоку, с кнопками или без. Карточки разных скриптов не ложатся друг на друга. time: через сколько секунд уйдёт сама, без него ждёт ответа. keep = true у кнопки: не закрывать после нажатия. closed: функция, когда карточка ушла.

    gui.card({ title = "Order No. 5", text = "Hold for 40 s", time = 20, color = Color3.fromRGB(255, 183, 77),
        buttons = { { text = "OK", clicked = function() net.send("ok") end } } })
