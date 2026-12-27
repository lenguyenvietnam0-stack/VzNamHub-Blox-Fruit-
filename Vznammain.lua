local games = {
    [2753915549] = "https://raw.githubusercontent.com/lenguyenvietnam0-stack/VzNamHub-Blox-Fruit-/refs/heads/main/loadervznamhub.lua",
    [4442272183] = "https://example.com/game2.lua",
}

local url = games[game.PlaceId]

if url then
    loadstring(game:HttpGet(url))()
else
    warn("Game chưa được hỗ trợ!")
end
