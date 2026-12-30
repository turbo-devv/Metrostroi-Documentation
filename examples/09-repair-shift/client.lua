-- Список поломок и метка до ближайшей
local list = net.request("list") or {}
net.on("list", function(l) list = l end)

hook.Add("HUDPaint", "repair", function()
    local me = player.position
    if #list == 0 or not me then
        return
    end
    draw.rect(12, 90, 240, 24 + #list * 22, Color3.new(0, 0, 0), 0.35, 6)
    draw.text("Поломки", 22, 95, { size = 18, bold = true })
    for i, b in list do
        local far = math.floor((b.position - me).Magnitude / 3.57)
        draw.text(b.station .. ", " .. far .. " м", 22, 95 + i * 22, { size = 17 })
        local at, seen = screen:point(b.position + Vector3.new(0, 3, 0))
        if seen and far < 150 then
            draw.circle(at.X, at.Y, 7, Color3.fromRGB(255, 80, 60))
            draw.text(far .. " м", at.X, at.Y + 10, { size = 16, align = "center", outline = true })
        end
    end
end)
