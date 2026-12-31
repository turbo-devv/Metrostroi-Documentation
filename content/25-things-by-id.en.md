# Meshes, models, video and sounds by ID

The number is in the link of a Roblox asset. A number, "123" and "rbxassetid://123" all fit.

    local m = world.mesh({ mesh = 123456, texture = 654321, position = pos, scale = 2 })
    local house = world.prefab({ model = 123456, position = pos, prompt = "Open" })
    house.loaded:connect(function() print("ready") end)
    house.failed:connect(function() print("no such model") end)
    local tv = world.screen({ video = 123456, position = pos, size = Vector3.new(16, 9, 0.2) })
    local s = world.sound({ sound = 123456, position = pos, effect = "tunnel", near = 20 })
    s:play()
    print(assets.info(123456).name)

world.mesh: mesh, texture, size (or 0: its own size), scale, color, material, reflect, alpha, collide, exact (collisions by the shape, not by the box), shadow, light, prompt, outline.

world.prefab: a whole model, its number in model. Its scripts are removed; parts, pictures, lights and particles stay. Up to 3000 parts in a model, up to 30 different models on a server. The server loads it, a client can only use those loaded already.

world.screen: image or video, playing, loop, volume, bright, fit ("fit", "crop", "stretch"), distance; play() and stop().

world.sound: sound takes the name of a sound of the game or a number. effect: "tunnel", "hall", "radio", "far", "echo".

The events loaded, failed and ended are seen by a client script. On the server loaded and failed work for a prefab.

On a client assets.preload({ 1, 2, 3 }, function(done, all) end) loads ahead and returns the numbers that did not load.

Roblox does not always give meshes, models and videos of other people: the asset must be open, or its author must let this game use it. When it is closed, failed comes or nothing appears.
