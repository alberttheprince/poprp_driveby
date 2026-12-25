DrivebyAim = {}

function DrivebyAim.context(stance)
    local ped = PlayerPedId()
    local vehicle = GetVehiclePedIsIn(ped, false)
    if vehicle == 0 then return nil, 'Sit in a window passenger seat first.' end
    if IsPedDeadOrDying(ped, true) then return nil, 'You cannot lean out while down.' end
    if IsPedCuffed(ped) then return nil, 'You cannot lean out while handcuffed.' end
    local first, second = GetCurrentPedVehicleWeapon(ped)
    local mounted = second or first
    if type(mounted) == 'number' and mounted ~= 0 then
        return nil, 'Switch from the mounted weapon to a pistol.'
    end
    local passengerCount = GetVehicleMaxNumberOfPassengers(vehicle)
    local seat = stance and stance.seat
    if not seat or stance.vehicle ~= vehicle or GetPedInVehicleSeat(vehicle, seat) ~= ped then
        seat = nil
        for candidate = 0, math.min(2, passengerCount - 1) do
            if GetPedInVehicleSeat(vehicle, candidate) == ped then
                seat = candidate
                break
            end
        end
    end
    if seat == nil then
        return nil, 'Move to a front or rear window passenger seat.'
    end
    local weapon = GetSelectedPedWeapon(ped)
    if weapon == joaat('WEAPON_UNARMED') or not IsWeaponValid(weapon)
        or not HasPedGotWeapon(ped, weapon, false) then
        return nil, 'No weapon is equipped. Draw a pistol first.'
    end
    if not DBA.isOneHanded(weapon) or GetWeapontypeModel(weapon) == 0 then
        return nil, 'This weapon cannot be used for a passenger lean. Equip a pistol.'
    end
    local model = GetEntityModel(vehicle)
    local layout = GetVehicleLayoutHash(vehicle)
    local clipset, reason = DBA.leanClipset(vehicle, seat, model, layout, passengerCount)
    if not clipset then return nil, reason end
    return {
        ped = ped,
        vehicle = vehicle,
        model = model,
        seat = seat,
        layout = layout,
        weapon = weapon,
        clipset = clipset,
    }
end

local function finite(value)
    return value > -math.huge and value < math.huge
end

function DrivebyAim.pitch()
    local pitch = GetGameplayCamRelativePitch()
    if pitch >= -90.0 and pitch <= 90.0 then return pitch end
end

function DrivebyAim.heading(vehicle)
    if not DrivebyAim.isFirstPerson() then
        local heading = GetGameplayCamRelativeHeading()
        if finite(heading) then return (heading + 180.0) % 360.0 - 180.0 end
        return nil
    end
    local rot = GetFinalRenderedCamRot(2)
    if not finite(rot.x) or not finite(rot.z) then return nil end
    local pitch, yaw = math.rad(rot.x), math.rad(rot.z)
    local pos = GetEntityCoords(vehicle)
    if not finite(pos.x) or not finite(pos.y) or not finite(pos.z) then return nil end
    local horizontal = math.cos(pitch)
    local direction = GetOffsetFromEntityGivenWorldCoords(vehicle,
        pos.x - math.sin(yaw) * horizontal, pos.y + math.cos(yaw) * horizontal, pos.z + math.sin(pitch))
    if not finite(direction.x) or not finite(direction.y)
        or direction.x * direction.x + direction.y * direction.y < 1e-8 then return nil end
    return math.deg(math.atan(-direction.x, direction.y))
end

function DrivebyAim.isFirstPerson()
    return GetCamViewModeForContext(GetCamActiveViewModeContext()) == 4
end

function DrivebyAim.cameraUnavailable()
    return GetCamActiveViewModeContext() ~= 1 or IsBonnetCinematicCamRendering()
        or (IsInVehicleCamDisabled() and not DrivebyAim.isFirstPerson())
end

local attackControls = {24, 69, 70, 92, 257}
local lastHeading

local function windowArc(context)
    if context.seat == 0 then return Config.SeatArcs[0].outside end
    local modelSeats = Config.ModelOutsideArcs[context.model]
    return modelSeats and modelSeats.layout == context.layout and modelSeats[context.seat]
        or Config.LeanOutsideArcs[context.clipset] or Config.SeatArcs[context.seat].outside
end

local function crossedEdge(yaw, arc, previous)
    if previous ~= nil then
        local step = (yaw - previous + 180.0) % 360.0 - 180.0
        local nextHeading = previous + step
        if nextHeading > arc.left then return arc.left end
        if nextHeading < -arc.right then return -arc.right end
    end
    if yaw > arc.left or yaw < -arc.right then
        local fromLeft = math.abs((yaw - arc.left + 180.0) % 360.0 - 180.0)
        local fromRight = math.abs((yaw + arc.right + 180.0) % 360.0 - 180.0)
        return fromLeft <= fromRight and arc.left or -arc.right
    end
end

function DrivebyAim.entryHeading(context, heading)
    local arc = windowArc(context)
    local minimum, maximum = -arc.right, arc.left
    if heading >= minimum and heading <= maximum then return heading end
    local broadside = context.seat == 1 and 90.0 or -90.0
    if broadside >= minimum and broadside <= maximum then return broadside end
    return (minimum + maximum) * 0.5
end

local function suppressFire()
    for i = 1, #attackControls do
        DisableControlAction(0, attackControls[i], true)
    end
end

local horizontalAxes = { 1, 66 }
local function limitWindowTurn(yaw, arc, edge)
    DisableControlAction(0, 26, true)
    DisableControlAction(0, 79, true)
    local nearLeft = edge == arc.left or (not edge and yaw >= arc.left - 1.0)
    local nearRight = edge == -arc.right or (not edge and yaw <= -arc.right + 1.0)
    if not nearLeft and not nearRight then return end
    DisableControlAction(0, nearLeft and 5 or 6, true)
    for _, axis in ipairs(horizontalAxes) do
        local input = GetControlNormal(0, axis)
        if (nearLeft and input < 0) or (nearRight and input > 0) then
            DisableControlAction(0, axis, true)
        end
    end
end

function DrivebyAim.releaseAimTask()
    lastHeading = nil
    DisableControlAction(0, 25, true)
    DisableControlAction(0, 68, true)
    DisableControlAction(0, 91, true)
    DisablePlayerFiring(PlayerId(), true)
    suppressFire()
end

function DrivebyAim.updateLean(context, aiming, stance)
    local arc = windowArc(context)
    local yaw = DrivebyAim.heading(context.vehicle)
    local pitch = DrivebyAim.pitch()
    if yaw == nil or pitch == nil then
        DrivebyTrace.invalid(stance)
        return false
    end
    local edge = crossedEdge(yaw, arc, lastHeading)
    local sampled = DrivebyTrace.sample(stance, context, aiming, yaw, pitch, edge, arc)
    lastHeading = edge or yaw
    limitWindowTurn(yaw, arc, edge)
    if edge or not aiming then suppressFire() end
    if not Config.AutoLeanOnAim then
        SetPlayerForcedAim(PlayerId(), true)
        SetControlNormal(0, 25, 1.0)
        SetControlNormal(0, 91, 1.0)
    end
    if sampled then DrivebyTrace.mark(stance, 'aim inputs returned') end
    return true
end
