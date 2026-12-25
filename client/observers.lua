local stanceKey = 'poprpDrivebyLeanSeat'
local remote = {}
local hasRemote = false

function DBA.hasRemoteLean()
    return hasRemote
end

function DBA.openLeanWindow(vehicle, seat)
    if math.type(seat) ~= 'integer' or seat < 0 or seat > 2 then return end
    local window = DBA.passengerWindow(vehicle, seat)
    if DoesEntityExist(vehicle) and IsVehicleWindowIntact(vehicle, window) then
        RollDownWindow(vehicle, window)
    end
end

local function clearOverride(entry)
    if entry.applied and DoesEntityExist(entry.ped) and entry.ped ~= PlayerPedId()
        and NetworkGetEntityIsNetworked(entry.ped)
        and NetworkGetNetworkIdFromEntity(entry.ped) == entry.pedNetId then
        ClearPedDriveByClipsetOverride(entry.ped)
    end
end

local function observe(player, seen)
    local id = GetPlayerServerId(player)
    local stance = Player(id).state[stanceKey]
    if type(stance) ~= 'table' then return end
    local netId, seat = stance.vehicle, stance.seat
    if math.type(netId) ~= 'integer' or netId <= 0 or netId > 65535
        or math.type(seat) ~= 'integer' or seat < 0 or seat > 2 then return end

    local ped = GetPlayerPed(player)
    if ped == 0 or not DoesEntityExist(ped) or IsEntityDead(ped)
        or not NetworkGetEntityIsNetworked(ped) then return end
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle == 0 or not NetworkGetEntityIsNetworked(vehicle)
        or NetworkGetNetworkIdFromEntity(vehicle) ~= netId
        or GetPedInVehicleSeat(vehicle, seat) ~= ped then return end
    local clipset = DBA.leanClipset(vehicle, seat)
    if not clipset then return end

    seen[id] = true
    local pedNetId = NetworkGetNetworkIdFromEntity(ped)
    local entry = remote[id]
    if entry and entry.ped == ped and entry.pedNetId == pedNetId and entry.vehicle == vehicle
        and entry.netId == netId and entry.seat == seat and entry.clipset == clipset then return end
    if entry then clearOverride(entry) end
    remote[id] = { ped = ped, pedNetId = pedNetId, vehicle = vehicle, netId = netId, seat = seat, clipset = clipset }
    DBA.openLeanWindow(vehicle, seat)
end

local function refresh()
    local seen = {}
    local me = PlayerId()
    for _, player in ipairs(GetActivePlayers()) do
        if player ~= me then observe(player, seen) end
    end
    for id, entry in pairs(remote) do
        if not seen[id] then
            clearOverride(entry)
            remote[id] = nil
        end
    end

    hasRemote = next(remote) ~= nil
    DBA.setOverrideUser('remote', hasRemote)
    for _, entry in pairs(remote) do
        if not entry.applied and DBA.loadLeanClipset(entry.clipset) then
            SetPedDriveByClipsetOverride(entry.ped, entry.clipset)
            entry.applied = true
        end
    end
end

local queued = false
AddStateBagChangeHandler(stanceKey, nil, function()
    if queued then return end
    queued = true
    SetTimeout(0, function()
        queued = false
        refresh()
    end)
end)

CreateThread(function()
    while true do
        refresh()
        Wait(150)
    end
end)

AddEventHandler('onClientResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() then return end
    for _, entry in pairs(remote) do clearOverride(entry) end
    remote = {}
    hasRemote = false
    DBA.setOverrideUser('remote', false)
end)
