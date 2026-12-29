pcall(function()
    local url

    if game.GameId == 994732206 then
        url = "https://gist.githubusercontent.com/lenguyenvietnam0-stack/6f16694b4ab7e987e43ff9efbd20e617/raw/2d3245b40b8f25afb2e32482449f58fd71c1eba9/loader.lua"
    else
        url = "LINK_GAME_2"
    end

    loadstring(game:HttpGet(url))()
end)
