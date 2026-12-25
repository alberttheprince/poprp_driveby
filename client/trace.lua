DrivebyTrace = {}

local sweepClips = { 'sweep_low', 'sweep_med', 'sweep_high', 'sweep_blocked' }

local function formatNumber(value, format)
    if value == nil then return 'unavailable' end
    if value ~= value then return 'NaN' end
    if math.abs(value) == math.huge then return value > 0 and 'inf' or '-inf' end
    return (format or '%.2f'):format(value)
end

function DrivebyTrace.mark(s, message)
    if not s.trace then return end
    print(('[leantrace] +%dms net=%d seq=%d %s: %s')
        :format(GetGameTimer() - s.trace.start, s.netId, s.sequence or 0, s.phase, message))
end

function DrivebyTrace.camera(s, stage)
    if not s.trace then return end
    local position = GetFinalRenderedCamCoord()
    local ped = GetEntityCoords(s.ped)
    local x, y, z = position.x - ped.x, position.y - ped.y, position.z - ped.z
    local distance = math.sqrt(x*x + y*y + z*z)
    local rotation = GetFinalRenderedCamRot(2)
    local view = GetCamViewModeForContext(GetCamActiveViewModeContext())
    DrivebyTrace.mark(s, ('camera=%s view=%d aimCam=%s relativeYaw=%s worldYaw=%s worldPitch=%s fov=%s pedDistance=%s carYaw=%s')
        :format(stage, view, tostring(IsAimCamActive()), formatNumber(GetGameplayCamRelativeHeading()),
            formatNumber(rotation.z), formatNumber(rotation.x), formatNumber(GetFinalRenderedCamFov()),
            formatNumber(distance), formatNumber(GetEntityHeading(s.vehicle))))
end

function DrivebyTrace.aimCamera(s, aiming)
    local trace = s.trace
    if not trace then return end
    if not s.holdingAim then DrivebyTrace.camera(s, 'aim-request') end
    if aiming and not s.aimStarted then
        DrivebyTrace.camera(s, 'aim-active')
        trace.nextCamera = true
    elseif trace.nextCamera then
        DrivebyTrace.camera(s, 'next-frame')
        trace.nextCamera = nil
    end
end

function DrivebyTrace.start(s, c, yaw, pitch, firstPerson)
    if GetConvarInt('poprp_driveby_trace', 0) == 0 then return end
    s.trace = {start = GetGameTimer()}
    DrivebyTrace.mark(s, ('model=%08X layout=%08X seat=%d weapon=%08X set=%s firstPerson=%s yaw=%s pitch=%s')
        :format(c.model & 0xffffffff, c.layout & 0xffffffff, c.seat, c.weapon & 0xffffffff,
            s.clipset, tostring(firstPerson), formatNumber(yaw), formatNumber(pitch)))
    DrivebyTrace.camera(s, 'keypress')
end

function DrivebyTrace.invalid(s)
    if not s.trace then return end
    local rot = GetFinalRenderedCamRot(2)
    DrivebyTrace.mark(s, ('invalid camera sample: relative yaw=%s pitch=%s rendered yaw=%s pitch=%s')
        :format(formatNumber(GetGameplayCamRelativeHeading()), formatNumber(GetGameplayCamRelativePitch()),
            formatNumber(rot.z), formatNumber(rot.x)))
end

