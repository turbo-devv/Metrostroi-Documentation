# Things in the world

Made on the server all see them, on the client only this player. Up to 1500 on the server, 500 on a client.

    local b = world.part({ position = pos, size = Vector3.new(4, 1, 4), color = Color3.new(1, 0, 0),
        material = "Metal", prompt = "Press" })
    b.used:connect(function(player) b:move(b.position + Vector3.new(0, 5, 0), 2) end)
    b.clicked:connect(function(player) b:destroy() end)
    local l = world.label({ position = pos, text = "Hello", distance = 100 })
    local s = world.sound({ position = pos, sound = sound.list("horn")[1], loop = false })
    s:play()

A part: size, color, material, alpha, shape (block, ball, cylinder, wedge), collide, shadow, light, lightColor, lightPower, text, textColor, textSize, face, image, prompt, promptDistance, visible, position, rotation, cframe. To ride with a train: train = id, car = number, cframe inside the car. With a player: player = id, bone = "hand", "left", "head" or "back".

world.model({ position = ... }) keeps parts together: m:add(part), m.cframe moves all. world.ray(from, by) gives the place, the normal, the distance. world.track(place) gives the nearest rails.

Zones (server):

    local z = world.zone({ position = pos, size = Vector3.new(20, 10, 20) })
    z.entered:connect(function(player) player:tell("in") end)
    z.left:connect(function(player) end)
    z.trainEntered:connect(function(train) print(train) end)   -- and trainLeft

Entities with a life of their own, as SENT:

    ents.Register("ball", {
        Look = { shape = "ball", size = 3, prompt = "Kick" },
        Initialize = function(self) self.kicks = 0 end,
        Use = function(self, player)
            self.kicks = self.kicks + 1
            self.part:move(self.part.position + Vector3.new(0, 0, 10), 1)
        end,
        Think = function(self) self:NextThink(1) end,
        OnRemove = function(self) end,
    })
    local e = ents.Create("ball", { position = pos })
    print(#ents.FindByClass("ball"), IsValid(e))
    e:Remove()
