# Шрифты

В CSS и в окнах Lua работают все шрифты Roblox по имени, любая жирность от 100 до 900 и курсив:

    h1 { font-family: Oswald, sans-serif; font-weight: 700; }
    .code { font-family: "Roboto Mono"; font-style: italic; }
    p { font: italic 600 18px/1.4 Montserrat; }

Имена: Arimo, Arial, SourceSans, BuilderSans, Gotham, Montserrat, Roboto, RobotoCondensed, RobotoMono, Ubuntu, Oswald, Nunito, TitilliumWeb, JosefinSans, Jura, Merriweather, Garamond, Bodoni, Antique, Fantasy, Code, Highway, SciFi, Michroma, Sarpanch, Arcade, Cartoon, Bangers, LuckiestGuy, FredokaOne, DenkOne, AmaticSC, PatrickHand, IndieFlower, Kalam, PermanentMarker, SpecialElite, Creepster, Fondamento, GrenzeGotisch. Пробелы и большие буквы не важны: "Roboto Mono" и robotomono одно и то же. Работают и общие имена: sans-serif, serif, monospace, cursive, fantasy, system-ui, а Helvetica, Georgia, Consolas и подобные заменяются похожими.

Шрифт из магазина Roblox (Creator Store) по номеру:

    @font-face { font-family: "Мой"; src: url(rbxassetid://12187365364); }
    h1 { font-family: "Мой"; }

В Lua:

    win:text({ text = "Выхино", font = "Oswald", weight = 700, italic = true, textSize = 24 })
    win:text({ text = "12:40", font = "rbxassetid://12187365364" })
    for _, name in gui.fonts() do print(name) end

Файлы .ttf и .woff с сайтов подключить нельзя: Roblox показывает только свои шрифты. Не во всех есть русские буквы, тогда их рисует запасной шрифт. Русские буквы точно есть в SourceSans, Montserrat, Roboto, RobotoCondensed, RobotoMono, Oswald, Merriweather.
