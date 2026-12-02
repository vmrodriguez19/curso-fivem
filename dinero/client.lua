local punto = vec3(318.06, -820.01, 29.28)

CreateThread(function ()
    while true do
        local sleep = 1000
        local dist = #(GetEntityCoords(PlayerPedId()) - punto)

        if dist < 20.0 then
            sleep = 0        -- cerca: dibujar cada frame.
            DrawMarker(1, punto.x, punto.y, punto.z - 1.0, 0, 0, 0, 0, 0, 0,
                1.5, 1.5, 0.5, 255, 200, 0, 150, false, false, 2, false, nil, nil, false)
        end

        Wait(sleep)
    end
end)