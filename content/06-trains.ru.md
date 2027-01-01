# Поезда

trains.list(), trains.get(номер), trains.types(). Что можно выбрать у поезда этого типа: trains.options(тип), список { key, name, values }, первое значение обычное. Поставить (сервер, до 12 на проект):

    local t, why = trains.spawn({ type = "81-717", cars = 4, station = 1, platform = 1, autopilot = false })
    if not t then print(why) end   -- "taken", "too long", "no track here"

Вместо station можно position (Vector3 у рельсов) и facing. owner = игрок отдаёт поезд ему. cold = true ставит обесточенный.

Читать: id, type, name, exists, owner, driver, speed (км/ч), position, cframe, cars, cab, derailed, doorsLeft, doorsRight, doorsOpen, passengers, station, platform, direction, stopOffset (м от головы до знака остановки: больше 0, он впереди, меньше 0, поезд его проехал), signal, signalDistance (м), signalRed, limit, controller, reverser, brake, route, sign, autopilot, traffic, timetable, announced (что информатор уже сказал у этой платформы: "arrival", "departure" или nil), departure (когда поезду отправляться, пока он стоит с открытыми дверями: { time, left (с), by = "timetable" по расписанию или "interval" по интервалу от прошлого поезда, last = конечная }, иначе nil).

Менять (сервер): route, sign, keep (не убирать без хозяина), autopilot (есть у 81-760 и других поездов, на которых ездит трафик; у 81-717 нет, там будет ошибка).

Действия (сервер): t:start() включает всё на пульте, t:stop(), t:push(км/ч), t:control(орган, значение): controller, reverser, brake, battery, horn, vigilance, resetRelay; t:press(кнопка, с), t:openDoors("left"), t:closeDoors() (двери слушаются только включённого поезда с реверсором не в 0: t:start(), потом t:control("reverser", 1); стороны считаются от занятой кабины), t:go() отправить автопилот, t:announce("arrival") или t:announce("departure") (у платформы информатор сначала встаёт на ту станцию, где поезд; если сказать нечего, вернёт false, причину и её вид: "end" конечная, "busy" ещё звучит прошлое, "line" и "way" информатор настроен на другую линию или направление), t:say(текст), t:riders(), t:derail(), t:rerail(), t:makeTimetable(до станции), t:nextStation() даёт станцию и метры до неё по рельсам, t:distanceTo(станция или точка) метры по прямой, t:remove(). Многие возвращают true или false и причину.

События: trains.added, removed, arrived, departed, doorsOpened, doorsClosing, doorsClosed, arriving, signalPassed, driverChanged, derailed, started, stopped. У каждого :connect(функция).
