local Tunnel = module("vrp","lib/Tunnel")
local Proxy = module("vrp","lib/Proxy")
vRPC = Tunnel.getInterface("vRP")
vRP = Proxy.getInterface("vRP")

local currentCity = Config.DefaultCity
local currentInterval = Config.DefaultInterval

RegisterCommand("clima", function(source, Message)
    local Passport = vRP.Passport(source)
    if Passport and vRP.HasGroup(Passport, "Admin") then
        TriggerClientEvent("clima:openNUI", source)
    end
end)

function UpdateWeather()
    local safeCity = string.gsub(currentCity, " ", "%%20")
    local url = string.format("https://api.openweathermap.org/data/2.5/weather?q=%s&appid=%s", safeCity, Config.APIKey)

    PerformHttpRequest(url, function(err, text, headers)
        if err == 200 then
            local data = json.decode(text)
            if data and data.weather then
                local rawWeather = data.weather[1].main
                local gtaWeather = Config.WeatherMap[rawWeather] or "CLEAR"
                GlobalState.Weather = gtaWeather
            end
        end
    end, "GET", "")
end

Citizen.CreateThread(function()
    while true do
        UpdateWeather()
        Citizen.Wait(currentInterval * 60 * 1000)
    end
end)

RegisterNetEvent("clima:searchCity")
AddEventHandler("clima:searchCity", function(query)
    local src = source
    local safeQuery = string.gsub(query, " ", "%%20")
    local url = string.format("http://api.openweathermap.org/geo/1.0/direct?q=%s&limit=5&appid=%s", safeQuery, Config.APIKey)

    PerformHttpRequest(url, function(err, text, headers)
        if err == 200 then
            local results = json.decode(text)
            TriggerClientEvent("clima:receiveSearch", src, results)
        end
    end, "GET", "")
end)

RegisterNetEvent("clima:saveWeatherConfig")
AddEventHandler("clima:saveWeatherConfig", function(data)
    currentCity = data.city
    currentInterval = tonumber(data.interval)
    UpdateWeather()
end)