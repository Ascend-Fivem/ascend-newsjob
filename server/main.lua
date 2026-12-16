local Ascend = exports['ascend-base']:GetCoreObject({ 'Functions', 'Commands' })

RegisterNetEvent('ascend-newsjob:server:addVehicleItems', function(plate)
    local src = source
    local Player = exports['ascend-base']:GetPlayer(src)
    if not Player or Player.PlayerData.job.name ~= 'reporter' then return end
    if not exports['ascend-vehiclekeys']:HasKeys(src, plate) then return end

    exports['ascend-inventory']:CreateInventory('trunk-' .. plate)

    for slot, item in pairs(Config.VehicleItems) do
        exports['ascend-inventory']:AddItem('trunk-' .. plate, item.name, item.amount, slot, item.info, 'ascend-newsjob:vehicleItems')
    end
end)

if Config.UseableItems then
    Ascend.Functions.CreateUseableItem('newscam', function(source)
        local Player = exports['ascend-base']:GetPlayer(source)
        if not Player or Player.PlayerData.job.name ~= 'reporter' then return end

        TriggerClientEvent('Cam:ToggleCam', source)
    end)

    Ascend.Functions.CreateUseableItem('newsmic', function(source)
        local Player = exports['ascend-base']:GetPlayer(source)
        if not Player or Player.PlayerData.job.name ~= 'reporter' then return end

        TriggerClientEvent('Mic:ToggleMic', source)
    end)

    Ascend.Functions.CreateUseableItem('newsbmic', function(source)
        local Player = exports['ascend-base']:GetPlayer(source)
        if not Player or Player.PlayerData.job.name ~= 'reporter' then return end

        TriggerClientEvent('Mic:ToggleBMic', source)
    end)
else
    Ascend.Commands.Add('newscam', 'Grab a news camera', {}, false, function(source, _)
        local Player = exports['ascend-base']:GetPlayer(source)
        if not Player or Player.PlayerData.job.name ~= 'reporter' then return end

        TriggerClientEvent('Cam:ToggleCam', source)
    end)

    Ascend.Commands.Add('newsmic', 'Grab a news microphone', {}, false, function(source, _)
        local Player = exports['ascend-base']:GetPlayer(source)
        if not Player or Player.PlayerData.job.name ~= 'reporter' then return end

        TriggerClientEvent('Mic:ToggleMic', source)
    end)

    Ascend.Commands.Add('newsbmic', 'Grab a Boom microphone', {}, false, function(source, _)
        local Player = exports['ascend-base']:GetPlayer(source)
        if not Player or Player.PlayerData.job.name ~= 'reporter' then return end

        TriggerClientEvent('Mic:ToggleBMic', source)
    end)
end
