pcall(function()
    local url

    if game.PlaceId == 107778070777162 or game.PlaceId == 80978566387592  then
        url = "https://raw.githubusercontent.com/lenguyenvietnam0-stack/VzNamHub-Blox-Fruit-/refs/heads/main/loadervznamhub.lua"
    elseif game.GameId == 10200395747 then
        url = ""
    else
        url = ""
    end

    loadstring(game:HttpGet(url))()
end)
