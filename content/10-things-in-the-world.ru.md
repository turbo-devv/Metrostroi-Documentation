# Предметы в мире

На сервере их видят все, на клиенте только этот игрок. До 1500 на сервере, до 500 на клиенте.

    local b = world.part({ position = pos, size = Vector3.new(4, 1, 4), color = Color3.new(1, 0, 0),
        material = "Metal", prompt = "Press" })
    b.used:connect(function(player) b:move(b.position + Vector3.new(0, 5, 0), 2) end)
    b.clicked:connect(function(player) b:destroy() end)
    local l = world.label({ position = pos, text = "Hello", distance = 100 })
    local s = world.sound({ position = pos, sound = sound.list("horn")[1], loop = false })
    s:play()

Деталь: size, color, material, alpha, shape (block, ball, cylinder, wedge), collide, shadow, light, lightColor, lightPower, text, textColor, textSize, face, image, prompt, promptDistance, visible, position, rotation, cframe. Чтобы ехала с поездом: train = номер, car = вагон, cframe внутри вагона. С игроком: player = номер, bone = "hand", "left", "head" или "back".

world.model({ position = ... }) собирает детали: m:add(деталь), m.cframe двигает все. world.ray(откуда, куда) даёт место, нормаль, расстояние. world.track(место) даёт ближайшие рельсы.

Зоны (сервер):

    local z = world.zone({ position = pos, size = Vector3.new(20, 10, 20) })
    z.entered:connect(function(player) player:tell("in") end)
    z.left:connect(function(player) end)
    z.trainEntered:connect(function(train) print(train) end)   -- and trainLeft

Свои сущности с жизнью, как SENT:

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
