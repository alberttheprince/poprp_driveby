local stance
local sequence = 0
local requestEvent = 'poprp_driveby:setLean'
local entryLeadMs = 200
local cameraOwned = false
local carCameraContext, leanViewMode = 1, 1
local borrowedFirstPerson = false

local function setCameraOwned(owned)
    if cameraOwned == owned then return end
    if not owned and borrowedFirstPerson then
        if GetCamViewModeForContext(carCameraContext) == leanViewMode then
            SetCamViewModeForContext(carCameraContext, 4)
        end
        borrowedFirstPerson = false
    end
    cameraOwned = owned
    TriggerEvent('poprp_driveby:cameraChanged', owned)
end

local function ownsDriveByCamera()
    return cameraOwned and stance ~= nil and stance.ped == PlayerPedId()
        and GetVehiclePedIsIn(stance.ped, false) == stance.vehicle
        and GetPedInVehicleSeat(stance.vehicle, stance.seat) == stance.ped
end

exports('ownsDriveByCamera', ownsDriveByCamera)

local function sendRequest(s, enabled)
    sequence = sequence + 1
    s.sequence = sequence
    TriggerServerEvent(requestEvent, s.netId, enabled, sequence, s.seat)
end

local function clearOverride(s)
    if s.holdingAim and not Config.AutoLeanOnAim then
        SetPlayerForcedAim(PlayerId(), false)
        s.holdingAim = false
    end
    if not s.entered then return end
    if DoesEntityExist(s.ped) then ClearPedDriveByClipsetOverride(s.ped) end
    DBA.setOverrideUser('local', false)
    s.entered = false
end

local function tuck(message)
    local s = stance
    if not s or s.phase == 'tucking' then return end
    DrivebyTrace.mark(s, message or 'tuck requested')
    if s.sequence then sendRequest(s, false) end
    clearOverride(s)
    s.phase, s.since = 'tucking', GetGameTimer()
    if message then DBA.notify(message) end
end

local function toggleLean()
    if IsPauseMenuActive() or IsNuiFocused() then return end
    if stance then
        tuck()
        return
    end
    local c = DrivebyAim.context()
    if not c or DrivebyAim.cameraUnavailable() then return end
    local netId = NetworkGetEntityIsNetworked(c.vehicle) and NetworkGetNetworkIdFromEntity(c.vehicle)
    if not netId or netId == 0 then
        if not Config.AutoLeanOnAim then DBA.notify('This vehicle is unavailable for a passenger lean.') end
        return
    end
    local heading = DrivebyAim.heading(c.vehicle)
    local firstPerson = DrivebyAim.isFirstPerson()
    local pitch = DrivebyAim.pitch()
    if heading == nil or pitch == nil then return end
    stance = {
        phase = 'preparing', since = GetGameTimer(), ped = c.ped,
        vehicle = c.vehicle, netId = netId, seat = c.seat, clipset = c.clipset,
    }
    DrivebyTrace.start(stance, c, heading, pitch, firstPerson)
    if firstPerson then
        stance.entryHeading = DrivebyAim.entryHeading(c, heading)
        stance.entryPitch = pitch
    end
    setCameraOwned(true)
end

DBA.registerControls(toggleLean)

local passengerAim = 91
local aimHeld = false

local function updateAutomaticLean()
    if not stance and not IsPedInAnyVehicle(PlayerPedId(), false) then
        aimHeld = false
        return false
    end
    if IsControlPressed(0, passengerAim) then
        if not aimHeld and not stance then
            aimHeld = true
            toggleLean()
        end
    elseif aimHeld and not IsDisabledControlPressed(0, passengerAim) then
        aimHeld = false
        if stance then tuck() end
    end
    return true
end

RegisterNetEvent('poprp_driveby:leanResult', function(netId, seq, approved, seat)
    local s = stance
    if not s or s.netId ~= netId or s.seat ~= seat or s.sequence ~= seq or s.phase == 'tucking' then return end
    if not approved then
        tuck('Returned to the seat.')
    elseif s.phase == 'requested' then
        s.phase, s.since = 'entering', GetGameTimer()
        DrivebyTrace.mark(s, 'server approved')
    end
end)

