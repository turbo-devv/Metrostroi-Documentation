# Windows

On the client only. gui.window makes a window with a title, it can be moved, the X always works. gui.screen() is the whole screen for things of your own.

    local win = gui.window({ title = "Shop", size = { 300, 220 }, visible = false })
    win.padding = 8
    win.layout = "list"                      -- row, wrap, grid, none
    local name = win:input({ placeholder = "Name" })
    local list = win:scroll({ size = UDim2.new(1, 0, 1, -80) })
    list.layout = "list"
    list:text({ text = "line", bold = true })
    win:button({ text = "Send", clicked = function() net.send("name", name.value) end })
    input:bind("K", function() win:toggle() end)

Elements: frame, text, button, image, imageButton, input, scroll. Properties: size, position, anchor, visible, color, alpha, border, borderColor, corner, padding, layout, gap, cell, order, z, rotation, clip, autosize, aspect, name, text, textColor, textSize, textScaled, font, bold, align, valign, wrap, image (a number), imageColor, imageAlpha, fit, placeholder, value, multiline, maxLength, enabled.

Events: clicked, pressed, released, moved, entered, left, changed, submitted, focused, unfocused, closed. Methods: e:set(table), e:tween({ position = ... }, 0.3, "back"), e:find(name), e:clear(), e:destroy(), e:focus(); a window has open, close, toggle.

A phone: screen.phone, screen.size. Take sizes from screen.size, buttons no lower than 36.

A card is a short message at the side, with or without buttons. The cards of different scripts do not cover each other. time: after how many seconds it goes by itself, without it the card waits for an answer. keep = true on a button: do not close it after the press. closed: a function for when the card is gone.

    gui.card({ title = "Order No. 5", text = "Hold for 40 s", time = 20, color = Color3.fromRGB(255, 183, 77),
        buttons = { { text = "OK", clicked = function() net.send("ok") end } } })
