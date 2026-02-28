ESX = exports["es_extended"]:getSharedObject()

RegisterNetEvent("au:create")
AddEventHandler("au:create", function(targetId, data)
    local src = source
    local xPlayer = ESX.GetPlayerFromId(src)

    if xPlayer.job.name ~= Config.AllowedJob then return end

    local targetPlayer = ESX.GetPlayerFromId(targetId)
    if not targetPlayer then return end

    local metadata = {
        name = data.name,
        krankenkasse = data.krankenkasse,
        seit = data.seit,
        bis = data.bis,
        arzt = data.arzt,
        serial = "AU-" .. math.random(100000,999999)
    }

    targetPlayer.addInventoryItem(Config.ItemName, 1, metadata)

    TriggerClientEvent("au:openUI", targetId, metadata)
end)

ESX.RegisterUsableItem(Config.ItemName, function(source, item)
    TriggerClientEvent("au:openUI", source, item.metadata)
end)