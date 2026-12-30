# The internet

On the server only and only the sites the owner of the server allowed: the project, the button Internet. It shows the addresses found in the code.

    local ok, r = pcall(http.request, {
        url = "https://api.site.com/scores", method = "POST",
        headers = { Authorization = "Bearer abc" }, body = { points = 5 },   -- a table goes as JSON
    })
    if ok and r.ok then
        print(r.status, json.decode(r.body))
    end
    local page = http.get("https://api.site.com/list?" .. http.query({ page = 1 }))
    print(page.status, #page.body)
    
    http.Fetch("https://api.site.com/a", function(body, size, headers, code)   -- as in GMod
        print(code, size)
    end, function(why) print("failed", why) end)

Also: http.post(address, body), http.Post(address, fields, success, failure), HTTP(table), http.encode(string), http.allowed(address).

Limits: 30 requests a minute for a project, 120 for the server, 4 at once, 100000 characters to send, 500000 to get, 15 s to wait. IP addresses, other ports, local names and sites of Roblox are closed. Code from the internet must not run: a project with the internet has no loadstring.

Do not send personal data of the players or their chat to sites. Keys belong in a server file: players do not get it, but all who have the right to scripts see it. Check what comes: a site can send anything.
