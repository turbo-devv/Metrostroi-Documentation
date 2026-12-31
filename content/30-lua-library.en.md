# The Lua library

It works on the server and on a client, nothing has to be loaded.

    ("привет"):capitalize()    ("a b"):words()    ("x"):padStart(3, "0")    ("hi {name}"):fill({ name = "Ann" })
    string.comma(12345)    string.time(3700)    string.plural(5, "поезд", "поезда", "поездов")    ("a.b"):replace(".", "-")

    table.map(t, f)    table.filter(t, f)    table.reduce(t, f)    table.sortBy(t, "km", true)    table.groupBy(t, "line")
    table.copy(t)    table.merge(a, b)    table.keys(t)    table.random(t)    table.shuffle(t)    table.chunk(t, 5)

    math.lerp(a, b, t)    math.remap(v, 0, 10, 0, 100)    math.approach(v, to, 1)    math.snap(v, 5)    math.fix(v, 2)

    local Car = class("Car")
    function Car:init(n) self.n = n end
    local Bus = class("Bus", Car)
    print(Bus(5).n)

    local m = fsm({ first = "red", states = { red = { after = { 5, "green" } }, green = { enter = function() print("go") end } } })
    if cooldown("shoot", 2, player) then end
    schedule.every("5m", f)    schedule.daily("19:00", f)    schedule.cron("*/10 * * * *", f)    schedule.gameTime("08:00", f)
    date.format("DD.MM.YYYY hh:mm")    date.ago(t)
    i18n.add("ru", { hi = "Привет, {name}" })    i18n.t("hi", { name = "Ann" }, player)
    rand.weighted({ gold = 1, wood = 9 })    rand.dice("2d6")    noise.fractal(x, y)
    vec.spline(points, 0.5)    vec.circle(pos, 10, 8)    vec.along(points, 25)
    codec.toBase64(s)    codec.fromCsv(s)    codec.markdown(s)    codec.toQuery({ a = 1 })
    schema.check(v, { name = "string", age = "integer?" })
    tween(0, 100, 2, "sine", function(v) end)
    fn.retry(3, 1, f)    fn.debounce(f, 0.5)    fn.all({ f, g })    fn.timeout(5, f)

The functions u... and capitalize, title understand Russian letters. The names of Garry's Mod are here too: string.Explode, string.Comma, table.HasValue, table.Copy, math.Clamp, math.Approach and others.

All the names:

    string: trim trimStart trimEnd startsWith endsWith contains count replace padStart padEnd lines words truncate wrap
        chars ulen usub uupper ulower capitalize title snake kebab camel slug translit fill isBlank isNumber escapeHtml
        escapePattern comma short time plural distance
    table: map filter reduce each keys values count isEmpty any all first has keyOf sum max min reverse slice append merge
        copy equal defaults unique groupBy sortBy flat chunk zip range invert pick omit shuffle random removeValue pairs
    math: lerp unlerp remap approach snap wrap between fix smooth near dist angle angleDiff average median deviation gcd
        lcm isPrime factorial rand tau e
    rand: chance int float pick weighted sample dice normal color id uuid point
    vec: flat dist dist2 dir angle rotate circle grid bezier spline length along nearest inBox inPolygon look compass
    colors: red green blue ... hex toHex hsv mix light dark bright on gradient rainbow
    codec: Base64 Hex Url Query Csv Ini (to... and from...), crc32 hash markdown
    fn: once debounce throttle memo retry compose bind time all race timeout
    also: Queue Stack Set Heap Cache Grid enum store log test ease
