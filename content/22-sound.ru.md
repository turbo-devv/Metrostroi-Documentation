# Звук

Звуки только из игры. sound.list("часть имени") покажет имена.

    print(table.concat(sound.list("door"), "\n"))
    sound.play(sound.list("door")[1], 1)              -- to all; on a client to him alone
    sound.play(sound.list("door")[1], 1, player)      -- server: to one player
