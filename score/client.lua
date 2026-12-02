RegisterCommand('player', function ()
    local players = lib.callback.await('papito:obtenerPlayers', false)
    
    for _, player in ipairs(players) do
        print(('ID: %s | Nombre: %s'):format(player.id, player.nombre))
    end

end, false)