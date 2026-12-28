local function notify(message)
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(false, false)
end

RegisterCommand('range', function(_, args)
    local pin = GetFirstBlipInfoId(8)
    if not DoesBlipExist(pin) then return notify('Set a waypoint first.') end
    local a, b = GetEntityCoords(PlayerPedId()), GetBlipInfoIdCoord(pin)
    local meters = math.sqrt((a.x-b.x)^2 + (a.y-b.y)^2)
    if args[1] == 'mi' then
        notify(('Waypoint: %.2f mi'):format(meters / 1609.344))
    elseif meters >= 1000 then
        notify(('Waypoint: %.2f km'):format(meters / 1000))
    else
        notify(('Waypoint: %.0f m'):format(meters))
    end
end, false)
