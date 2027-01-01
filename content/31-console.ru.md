# Консоль

Открывается клавишей F6 или кнопкой в углу. Регистр не важен нигде: SOPEN pr2, !Weather ДОЖДЬ, Ban vasya. Восклицательный знак можно не ставить. Большая часть команд работает и в чате, там знак нужен: !slap vasya.

    help                       -- команды, help slap: что делает одна
    find погода                -- искать среди команд, настроек и имён GMod
    time 7; weather clear      -- несколько подряд
    alias утро "time 7; weather clear"
    bind k "stationlight"      -- команда на клавишу
    toggle metro_mirrors       -- переключить настройку
    cvarlist metro_            -- настройки и их значения

Tab перебирает подсказки, Shift+Tab назад, стрелки вверх и вниз листают историю. Подсказываются игроки, станции, светофоры, стрелки, карты, клавиши. Свои команды (alias) и клавиши (bind) запоминаются за игроком, вместе до 1600 знаков.

Кого назвать: часть имени, me (себя), * (всех), @ (на кого смотрите), несколько через запятую. Для kick, ban и goto только один игрок.

    slap vasya 10              -- шлепок с уроном
    jail vasya,petya 60        -- в клетку на минуту
    bring *                    -- всех к себе
    ulx ban vasya 30 мешает    -- имена ULX тоже работают, у ulx ban время в минутах, у ban в часах

Консоль: clear, help, find, cmdlist, cvarlist, differences, echo, history, filter, condump, alias, unalias, bind, unbind, unbindall, exec, wait, toggle, incrementvar, reset.

Себе: noclip, kill, firstperson, thirdperson, freecam, flashlight, act, getpos, setpos, setang, trace, play, stopsound, say, return, signaltp, station, map, maps, disconnect, quit.

Окна: spawnmenu, mytrains, adminpanel, settings, teleports, controls, binds, disp, scripts.

Игроки, по правам: goto, bring, send, teleport, freeze, jail, unjail, jailtp, slap, whip, slay, sslay, ignite, unignite, unigniteall, hp, god, ungod, cloak, uncloak, ragdoll, unragdoll, blind, unblind, mute, unmute, gag, ungag, enter, exitcab, kick, kickid, ban, banid, unban, votekick, voteban, votemap, cexec, asay, psay, trainfun.

Поезда: train, trainstart, trainstop, undo, cleanup, rerail, fail, metrostroi_disablears, metrostroi_electric, metrostroi_track_arstest, metrostroi_track_main, metrostroi_track_alt, metrostroi_pos_info, metrostroi_time, metrostroi_train_count.

Сервер: status, users, ping, volts, stationlight, tunnellight, weather, time, gravity, maxtrains, maxwagons, idle, spawndelay, removeall, rerailall, resetall, bringall, playsound, shutdown yes.

Настройки игры стали переменными: metro_mirrors 0, metro_weather Дождь. Без значения команда показывает, что стоит сейчас. Имена модов тоже работают: metrostroi_disablehud, metrostroi_screenshotmode, hideothertrains, cl_drawhud, cl_showpos, fov_desired, sensitivity, volume, pp_bloom, pp_colormod, pp_dof, pp_toytown, pp_sunbeams, pp_blur.

Lua из консоли, на частном сервере у тех, кому разрешены скрипты:

    luarun print(#players.list())
    luarun x = 5               -- глобальные переменные живут до luarun off
    luarun =x * 2              -- показать значение
    luarun_cl print("всем")    -- у игроков
    luarun off                 -- убрать всё, что сделано
    script_start Мой проект

lua_run, lua_run_cl и lua_openscript это то же самое. Доступно ровно то, что описано на этой странице, как в обычном скрипте.

Когда команды GMod здесь быть не может, консоль говорит почему. Нет оружия и предметов (give, gm_spawn, physgun), настроек движка Source (mat_, r_, snd_, net_, sv_cheats), скорости времени, файлов cfg, записи demo, подключения по адресу, правки путей (для неё редактор карт), номеров вагонов, рации.

Скрипт сервера добавляет команды через concommand.Add, они появляются в подсказках вместе с описанием. Если имя совпало с командой игры, работает команда скрипта. Команды alias, bind, clear, help, find и disconnect занять нельзя.
