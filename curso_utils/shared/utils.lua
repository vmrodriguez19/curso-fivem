function validarTexto(texto)
    if type(texto) ~= 'string' then
        return false
    end

    if not string.match(texto, '%S') then
        return false
    end

    return true
end

exports('validarTexto', validarTexto)

function validarSource(src)
    local controlador = nil
    if type(src) == 'number' then
        if src > 0 then
            controlador = true
        else
            controlador = false
        end    
    else
        controlador = false
        
    end

    return controlador
    
end

exports('validarSource', validarSource)
