# Команды, настройки

    concommand.Add("restart_round", function(player, args)   -- the console F6 and !restart_round in the chat
        if player.isOwner then print("restart", args[1]) end
    end, "restarts the round")
    
    local speed = cvar.create("max_speed", 60, "km/h, the fastest")
    print(speed.value)
    speed.changed:connect(function(v) print("now", v) end)

Настройка сохраняется. Посмотреть её может каждый: !max_speed, поменять те, у кого есть право на скрипты: !max_speed 80. Имена команд латинскими буквами. chat.announce(текст) пишет всем.

Если имя команды совпадает с командой игры (!speed, !kick), на этом сервере работает команда скрипта. Настройки в окне, а не в чате: смотрите раздел «Настройки скрипта».
