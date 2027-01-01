# Players

players.list(), players.nameOf(number) (the name of somebody who is not here now, on the server, nil when Roblox did not answer), players.get(name or id). A player: id, name, displayName, here, position, health, maxHealth, driving, train, trains, isOwner, rank, language, phone, item, items, vars (a table for values of yours).

To set (server): health, maxHealth, walkSpeed, jumpHeight, size (1 is usual, from 0.2 to 5), frozen, muted.

Actions: p:tell(text), p:damage(n), p:teleport(station, place, train or player), p:launch(Vector3), p:enterCab(train), p:exitCab(), p:respawn(), p:kick(reason), p:toMenu() (off the map, back to the list of maps; not the owner), p:give(item), p:take(item), p:can(right). The rights of the server: server.permissions(). The owner cannot be kicked.

Roles of your own are kept in data:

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
