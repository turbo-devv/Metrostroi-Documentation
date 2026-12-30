-- Смена одного машиниста: объект с методами
local rules = require("rules")
local Shift = {}
Shift.__index = Shift

function Shift.new(player, train)
    return setmetatable({ player = player, train = train, points = 0, stations = 0 }, Shift)
end

function Shift:add(points, why)
    self.points = self.points + points
    net.send(self.player, "points", self.points, points, why)
end

function Shift:departed(station)
    local nextStation, meters = self.train:nextStation()   -- станция и путь до неё по рельсам
    if not nextStation then
        return
    end
    local seconds = math.ceil(meters / (rules.speed / 3.6) + rules.spare)
    self.due = os.clock() + seconds
    self.target = nextStation
    net.send(self.player, "leg", nextStation, server.time() + seconds)
end

function Shift:arrived(station)
    self.stations = self.stations + 1
    if not self.due then
        return
    end
    local late = os.clock() - self.due
    self.due = nil
    self:add(math.max(0, math.floor(rules.onTime - math.max(0, late) * rules.perSecond)), "arrival")
end

return Shift
