# Sound

Only sounds of the game. sound.list("part of a name") tells the names.

    print(table.concat(sound.list("door"), "\n"))
    sound.play(sound.list("door")[1], 1)              -- to all; on a client to him alone
    sound.play(sound.list("door")[1], 1, player)      -- server: to one player
