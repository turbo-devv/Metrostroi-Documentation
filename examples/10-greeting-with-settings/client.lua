-- Полоса с приветствием. Всё, что можно менять, лежит в settings.json: кнопка «Настройки» в списке проектов
local untilTime = 0
local function hello()
    if settings.get("on") then
        untilTime = os.clock() + settings.get("seconds")
    end
end
hello()
settings.changed:connect(hello)      -- владелец что-то поменял: показываем ещё раз, уже по-новому

hook.Add("HUDPaint", "hello", function()
    if os.clock() > untilTime then return end
    local w, h = screen.size.X, screen.size.Y
    local text = settings.get("text")
    local size = draw.textSize(text, 24)
    local y = settings.get("place") == "top" and 70 or h - 120
    draw.rect(w / 2 - size.X / 2 - 20, y, size.X + 40, 44, Color3.fromRGB(24, 26, 29), 0.1, 8)
    draw.rect(w / 2 - size.X / 2 - 20, y + 40, size.X + 40, 4, Color3.fromHex(settings.get("color")))
    draw.text(text, w / 2, y + 8, { size = 24, align = "center" })
end)
