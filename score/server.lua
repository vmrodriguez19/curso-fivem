lib.callback.register('papito:obtenerPlayers', function (source)
    local players = {}

    for _, player in ipairs(GetPlayers()) do
        table.insert(players, {
            id = tonumber(player),
            nombre = GetPlayerName(player)
        })
    end
    return players
    
end)