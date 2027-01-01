# Хуки и таймеры

hook.Add(событие, имя, функция), hook.Remove(событие, имя), hook.Run(событие, ...). Свои события называйте как хотите.

Сервер: Think(с), ShutDown, PlayerInitialSpawn(игрок), PlayerDisconnected, PlayerSpawn, PlayerDeath, PlayerSay(игрок, текст), TrainAdded(поезд), TrainRemoved, TrainArrived(поезд, станция, сторона), TrainDeparted(поезд, станция), TrainDoorsOpened(поезд, сторона), TrainDoorsClosing (двери начали закрываться), TrainDoorsClosed (закрылись), TrainArriving(поезд, станция) (голова поезда въехала на платформу, поезд ещё едет), TrainSignalPassed(поезд, сигнал, красный), TrainDriverChanged(поезд, новый, прежний), TrainDerailed, TrainStarted, TrainStopped.

Клиент: Think(с), HUDPaint(с), KeyPress(клавиша, место), KeyRelease, StateChanged(имя, значение), ScreenResized.

Запрещающие хуки: верните false, и действие не произойдёт. CanSpawnTrain(игрок, тип, вагонов), CanDrive(игрок, поезд), CanSwitch(игрок, стрелка, на отклонение). Отвечать надо сразу, без ожиданий.

CanUseInformer(игрок, поезд): машинист нажал кнопку информатора (клавиши I и «-» или кнопка в кабине). На false запись не играет, а что сказать игроку, решает ваш скрипт.

CanSetTrain(игрок, тип, ключ, значение, название): настройка состава, когда его ставят и когда владелец меняет её потом. Ключ из trains.options(тип), или "paint" (цвет кузова), или "mode" (значение 1: готов к езде). На false берётся первое незапрещённое значение.

CanJoinMap(игрок, карта): игрок заходит на другую карту сервера. Спрашивают только скрипты открытых сейчас карт, поэтому при первом входе ответить может быть некому: проверьте карту сами после входа и вызовите p:toMenu(). Карты сервера: map.list(), список { id, name }; map.id это карта, на которой работает скрипт.

    hook.Add("CanSpawnTrain", "rules", function(player, kind, cars)
        if cars > 5 and not player.isOwner then
            player:tell("5 cars at most")
            return false
        end
    end)

Чтобы игрок не мог писать в чат: player.muted = true.

    timer.Create("check", 5, 0, function() print(#trains.list()) end)  -- 0: always
    timer.Simple(2, function() print("later") end)
    timer.Adjust("check", 10)
    timer.Pause("check")  timer.UnPause("check")  timer.Remove("check")
