-- Погода и время как в настоящем городе.
-- Владельцу: откройте у проекта «Интернет» и разрешите https://api.open-meteo.com
local lat = cvar.create("city_lat", 55.75, "широта города")
local lon = cvar.create("city_lon", 37.62, "долгота города")
local URL = "https://api.open-meteo.com/v1/forecast?"

-- коды погоды WMO -> погода игры
local function kindOf(code)
    if code == 0 then return "clear"
    elseif code <= 2 then return "cloudy"
    elseif code == 3 then return "overcast"
    elseif code <= 48 then return "fog"
    elseif code <= 67 then return "rain"
    elseif code <= 77 then return "snow"
    elseif code <= 82 then return "rain"
    elseif code <= 86 then return "blizzard"
    end
    return "storm"
end

local function update()
    local ok, r = pcall(http.get, URL .. http.query({
        latitude = lat.value, longitude = lon.value, current = "temperature_2m,weather_code", timezone = "auto",
    }))
    if not ok or not r.ok then
        print("погода не пришла", ok and r.status or r)
        return
    end
    local now = json.decode(r.body).current        -- { time = "2026-12-30T17:05", temperature_2m = -6.1, weather_code = 71 }
    local hour, minute = string.match(now.time, "T(%d+):(%d+)")
    weather.kind = kindOf(now.weather_code)
    clock.hour = tonumber(hour) + tonumber(minute) / 60
    state.set("temperature", math.round(now.temperature_2m))
    print("погода", weather.kind, now.temperature_2m)
end

lat.changed:connect(update)
lon.changed:connect(update)
while true do
    update()
    task.wait(600)      -- раз в десять минут
end
