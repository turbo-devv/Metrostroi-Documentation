# Hooks and timers

hook.Add(event, name, function), hook.Remove(event, name), hook.Run(event, ...). Name your own events as you like.

Server: Think(s), ShutDown, PlayerInitialSpawn(player), PlayerDisconnected, PlayerSpawn, PlayerDeath, PlayerSay(player, text), TrainAdded(train), TrainRemoved, TrainArrived(train, station, side), TrainDeparted(train, station), TrainDoorsOpened(train, side), TrainDoorsClosing (the doors begin to close), TrainDoorsClosed (they are shut), TrainArriving(train, station) (the head has come onto the platform, the train still moves), TrainSignalPassed(train, signal, red), TrainDriverChanged(train, new, old), TrainDerailed, TrainStarted, TrainStopped.

Client: Think(s), HUDPaint(s), KeyPress(key, place), KeyRelease, StateChanged(name, value), ScreenResized.

Hooks that forbid: return false and it does not happen. CanSpawnTrain(player, type, cars), CanDrive(player, train), CanSwitch(player, switch, diverging). They must answer at once, without waiting.

CanUseInformer(player, train): the driver pressed a button of the informer (the keys I and "-" or a button of the cab). On false the record does not play; what to tell the player is up to your script.

CanSetTrain(player, type, key, value, name): a setting of a train, when it is placed and when the owner changes it later. key is one of trains.options(type), or "paint" (the colour of the body), or "mode" (value 1: ready to go). On false the first value that is not forbidden goes instead.

CanJoinMap(player, map): a player enters another map of the server. Only scripts of maps that are open now are asked, so on the first entry nobody may answer: check the map yourself after the entry and use p:toMenu(). The maps of the server: map.list(), a list of { id, name }; map.id is the one the script runs on.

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
