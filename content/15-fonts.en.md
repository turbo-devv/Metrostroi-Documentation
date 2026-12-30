# Fonts

In CSS and in the windows of Lua every font of Roblox works by its name, in any weight from 100 to 900 and in italic:

    h1 { font-family: Oswald, sans-serif; font-weight: 700; }
    .code { font-family: "Roboto Mono"; font-style: italic; }
    p { font: italic 600 18px/1.4 Montserrat; }

The names: Arimo, Arial, SourceSans, BuilderSans, Gotham, Montserrat, Roboto, RobotoCondensed, RobotoMono, Ubuntu, Oswald, Nunito, TitilliumWeb, JosefinSans, Jura, Merriweather, Garamond, Bodoni, Antique, Fantasy, Code, Highway, SciFi, Michroma, Sarpanch, Arcade, Cartoon, Bangers, LuckiestGuy, FredokaOne, DenkOne, AmaticSC, PatrickHand, IndieFlower, Kalam, PermanentMarker, SpecialElite, Creepster, Fondamento, GrenzeGotisch. Spaces and capitals do not matter: "Roboto Mono" and robotomono are the same. The common names work too: sans-serif, serif, monospace, cursive, fantasy, system-ui, and Helvetica, Georgia, Consolas and the like are replaced by similar ones.

A font of the Roblox Creator Store by its number:

    @font-face { font-family: "Mine"; src: url(rbxassetid://12187365364); }
    h1 { font-family: "Mine"; }

In Lua:

    win:text({ text = "Vykhino", font = "Oswald", weight = 700, italic = true, textSize = 24 })
    win:text({ text = "12:40", font = "rbxassetid://12187365364" })
    for _, name in gui.fonts() do print(name) end

Files .ttf and .woff from sites cannot be used: Roblox shows only its own fonts. Not all of them have Russian letters, a spare font draws those then. SourceSans, Montserrat, Roboto, RobotoCondensed, RobotoMono, Oswald and Merriweather do have them.
