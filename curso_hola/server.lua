RegisterNetEvent('curso:hola', function (mensaje)
    local src = source
    print(('Jugador %s dice: %s'):format(src,mensaje))

    TriggerClientEvent('curso:respuesta', src, 'Te escuché')
end)