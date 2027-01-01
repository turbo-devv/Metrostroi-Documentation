# Игроки

players.list(), players.nameOf(номер) (имя того, кого сейчас нет, только на сервере, nil: Roblox не ответил), players.get(имя или номер). Игрок: id, name, displayName, here, position, health, maxHealth, driving, train, trains, isOwner, rank, language, phone, item, items, vars (таблица для своих значений).

Менять (сервер): health, maxHealth, walkSpeed, jumpHeight, size (1: обычный размер, от 0.2 до 5), frozen, muted.

Действия: p:tell(текст), p:damage(n), p:teleport(станция, место, поезд или игрок), p:launch(Vector3), p:enterCab(поезд), p:exitCab(), p:respawn(), p:kick(причина), p:toMenu() (с карты к списку карт, владельца нельзя), p:give(предмет), p:take(предмет), p:can(право). Права сервера: server.permissions(). Владельца выгнать нельзя.

Свои роли удобно хранить в data:

    local roles = data.get("roles", {})
    local function setRole(player, role)
        roles[tostring(player.id)] = role
        data.set("roles", roles)
    end
    hook.Add("CanDrive", "roles", function(player, train)
        if roles[tostring(player.id)] ~= "driver" then
            return false
        end
    end)
