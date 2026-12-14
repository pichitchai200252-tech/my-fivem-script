
-- RegisterCommand('OpenCouncilMenu', function()
OpenCouncilMenu = function()
	ESX.UI.Menu.CloseAll()
	SetNuiFocus(true, true)
    SendNUIMessage({
        message = 'openUI'
    })
    if false then
        SetTimecycleModifierStrength(0)
        SetTimecycleModifier('hud_def_blur')
        Citizen.CreateThread(function()
            for i = 1, 10 do
                Citizen.Wait(0)
                SetTimecycleModifierStrength(i / 10)
            end
        end)
    end
-- end, false)
end

RegisterNUICallback('quit', function(data)
	SetNuiFocus(false, false)
	SendNUIMessage({
        message = "closeUI"
    })

    local c = 1
    for i = 1, 50 do
        Citizen.Wait(0)
        c = c - 0.02
        DisableControlAction(0, 167, true)
        SetTimecycleModifierStrength(c)
    end
    DisableControlAction(0, 167, false)
    SetTimecycleModifier('default')
end)

RegisterNUICallback('action', function(data)
    if isBusy then 
        return 
    end

    local closestPlayer, closestDistance = ESX.Game.GetClosestPlayer()
    if closestPlayer ~= -1 and closestDistance <= 3.0 then
        
        if data.type == 'identity_card' then
            OpenIdentityCardMenu(closestPlayer)
            TriggerServerEvent('jsfour-idcard:open', GetPlayerServerId(closestPlayer), GetPlayerServerId(PlayerId()))
        elseif data.type == 'body_search' then
            OpenBodySearchMenu(closestPlayer)
        elseif data.type == 'handcuff' then
            playerheading = GetEntityHeading(GetPlayerPed(-1))
            playerlocation = GetEntityForwardVector(PlayerPedId())
            playerCoords = GetEntityCoords(GetPlayerPed(-1))
            TriggerServerEvent('esx_counciljob:handcuff', GetPlayerServerId(closestPlayer), playerheading, playerCoords, playerlocation)
        elseif data.type == 'unhandcuff' then
			playerheading = GetEntityHeading(GetPlayerPed(-1))
			playerlocation = GetEntityForwardVector(PlayerPedId())
			playerCoords = GetEntityCoords(GetPlayerPed(-1))
			TriggerServerEvent('esx_counciljob:unhandcuff', GetPlayerServerId(closestPlayer), playerheading, playerCoords, playerlocation)
        elseif data.type == 'drag' then
            TriggerServerEvent('esx_counciljob:drag', GetPlayerServerId(closestPlayer))
        elseif data.type == 'put_in_vehicle' then
            TriggerServerEvent('esx_counciljob:putInVehicle', GetPlayerServerId(closestPlayer))
        elseif data.type == 'out_the_vehicle' then
            TriggerServerEvent('esx_counciljob:OutVehicle', GetPlayerServerId(closestPlayer))
        elseif data.type == 'fine' then
            OpenFineMenu(closestPlayer)
        elseif data.type == 'unpaid_bills' then
            OpenUnpaidBillsMenu(closestPlayer)
        end
        
	else
		TriggerEvent("pNotify:SendNotification", {
			text = "ไม่มีผู้เล่นอยู่ใกล้คุณ",
			type = "error",
			timeout = 3000,
			layout = "centerLeft",
			queue = "global"
		})
	end
end)

