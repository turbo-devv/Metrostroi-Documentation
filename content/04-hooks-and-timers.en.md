# Hooks and timers

hook.Add(event, name, function), hook.Remove(event, name), hook.Run(event, ...). Name your own events as you like.

Server: Think(s), ShutDown, PlayerInitialSpawn(player), PlayerDisconnected, PlayerSpawn, PlayerDeath, PlayerSay(player, text), TrainAdded(train), TrainRemoved, TrainArrived(train, station, side), TrainDeparted(train, station), TrainDoorsOpened(train, side), TrainDoorsClosed, TrainSignalPassed(train, signal, red), TrainDriverChanged(train, new, old), TrainDerailed, TrainStarted, TrainStopped.

Client: Think(s), HUDPaint(s), KeyPress(key, place), KeyRelease, StateChanged(name, value), ScreenResized.

Hooks that forbid: return false and it does not happen. CanSpawnTrain(player, type, cars), CanDrive(player, train), CanSwitch(player, switch, diverging). They must answer at once, without waiting.

    hook.Add("CanSpawnTrain", "rules", function(player, kind, cars)
        if cars > 5 and not player.isOwner then
            player:tell("5 cars at most")
            return false
        end
    end)

To keep a player from the chat: player.muted = true.

    timer.Create("check", 5, 0, function() print(#trains.list()) end)  -- 0: always
    timer.Simple(2, function() print("later") end)
    timer.Adjust("check", 10)
    timer.Pause("check")  timer.UnPause("check")  timer.Remove("check")
