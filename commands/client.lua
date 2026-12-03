RegisterNetEvent('sayHelloToPlayer',function ()
    TriggerEvent("chat:addMessage", {
        args = {"Server", "Hello from the server!"}
    })
end)

