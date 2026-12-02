RegisterCommand('coords', function ()
    local ped = PlayerPedId()
    local c = GetEntityCoords(ped)
    local h = GetEntityHeading(ped)

    print(string.format('X:%.2f Y:%.2f Z:%.2f H:%.2f', c.x, c.y, c.z, h))
end, false)


RegisterCommand('auto', function (_, args)
    local modelo = args[1]
    
    
    if not validarTexto(modelo) then
        print('Debes ingresar un modelo de vehiculo')
        return
    end
    if not IsModelInCdimage(modelo) then 
        print(('El modelo: %s no existe!'):format(modelo))
        return 

    end
    
    lib.requestModel(modelo)
    
    local ped = PlayerPedId()
    local c = GetEntityCoords(ped)
    local h = GetEntityHeading(ped)
    local veh = CreateVehicle(GetHashKey(modelo), c.x, c.y, c.z, h, true, false)
    
    TaskWarpPedIntoVehicle(ped, veh, -1)
    SetModelAsNoLongerNeeded(modelo)
end, false)