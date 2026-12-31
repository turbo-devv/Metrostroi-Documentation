# Sound

The name of a sound of the game or the number of a Roblox sound. sound.list("part of a name") tells the names of the game.

    print(table.concat(sound.list("door"), "\n"))
    sound.play(sound.list("door")[1], 1)              -- to all; on a client to him alone
    sound.play(sound.list("door")[1], 1, player)      -- server: to one player
