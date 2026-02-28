ESX = exports["es_extended"]:getSharedObject()

RegisterCommand("au", function()

    local playerData = ESX.GetPlayerData()

    if playerData.job.name ~= Config.AllowedJob then
        lib.notify({description = "Keine Berechtigung", type = "error"})
        return
    end

    local input = lib.inputDialog("AU ausstellen", {
        {type = "input", label = "Name", required = true},
        {type = "input", label = "Krankenkasse", required = true},
        {type = "date", label = "Arbeitsunfähig seit", required = true},
        {type = "date", label = "Arbeitsunfähig bis", required = true},
        {type = "number", label = "Zielspieler ID (leer = nächster Spieler)"}
    })

    if not input then return end

    local targetId = input[5]

    if not targetId then
        local closestPlayer, distance = ESX.Game.GetClosestPlayer()
        if distance ~= -1 and distance <= 3.0 then
            targetId = GetPlayerServerId(closestPlayer)
        elseif Config.AllowSelfTest then
            targetId = GetPlayerServerId(PlayerId())
        else
            lib.notify({description = "Kein Spieler in der Nähe", type = "error"})
            return
        end
    end

    local data = {
        name = input[1],
        krankenkasse = input[2],
        seit = input[3],
        bis = input[4],
        arzt = playerData.firstName .. " " .. playerData.lastName
    }

    TriggerServerEvent("au:create", targetId, data)
end)

RegisterNetEvent("au:openUI")
AddEventHandler("au:openUI", function(metadata)
    SetNuiFocus(true, true)
    SendNUIMessage({
        action = "show",
        data = metadata
    })
end)

RegisterNUICallback("close", function(_, cb)
    SetNuiFocus(false, false)
    cb("ok")
end)