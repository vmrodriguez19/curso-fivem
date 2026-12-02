RegisterNetEvent('papito:mostrarAnuncio')
AddEventHandler('papito:mostrarAnuncio', function (msg)
    if not msg or msg == '' then return end

    print('[ANUNCIO]:'.. msg)
    TriggerEvent('chat:addMessage', {
        args = {'^3[ANUNCIO]^7', msg}
    })

end)


