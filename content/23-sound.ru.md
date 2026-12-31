# Звук

Имя звука игры или номер звука Roblox. sound.list("часть имени") покажет имена игры.

    print(table.concat(sound.list("door"), "\n"))
    sound.play(sound.list("door")[1], 1)              -- to all; on a client to him alone
    sound.play(sound.list("door")[1], 1, player)      -- server: to one player
