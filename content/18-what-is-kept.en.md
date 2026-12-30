# What is kept

data keeps values between the starts of the script and of the server, every project has its own, up to 200000 characters. On the server only.

    data.set("money", { [tostring(player.id)] = 50 })
    local money = data.get("money", {})                 -- the second: if there is nothing
    data.update("visits", function(n) return (n or 0) + 1 end)
    data.remove("money")
    print(table.concat(data.keys(), ", "))

It is written to the store every 20 seconds and when the server closes.
