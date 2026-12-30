-- Ремонтная смена: на станциях ломается оборудование, его надо найти и починить за время.
-- Показывает свои сущности, предметы в мире, зоны ожидания и общий счёт
local EVERY = cvar.create("repair_every", 45, "раз во сколько секунд что-то ломается")
local MOST = 5                       -- столько поломок сразу
local TIME = 180                     -- секунд на починку
local score = data.get("score", {})  -- [номер игрока] = { name, count }

local function report()
    local list = {}
    for _, e in ents.FindByClass("breakdown") do
        table.insert(list, { station = e.station, left = e.left, position = e.part.position })
    end
    net.sendAll("list", list)
    return list
end

ents.Register("breakdown", {
    Look = { size = Vector3.new(2.4, 3.6, 1), color = Color3.fromRGB(70, 74, 80), material = "Metal",
             prompt = "Починить", light = true, lightColor = Color3.fromRGB(255, 60, 40), lightPower = 3 },
    Initialize = function(self)
        self.left = TIME
        self.fixing = false
    end,
    Think = function(self)           -- мигает и считает время
        self.left -= 1
        self.part.light = not self.part.light
        if self.left <= 0 then
            chat.announce("Не успели починить: " .. self.station)
            self:Remove()
        end
        self:NextThink(1)
    end,
    Use = function(self, player)
        if self.fixing then
            return
        end
        self.fixing = true
        self.part.prompt = "Чинит " .. player.name
        for i = 1, 4 do              -- четыре секунды рядом, иначе всё сначала
            task.wait(1)
            if not IsValid(self) then
                return
            end
            if not player.here or (player.position - self.part.position).Magnitude > 12 then
                self.fixing = false
                self.part.prompt = "Починить"
                return
            end
        end
        local id = tostring(player.id)
        local s = score[id] or { count = 0 }
        s.name, s.count = player.name, s.count + 1
        score[id] = s
        data.set("score", score)
        player:tell("Готово. Починено: " .. s.count)
        self:Remove()
    end,
    OnRemove = function() task.defer(report) end,
})

local function breakOne()
    local line = stations.line()
    if #line == 0 or #ents.FindByClass("breakdown") >= MOST then
        return
    end
    local s = line[math.random(#line)]
    local e = ents.Create("breakdown", { position = s.position + Vector3.new(math.random(-6, 6), 1.8, math.random(-6, 6)) })
    e.station = s.name
    chat.announce("Поломка на станции " .. s.name)
    report()
end

net.handle("list", report)
while true do
    breakOne()
    task.wait(math.max(10, EVERY.value))
end
