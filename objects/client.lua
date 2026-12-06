--[[local model  = `prop_mp_cone_02`

RequestModel(model)

while not HasModelLoaded(model) do
    Wait(0)
end

local ped = PlayerPedId()
local coords = GetOffsetFromEntityInWorldCoords(ped, 0.0, 5.0, 0.0)

local obj = CreateObject(model, coords.x, coords.y, coords.z, true, false, false)

while not DoesEntityExist(obj) do
    Wait(0)
end

PlaceObjectOnGroundProperly(obj)

FreezeEntityPosition(obj, true)
]]

RegisterCommand('cobj', function ()
    if DoesEntityExist(obj) then
        SetEntityCollision(obj, false, true)
    end
end, false)

RegisterCommand('dob', function ()
    if DoesEntityExist(obj) then
        DeleteEntity(obj)
    end
end, false)

RegisterCommand('invobj', function ()
    if DoesEntityExist(obj) then
        SetEntityAlpha(obj, 150, true)
    end
end, false)

RegisterCommand('wl', function ()
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)

    if vehicle ~= 0 and vehicle ~= -1 and DoesEntityExist(vehicle) then
        local model = `prop_warninglight_01`

        RequestModel(model)
        while not HasModelLoaded(model) do
            Wait(0)
        end

        local coords = GetEntityCoords(vehicle)
        local obj = CreateObject(model, coords.x, coords.y, coords.z, true, false, false)

        while not DoesEntityExist(obj) do
            Wait(0)
        end

        FreezeEntityPosition(obj, true)

        local boneIndex = GetEntityBoneIndexByName(vehicle, "bonnet")

        AttachEntityToEntity(obj, vehicle, boneIndex, 0.0, 0.0, 0.1, 0.0, 0.0, 0.0, false, false, false, false, 0, false)


    end
end, false)