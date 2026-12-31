# The camera and effects of the screen

On a client. When the script stops, the camera and the screen are as usual again.

    camera.follow(train, Vector3.new(0, 10, 25))
    camera.orbit(pos, 20, 30, 6)                    -- radius, degrees a second, height
    camera.path({ a, b, c }, 8, pos)                -- through the places, looks at pos
    camera.move(CFrame.new(0, 50, 0), 2, "sine")    camera.set(cf)    camera.look(from, at)
    camera.shake(1, 0.5)    camera.fov(40, 1)    camera.fov(nil)    camera.reset()

    effects.fade(Color3.new(0, 0, 0), 1)    effects.fade(nil, 1)
    effects.blur(20, 0.5)    effects.flash(colors.red)    effects.bars(true, 1)
    effects.color({ saturation = -1, contrast = 0.2 }, 2)
    effects.bloom(1)    effects.sunRays(0.2)    effects.focus(30)    effects.clear()

shake, fade, blur and the rest from the server, for one player or for all (nil). What the camera does, but for shake and fov, goes through fx.camera:

    fx.shake(player, 1, 0.5)
    fx.fade(nil, Color3.new(0, 0, 0), 1)
    fx.camera(player, "orbit", player, 20, 30, 6)
