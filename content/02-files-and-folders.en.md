# Files and folders of a project

A project is laid out in folders. The ending is picked when a file is made: .lua, .html, .css, .js, .json, .txt or .md. The folder is written in the name: web/style.css.

    server/main.lua        client/main.lua        shared/util.lua
    web/index.html         web/style.css          web/app.js
    data/prices.json       server/secret.json     README.md

    local util = require("../shared/util")            -- from the file that asks; "/shared/util" from the top
    local prices = files.json("/data/prices.json")
    local text = files.read("/README.md")
    for _, name in files.list("data") do print(name, files.size("/" .. name)) end
    print(files.exists("/data/x.json"), #files.lines("/README.md"))

The first folder decides where a .lua file works: server, client or shared. Files of server/ are not sent to the players, a .json too.

The editor colours all these languages and marks a mistake with the number of its line at once.

A page finds its files as a usual site does: in web/index.html href="style.css" and src="app.js" are enough. fetch("/data/prices.json") reads a file of the project.
