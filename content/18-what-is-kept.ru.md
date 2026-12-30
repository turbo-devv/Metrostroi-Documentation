# Память

data хранит значения между запусками и перезапусками сервера, у каждого проекта своё, до 200000 знаков. Только на сервере.

    data.set("money", { [tostring(player.id)] = 50 })
    local money = data.get("money", {})                 -- the second: if there is nothing
    data.update("visits", function(n) return (n or 0) + 1 end)
    data.remove("money")
    print(table.concat(data.keys(), ", "))

Запись в хранилище идёт раз в 20 секунд и при закрытии сервера.