local function reportedSweeps(c)
    local playing = {}
    local dictionary = c.clipset == 'poprp@lean@sentinel5_ps' and 'poprp@lean@std_ps' or c.clipset
    for _, name in ipairs(sweepClips) do
        if IsEntityPlayingAnim(c.ped, dictionary, name, 3) then
            playing[#playing + 1] = name .. '@' .. formatNumber(GetEntityAnimCurrentTime(c.ped, dictionary, name), '%.3f')
        end
    end
    return #playing > 0 and table.concat(playing, ',') or 'unreported'
end

local function handAxisYaw(ped, bone)
    local a = GetPedBoneCoords(ped, bone, 0.0, 0.0, 0.0)
    local b = GetPedBoneCoords(ped, bone, 0.1, 0.0, 0.0)
    local x, y = b.x - a.x, b.y - a.y
    local lengthSq = x*x + y*y
    if lengthSq > 1e-8 and lengthSq < math.huge then return math.deg(math.atan(-x, y)) end
end

local function boneInVehicle(vehicle, entity, index)
    if not index or index < 0 then return end
    local world = GetWorldPositionOfEntityBone(entity, index)
    if not world then return end
    return GetOffsetFromEntityGivenWorldCoords(vehicle, world.x, world.y, world.z)
end

local function frontSeatPose(c)
    local car, ped = c.vehicle, c.ped
    local seat = boneInVehicle(car, car, GetEntityBoneIndexByName(car, 'seat_pside_f'))
    local hip = boneInVehicle(car, ped, GetPedBoneIndex(ped, 0x2e28))
    local left = boneInVehicle(car, ped, GetPedBoneIndex(ped, 0x3779))
    local right = boneInVehicle(car, ped, GetPedBoneIndex(ped, 0xcc4d))
    if not seat or not hip or not left or not right then return end
    return (' hipSeatX=%s hipSeatZ=%s ankleHipZL=%s ankleHipZR=%s')
        :format(formatNumber(hip.x - seat.x), formatNumber(hip.z - seat.z),
            formatNumber(left.z - hip.z), formatNumber(right.z - hip.z))
end

local weaponSocket = { bone = 60309, label = 'weaponSocketXWorld' }
local rightHand = { bone = 28422, label = 'rightHandXWorld' }
local fittedWeaponMounts = {
    ['poprp@lean@growlerc_native_ps'] = weaponSocket,
    ['poprp@lean@zentornoc_native_ps'] = weaponSocket,
    ['poprp@lean@growlerc_ps'] = rightHand,
    ['poprp@lean@zentornoc_ps'] = rightHand,
    ['poprp@lean@rumpo3_std_ps'] = weaponSocket,
    ['poprp@lean@sentinel5_ps'] = rightHand,
}

function DrivebyTrace.sample(s, c, aiming, yaw, pitch, edge, arc)
    local t = s.trace
    if not t then return end
    local now = GetGameTimer()
    local elapsed = now - (t.last or now)
    local moved = t.yaw and (math.abs((yaw - t.yaw + 180) % 360 - 180) >= 1 or math.abs(pitch - t.pitch) >= 1)
    local firstMotion = aiming and moved and not t.movedWhileAiming
    local atLeft = edge == arc.left
    local atRight = edge == -arc.right
    local firstEdge = (atLeft and not t.hitLeft) or (atRight and not t.hitRight)
    if t.last and not firstMotion and not firstEdge and not (aiming and not t.started)
        and (elapsed < 400 or (not moved and edge == t.edge and aiming == t.aiming and elapsed < 2000)) then return end
    t.last, t.yaw, t.pitch, t.edge, t.aiming = now, yaw, pitch, edge, aiming
    t.started = t.started or aiming
    t.movedWhileAiming = t.movedWhileAiming or (aiming and moved)
    t.hitLeft, t.hitRight = t.hitLeft or atLeft, t.hitRight or atRight
    local edgeText = edge and formatNumber(edge) or 'none'
    local mount = c.seat == 0 and fittedWeaponMounts[c.clipset]
    local handBone = mount and mount.bone or rightHand.bone
    local handLabel = mount and mount.label or 'handXWorld'
    local sample = ('model=%08X layout=%08X seat=%d set=%s weapon=%08X task=%s yaw=%s pitch=%s arc=%.1f..%.1f edge=%s clamp=none carYaw=%s %s=%s sweep=%s')
        :format(c.model & 0xffffffff, c.layout & 0xffffffff, c.seat, c.clipset, c.weapon & 0xffffffff,
            tostring(aiming), formatNumber(yaw), formatNumber(pitch), -arc.right, arc.left,
            edgeText, formatNumber(GetEntityHeading(c.vehicle)),
            handLabel, formatNumber(handAxisYaw(c.ped, handBone)), reportedSweeps(c))
    if mount then
        local ok, pose = pcall(frontSeatPose, c)
        if ok and pose and #sample + #pose <= 384 then sample = sample .. pose end
    end
    DrivebyTrace.mark(s, sample)
    local side = firstEdge and (atLeft and 'left' or 'right') or nil
    if side or not t.sent or now - t.sent >= 1000 then
        t.sent = now
        TriggerServerEvent('poprp_driveby:traceSample', s.sequence, sample, side)
    end
    return true
end
