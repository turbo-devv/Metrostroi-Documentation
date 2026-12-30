-- Градусы в углу экрана
local box = gui.screen():text({ position = UDim2.new(1, -12, 0, 60), anchor = Vector2.new(1, 0), size = { 90, 30 }, align = "right",
    font = "Montserrat", weight = 700, textSize = 22, textColor = Color3.new(1, 1, 1), text = "", alpha = 1 })
local function show()
    local t = state.get("temperature")
    if t then
        box.text = (t > 0 and "+" or "") .. t .. "°"
    end
end
state.changed:connect(show)
show()
