# HUD and input

draw makes the picture anew every frame inside HUDPaint:

    hook.Add("HUDPaint", "speed", function()
        local t = player.train
        if not t then return end
        local w = screen.size.X
        draw.rect(w / 2 - 60, 60, 120, 30, Color3.new(0, 0, 0), 0.4)
        draw.text(math.floor(t.speed) .. " km/h", w / 2, 65, { size = 20, align = "center" })
    end)

draw.rect(x, y, width, height, colour, transparency, corner), draw.circle(x, y, r, colour), draw.line(x1, y1, x2, y2, colour, width), draw.text(text, x, y, { size, color, align, bold, outline }), draw.image(number, x, y, w, h), draw.textSize(text, size). Up to 400 shapes of each kind.

A place of the world on the screen: screen:point(Vector3) gives the point and whether it is seen; screen:pick(Vector2) the other way. Keys: input:bind("K", function), input:isDown("W"), input.began, input.ended, input.mouse, input.touch, input.typing. The camera: screen.camera (to read only).
