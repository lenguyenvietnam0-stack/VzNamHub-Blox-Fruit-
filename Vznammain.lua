local success, err = pcall(function()
    local url

    if game.GameId == 994732206 then
        url = "https://raw.githubusercontent.com/lenguyenvietnam0-stack/VzNamHub-Blox-Fruit-/refs/heads/main/loadervznamhub.lua"
    else
        url = "LINK_GAME_2"
    end

    loadstring(game:HttpGet(url))()
end)

if not success then
    game:GetService("StarterGui"):SetCore("SendNotification", {
        Title = "VzNamHub Error",
        Text = tostring(err),
        Duration = 10
    })
end
