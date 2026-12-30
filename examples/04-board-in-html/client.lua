-- Клиент: открывает страницу и ставит кнопку
local ru = screen.language == "ru"
local page = gui.html({
    file = "board.html",
    title = ru and "Табло поездов" or "Trains",
    size = Vector2.new(560, 420),
    expose = { ru = ru },
})
page:close()
gui.screen():button({ text = ru and "Табло" or "Board", size = { 96, 28 }, position = UDim2.new(1, -4, 0.5, 48), anchor = Vector2.new(1, 0), clicked = function()
    page:toggle()
end })
