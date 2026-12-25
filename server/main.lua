local stanceKey = 'poprpDrivebyLeanSeat'
local resultEvent = 'poprp_driveby:leanResult'
local leases = {}
local lastSequence = {}

local function occupiesSeat(src, ped, vehicle, seat)
    return ped ~= 0 and vehicle ~= 0
        and DoesEntityExist(ped) and DoesEntityExist(vehicle)
        and GetEntityType(vehicle) == 2 and GetPlayerPed(src) == ped
        and GetEntityHealth(ped) > 0
        and GetVehiclePedIsIn(ped, false) == vehicle
        and GetPedInVehicleSeat(vehicle, seat) == ped
end

local function printLastSample(src, lease, reason)
    if not lease.traceEnabled then return end
    local age = lease.sampleAt and (' age=%dms'):format(GetGameTimer() - lease.sampleAt) or ''
    print(('[leantrace] src=%d net=%d seat=%d seq=%d %s%s | last client sample: %s')
        :format(src, lease.netId, lease.seat, lease.seq, reason, age, lease.sample or 'none received'))
end

local function clearLease(src, notify)
    local lease = leases[src]
    if not lease then return end
    leases[src] = nil
    if notify then printLastSample(src, lease, 'seat or entity lost') end
    if GetPlayerName(src) then
        Player(src).state:set(stanceKey, false, true)
        if notify then
            TriggerClientEvent(resultEvent, src, lease.netId, lease.seq, false, lease.seat)
        end
    end
end

RegisterNetEvent('poprp_driveby:setLean', function(netId, enabled, seq, seat)
    local src = source
    if math.type(netId) ~= 'integer' or netId <= 0 or netId > 65535
        or type(enabled) ~= 'boolean' or math.type(seq) ~= 'integer'
        or seq <= 0 or seq > 0x7fffffff
        or math.type(seat) ~= 'integer' or seat < 0 or seat > 2 then return end
    local previous = lastSequence[src] or 0
    local lease = leases[src]
    if seq <= previous then
        if seq == previous then
            TriggerClientEvent(resultEvent, src, netId, seq,
                lease ~= nil and lease.netId == netId and lease.seq == seq and lease.seat == seat, seat)
        end
        return
    end
    lastSequence[src] = seq

    if not enabled then
        if lease and lease.netId == netId and lease.seat == seat then clearLease(src, false) end
        TriggerClientEvent(resultEvent, src, netId, seq, false, seat)
        return
    end

    local vehicle = NetworkGetEntityFromNetworkId(netId)
    local ped = GetPlayerPed(src)
    if not occupiesSeat(src, ped, vehicle, seat) then
        if lease and not occupiesSeat(src, lease.ped, lease.vehicle, lease.seat) then clearLease(src, true) end
        TriggerClientEvent(resultEvent, src, netId, seq, false, seat)
        return
    end
    leases[src] = {
        vehicle = vehicle, ped = ped, netId = netId, seq = seq, seat = seat,
        traceEnabled = GetConvarInt('poprp_driveby_trace', 0) ~= 0,
    }
    Player(src).state:set(stanceKey, { vehicle = netId, seat = seat }, true)
    TriggerClientEvent(resultEvent, src, netId, seq, true, seat)
end)

RegisterNetEvent('poprp_driveby:traceSample', function(seq, sample, side)
    local src = source
    local lease = leases[src]
    if not lease or not lease.traceEnabled or lease.seq ~= seq or type(sample) ~= 'string'
        or #sample == 0 or #sample > 384 or sample:find('[^%w @=.,_+%-]')
        or (side ~= nil and side ~= 'left' and side ~= 'right') then return end
    local now = GetGameTimer()
    local firstEdge = side and not lease[side]
    if not firstEdge and lease.sampleAt and now - lease.sampleAt < 750 then return end
    if not occupiesSeat(src, lease.ped, lease.vehicle, lease.seat) then return end
    if side then lease[side] = true end
    lease.sample, lease.sampleAt = sample, now
end)

CreateThread(function()
    while true do
        Wait(250)
        for src, lease in pairs(leases) do
            if not occupiesSeat(src, lease.ped, lease.vehicle, lease.seat) then clearLease(src, true) end
        end
    end
end)

AddEventHandler('entityRemoved', function(entity)
    for src, lease in pairs(leases) do
        if lease.vehicle == entity or lease.ped == entity then clearLease(src, true) end
    end
end)

AddEventHandler('playerDropped', function()
    local src = source
    if leases[src] then printLastSample(src, leases[src], 'player dropped') end
    leases[src], lastSequence[src] = nil, nil
end)

local function resetBags(resource)
    if resource ~= GetCurrentResourceName() then return end
    for _, id in ipairs(GetPlayers()) do
        local state = Player(tonumber(id)).state
        if state[stanceKey] then state:set(stanceKey, false, true) end
    end
end
AddEventHandler('onResourceStart', resetBags)
AddEventHandler('onResourceStop', resetBags)
