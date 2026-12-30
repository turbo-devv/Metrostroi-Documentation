-- Клиент: кнопка, страница и поздравление с новым званием
local ru = screen.language == "ru"
local page = gui.html({ file = "career.html", title = ru and "Карьера" or "Career", size = Vector2.new(520, 440), expose = { ru = ru } })
page:close()
local function toggle()
    page:toggle()
    if page.visible then
        page:send("show", net.request("profile"))
    end
end
gui.screen():button({ text = ru and "Карьера" or "Career", size = { 96, 28 }, position = UDim2.new(1, -4, 0.5, 80), anchor = Vector2.new(1, 0), clicked = toggle })
input:bind("L", toggle)

net.on("rank", function()
    page:open()
    page:send("show", net.request("profile"), true)
end)
