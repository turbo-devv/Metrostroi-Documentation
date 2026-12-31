# HUD и ввод

draw рисует заново каждый кадр внутри HUDPaint:

    hook.Add("HUDPaint", "speed", function()
        local t = player.train
        if not t then return end
        local w = screen.size.X
        draw.rect(w / 2 - 60, 60, 120, 30, Color3.new(0, 0, 0), 0.4)
        draw.text(math.floor(t.speed) .. " km/h", w / 2, 65, { size = 20, align = "center" })
    end)

draw.rect(x, y, ширина, высота, цвет, прозрачность, скругление), draw.circle(x, y, r, цвет), draw.line(x1, y1, x2, y2, цвет, толщина), draw.text(текст, x, y, { size, color, align, bold, outline }), draw.image(номер, x, y, w, h), draw.textSize(текст, размер). До 400 фигур каждого вида.

Место мира на экране: screen:point(Vector3) даёт точку и видно ли её; screen:pick(Vector2) наоборот. Клавиши: input:bind("K", функция), input:isDown("W"), input.began, input.ended, input.mouse, input.touch, input.typing. Камера: screen.camera (только читать).
