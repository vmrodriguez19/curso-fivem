RegisterCommand("hello", function (source)
    local src = source
    
    TriggerClientEvent('sayHelloToPlayer', src)
end, false)

AddEventHandler('playerConnecting', function (playerName, setKickReason, deferrals)
    local src = source
    print("Player connecting with tempory server ID: ".. src )
end)