# Меши, модели, видео и звуки по ID

Номер берётся из ссылки на ассет Roblox. Подходит число, "123" и "rbxassetid://123".

    local m = world.mesh({ mesh = 123456, texture = 654321, position = pos, scale = 2 })
    local house = world.prefab({ model = 123456, position = pos, prompt = "Open" })
    house.loaded:connect(function() print("ready") end)
    house.failed:connect(function() print("no such model") end)
    local tv = world.screen({ video = 123456, position = pos, size = Vector3.new(16, 9, 0.2) })
    local s = world.sound({ sound = 123456, position = pos, effect = "tunnel", near = 20 })
    s:play()
    print(assets.info(123456).name)

world.mesh: mesh, texture, size (или 0: свой размер), scale, color, material, reflect, alpha, collide, exact (столкновения по форме, а не по коробке), shadow, light, prompt, outline.

world.prefab: целая модель, номер в model. Скрипты из неё удаляются, остаются детали, картинки, свет, частицы. До 3000 деталей в модели, до 30 разных моделей на сервере. Загружает её сервер, на клиенте доступны только уже загруженные.

world.screen: image или video, playing, loop, volume, bright, fit ("fit", "crop", "stretch"), distance; play() и stop().

world.sound: sound принимает имя звука игры или номер. effect: "tunnel", "hall", "radio", "far", "echo".

События loaded, failed и ended видит клиентский скрипт. На сервере работают loaded и failed у prefab.

На клиенте assets.preload({ 1, 2, 3 }, function(done, all) end) загружает заранее и возвращает номера, которые не загрузились.

Чужие меши, модели и видео Roblox отдаёт не всегда: ассет должен быть открытым, или автор должен дать доступ этой игре. Если ассет закрыт, придёт failed или на месте предмета ничего не появится.
