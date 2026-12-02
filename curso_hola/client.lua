RegisterCommand('hola',function ()
    TriggerServerEvent('curso:hola','Hola servidor')    -- saldría en la consola F8
end, false)

RegisterNetEvent('curso:respuesta', function (texto)
    print(texto)
    
end)