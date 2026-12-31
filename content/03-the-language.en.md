# The language

It is Lua with the additions of Luau: tables, metatables, closures, coroutines, string, table, math, bit32, utf8, buffer, os.time, os.date, os.clock, json.encode, json.decode, +=, continue, `text {value}`. Waiting: task.wait(s), task.spawn, task.delay, task.cancel. Events of your own: Signal.new() with connect, once, wait, fire.

Values of Roblox: Vector2, Vector3, CFrame, Color3, UDim2, Enum, Random. There is no game, no Instance and no services of Roblox: the objects of this manual are used instead. typeof(x) gives "Train", "Player", "Station", "Signal", "Switch", "Part".

Distances in the world are in studs: map.meter studs in a metre.
