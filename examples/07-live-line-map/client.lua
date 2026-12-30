local ru = screen.language == "ru"
local page = gui.html({
    file = "map.html", title = ru and "Схема линии" or "The line", size = Vector2.new(420, 460),
    expose = { ru = ru },
    closed = function() net.send("watch", false) end,
})
page:close()
local function toggle()
    page:toggle()
    net.send("watch", page.visible)
end
gui.screen():button({ text = ru and "Схема" or "Map", size = { 96, 28 }, position = UDim2.new(1, -4, 0.5, 112), anchor = Vector2.new(1, 0), clicked = toggle })
input:bind("M", toggle)