local function tick(c)
    local s = stance
    local now = GetGameTimer()
    local sameSeat = c and c.vehicle == s.vehicle and c.ped == s.ped and c.seat == s.seat
    if not sameSeat then
        setCameraOwned(false)
        tuck()
        if c and c.vehicle == s.vehicle and c.ped == s.ped and c.seat ~= s.seat
            and IsPedDoingDriveby(c.ped) and now - s.since < 2500 then
            DrivebyAim.releaseAimTask()
            return
        end
        stance = nil
        return
    end
    local aiming = IsPedDoingDriveby(s.ped)
    if IsPauseMenuActive() or IsNuiFocused() or DrivebyAim.cameraUnavailable() then
        tuck()
    elseif s.phase == 'preparing' and s.entryHeading ~= nil then
        if not aiming then
            if DrivebyAim.isFirstPerson() then
                if not borrowedFirstPerson then DrivebyTrace.mark(s, 'switch to chase camera') end
                SetCamViewModeForContext(carCameraContext, leanViewMode)
                borrowedFirstPerson = true
            elseif DrivebyAim.heading(c.vehicle) ~= nil and DrivebyAim.pitch() ~= nil then
                DrivebyTrace.mark(s, 'restore entry sightline')
                SetGameplayCamRelativeHeading(s.entryHeading)
                SetGameplayCamRelativePitch(s.entryPitch, 1.0)
                s.entryHeading, s.entryPitch = nil, nil
            end
        end
    elseif DrivebyAim.isFirstPerson() then
        tuck()
    end
    local elapsed = now - s.since
    if s.phase == 'tucking' then
        DrivebyAim.releaseAimTask()
        if not aiming or elapsed > 2500 then
            stance = nil
            setCameraOwned(false)
        end
        return
    end
    if s.phase ~= 'outside' then
        DrivebyAim.releaseAimTask()
        if elapsed > 4000 then
            tuck('Could not start the passenger lean.')
            return
        end
        if s.phase == 'preparing' and s.entryHeading == nil and not aiming and DBA.loadLeanClipset(s.clipset) then
            s.phase, s.since = 'requested', now
            sendRequest(s, true)
            DrivebyTrace.mark(s, 'animation set loaded; requested seat')
        elseif s.phase == 'entering' and not aiming then
            local heading = DrivebyAim.heading(c.vehicle)
            if heading == nil or DrivebyAim.pitch() == nil then
                tuck()
                return
            end
            if not s.entered then
                DrivebyTrace.camera(s, 'window-entry')
                DrivebyTrace.mark(s, 'apply clipset override')
                DBA.setOverrideUser('local', true)
                SetPedDriveByClipsetOverride(s.ped, s.clipset)
                DrivebyTrace.mark(s, 'override returned; open window')
                DBA.openLeanWindow(c.vehicle, c.seat)
                DrivebyTrace.mark(s, 'window call returned')
                s.entered = true
            end
            if elapsed >= entryLeadMs then
                local target = DrivebyAim.entryHeading(c, heading)
                if target ~= heading then SetGameplayCamRelativeHeading(target) end
                s.phase, s.since = 'outside', now
            end
        end
        return
    end

    if not aiming and not s.aimStarted and elapsed > 2200 then
        tuck('Passenger aiming is unavailable here.')
        DrivebyAim.releaseAimTask()
        return
    end
    DrivebyTrace.aimCamera(s, aiming)
    if not DrivebyAim.updateLean(c, aiming, s) then
        tuck()
        DrivebyAim.releaseAimTask()
        return
    end
    s.holdingAim = true
    if aiming then s.aimStarted = true end
end

CreateThread(function()
    while true do
        local monitoringAim = Config.AutoLeanOnAim and updateAutomaticLean()
        if stance then
            tick(DrivebyAim.context(stance))
        end
        local showingHint = not Config.AutoLeanOnAim and DBA.updateHint(stance)
        Wait((stance or monitoringAim or showingHint) and 0 or 100)
    end
end)

AddEventHandler('onResourceStop', function(resource)
    if resource ~= GetCurrentResourceName() or not stance then return end
    setCameraOwned(false)
    if stance.sequence and stance.phase ~= 'tucking' then sendRequest(stance, false) end
    clearOverride(stance)
end)
