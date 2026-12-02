RegisterCommand('anuncio', function (source, args, rawCommand)
    local src = source
    local msg = table.concat(args, " ")
    local validarTxt = exports['curso_utils']:validarTexto(msg)
    local validarSrc = exports['curso_utils']:validarSource(src)


    
    if not validarTxt then
        if validarSrc then
            TriggerClientEvent('chat:addMessage', src, {
                args = { '^1Anuncio', 'Debes ingresar un texto.' }
            })
            
        else
            print('^1[anuncio]^7 Debes ingresar un texto.')
        end
        return
    end
    
    TriggerClientEvent('papito:mostrarAnuncio', -1, msg)
end, false)