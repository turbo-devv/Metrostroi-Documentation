# Metrostroi Documentation

Документация скриптов Metrostroi в Roblox: Lua, HTML, CSS и JavaScript.

- Сайт: https://turbo-devv.github.io/Metrostroi-Documentation/
- JSON: https://turbo-devv.github.io/Metrostroi-Documentation/api/v1/index.json

Игра берёт справку и готовые примеры отсюда, поэтому после отправки изменений в `main` они появятся и в игре.

## Как изменить

1. Тексты лежат в `content/` (каждый раздел в двух файлах, `.ru.md` и `.en.md`), примеры в `examples/`. Первая строка раздела это заголовок, код сдвинут на четыре пробела.
2. `python3 build.py` собирает `index.html` и `api/v1/`.
3. `git commit` и `git push`.

`index.html` и `api/` руками не правьте: их перезапишет сборка.
