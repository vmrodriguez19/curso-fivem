local model = `kanjo`

RequestModel(model)
while not HasModelLoaded(model) do
    Wait(0)
end

local ped = PlayerPedId()
local coords = GetEntityCoords(ped)
local heading = GetEntityHeading(ped)

local vehicle = CreateVehicle(model, coords.x, coords.y, coords.z, heading, true, false)

while not DoesEntityExist(vehicle) do
    Wait(0)
end

SetPedIntoVehicle(ped, vehicle, -1)

RegisterCommand('tpvehicle', function ()
    if DoesEntityExist(vehicle) then
        local ped = PlayerPedId()
        local coords = GetEntityCoords(ped)
        
        SetEntityCoords(vehicle, coords.x, coords.y, coords.z, false, false, false, false)

        local heading = GetEntityHeading(ped)
        
        
        SetPedIntoVehicle(ped, vehicle, -1)
    
        SetEntityHeading(vehicle, heading)
    end
end, false)

RegisterCommand('togglengine', function ()
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)
    
    if vehicle ~= 0 and vehicle ~= -1 and DoesEntityExist(vehicle) then
        local running = GetIsVehicleEngineRunning(vehicle)
        print('Vehicle Engine Running: '..tostring(running))

        if running then
            SetVehicleEngineOn(vehicle, false, true, true)
            print('Vehiculo apagado')
        else
            SetVehicleEngineOn(vehicle, true, true, true)
            print('Vehiculo prendido')
        end
    end
end, false)

RegisterCommand('opendoor', function ()
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)
    
    if vehicle ~= 0 and vehicle ~= -1 and DoesEntityExist(vehicle) then
        SetVehicleDoorOpen(vehicle, 0, false, true)
    
    end
end, false)

RegisterCommand('vehiclestats', function ()
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)

    if vehicle ~= 0 and vehicle ~= -1 and DoesEntityExist(vehicle) then
        local speed = GetEntitySpeed(vehicle) * 3.6
        local health = GetEntityHealth(vehicle)
        print('Speed: '..speed..", Health: ".. health)
    end
end, false)

RegisterCommand('dv', function ()

local ped = PlayerPedId()

local vehicle = GetVehiclePedIsIn(ped, false)

    if DoesEntityExist(vehicle) then
        DeleteEntity(vehicle)
        print('Vehiculo Eliminado')
    else
        print('No estas en un vehiculo!')
    end
end, false)

