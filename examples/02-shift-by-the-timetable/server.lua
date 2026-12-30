local rules = require("rules")
local Shift = require("shift")

local shifts = {}   -- [номер игрока] = смена

local function top()
    local records = data.get("records", {})
    local list = {}
    for id, r in records do
        table.insert(list, { name = r.name, points = r.points })
    end
    table.sort(list, function(a, b)
        return a.points > b.points
    end)
    while #list > 10 do
        table.remove(list)
    end
    return list
end

local function finish(player, why)
    local s = shifts[player.id]
    if not s then
        return
    end
    shifts[player.id] = nil
    local best = false
    data.update("records", function(records)
        records = records or {}
        local old = records[tostring(player.id)]
        if not old or old.points < s.points then
            best = true
            records[tostring(player.id)] = { name = player.name, points = s.points }
        end
        return records
    end)
    if player.here then
        net.send(player, "over", s.points, s.stations, best, why, top())
    end
    print("shift over", player.name, s.points, why)
end

local function begin(player)
    if shifts[player.id] then
        finish(player, "end")
        return
    end
    local t = player.driving
    if not t then
        net.send(player, "need")
        return
    end
    shifts[player.id] = Shift.new(player, t)
    net.send(player, "begin")
    if t.station then
        shifts[player.id]:arrived(t.station)
    end
end

net.on("shift", begin)
net.handle("top", function()
    return top()
end)
chat.command("shift", begin)

local function shiftOf(train)
    for _, s in shifts do
        if s.train == train then
            return s
        end
    end
end

trains.arrived:connect(function(train, station)
    local s = shiftOf(train)
    if s then
        s:arrived(station)
    end
end)
trains.departed:connect(function(train, station)
    local s = shiftOf(train)
    if s then
        s:departed(station)
    end
end)
trains.signalPassed:connect(function(train, signal, red)
    local s = shiftOf(train)
    if s and red then
        s:add(-rules.redSignal, "red")
    end
end)
trains.doorsOpened:connect(function(train)
    local s = shiftOf(train)
    if s and train.station then
        s:add(rules.doors, "doors")
    end
end)
trains.driverChanged:connect(function(train, now, before)
    if before and shifts[before.id] and shifts[before.id].train == train then
        finish(before, "left the cab")
    end
end)
trains.removed:connect(function(train)
    for _, s in shifts do
        if s.train == train then
            finish(s.player, "no train")
        end
    end
end)
players.left:connect(function(player)
    finish(player, "left")
end)
