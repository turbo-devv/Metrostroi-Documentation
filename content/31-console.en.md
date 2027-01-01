# The console

F6 or the button in the corner opens it. Case never matters: SOPEN pr2, !Weather RAIN, Ban vasya. The exclamation mark may be left out. Most of the commands work in the chat too, there it is needed: !slap vasya.

    help                       -- the commands, help slap: what one does
    find weather               -- search the commands, settings and names of GMod
    time 7; weather clear      -- several in a row
    alias morning "time 7; weather clear"
    bind k "stationlight"      -- a command on a key
    toggle metro_mirrors       -- switch a setting
    cvarlist metro_            -- the settings and their values

Tab goes over the suggestions, Shift+Tab back, the arrows up and down go through the history. Players, stations, signals, switches, maps and keys are suggested. One's own commands (alias) and keys (bind) are kept for the player, up to 1600 characters together.

Whom to name: a part of a name, me, * (everybody), @ (the one you look at), several with commas. For kick, ban and goto one player only.

    slap vasya 10              -- a slap with damage
    jail vasya,petya 60        -- into a cage for a minute
    bring *                    -- everybody here
    ulx ban vasya 30 rude      -- the names of ULX work too, ulx ban takes minutes, ban takes hours

The console: clear, help, find, cmdlist, cvarlist, differences, echo, history, filter, condump, alias, unalias, bind, unbind, unbindall, exec, wait, toggle, incrementvar, reset.

Oneself: noclip, kill, firstperson, thirdperson, freecam, flashlight, act, getpos, setpos, setang, trace, play, stopsound, say, return, signaltp, station, map, maps, disconnect, quit.

Windows: spawnmenu, mytrains, adminpanel, settings, teleports, controls, binds, disp, scripts.

Players, by the rights: goto, bring, send, teleport, freeze, jail, unjail, jailtp, slap, whip, slay, sslay, ignite, unignite, unigniteall, hp, god, ungod, cloak, uncloak, ragdoll, unragdoll, blind, unblind, mute, unmute, gag, ungag, enter, exitcab, kick, kickid, ban, banid, unban, votekick, voteban, votemap, cexec, asay, psay, trainfun.

Trains: train, trainstart, trainstop, undo, cleanup, rerail, fail, metrostroi_disablears, metrostroi_electric, metrostroi_track_arstest, metrostroi_track_main, metrostroi_track_alt, metrostroi_pos_info, metrostroi_time, metrostroi_train_count.

The server: status, users, ping, volts, stationlight, tunnellight, weather, time, gravity, maxtrains, maxwagons, idle, spawndelay, removeall, rerailall, resetall, bringall, playsound, shutdown yes.

The settings of the game are variables now: metro_mirrors 0, metro_weather 5. Without a value the command shows what is set. The names of the mods work too: metrostroi_disablehud, metrostroi_screenshotmode, hideothertrains, cl_drawhud, cl_showpos, fov_desired, sensitivity, volume, pp_bloom, pp_colormod, pp_dof, pp_toytown, pp_sunbeams, pp_blur.

Lua from the console, on a private server for those who may use scripts:

    luarun print(#players.list())
    luarun x = 5               -- global variables live until luarun off
    luarun =x * 2              -- show a value
    luarun_cl print("to all")  -- at the players
    luarun off                 -- take away all that was made
    script_start My project

lua_run, lua_run_cl and lua_openscript are the same. Exactly what this page describes is there, as in any script.

When a command of GMod cannot be here, the console says why. There are no weapons and props (give, gm_spawn, physgun), settings of the engine Source (mat_, r_, snd_, net_, sv_cheats), speed of time, cfg files, demo records, connecting by an address, editing of tracks (the map editor does that), numbers of cars, radio.

A script of the server adds commands with concommand.Add, they are suggested with their help. When a name is that of a command of the game, the one of the script works. The names alias, bind, clear, help, find and disconnect cannot be taken.
