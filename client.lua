local isMenuOpen = false

RegisterNetEvent("clima:openNUI")
AddEventHandler("clima:openNUI", function()
    isMenuOpen = true
    SetNuiFocus(isMenuOpen, isMenuOpen)
    SendNUIMessage({ action = "open" })
end)

RegisterNUICallback("search", function(data, cb)
    TriggerServerEvent("clima:searchCity", data.query)
    cb('ok')
end)

RegisterNetEvent("clima:receiveSearch")
AddEventHandler("clima:receiveSearch", function(results)
    SendNUIMessage({ action = "results", data = results })
end)

RegisterNUICallback("save", function(data, cb)
    TriggerServerEvent("clima:saveWeatherConfig", data)
    isMenuOpen = false
    SetNuiFocus(false, false)
    cb('ok')
end)

RegisterNUICallback("close", function(data, cb)
    isMenuOpen = false
    SetNuiFocus(false, false)
    cb('ok')
end)