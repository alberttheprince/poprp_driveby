local movie, displayedKey, displayedLabel
local checkedAt, checkedStance, eligible, key

local function hideHint()
    if not movie then return end
    SetScaleformMovieAsNoLongerNeeded(movie)
    movie, displayedKey, displayedLabel = nil, nil, nil
end

local function setButton(button, label)
    CallScaleformMovieMethod(movie, 'CLEAR_ALL')
    CallScaleformMovieMethodWithNumber(movie, 'TOGGLE_MOUSE_BUTTONS', 0)
    BeginScaleformMovieMethod(movie, 'SET_DATA_SLOT')
    ScaleformMovieMethodAddParamInt(0)
    ScaleformMovieMethodAddParamPlayerNameString(button)
    ScaleformMovieMethodAddParamPlayerNameString(label)
    EndScaleformMovieMethod()
    CallScaleformMovieMethod(movie, 'DRAW_INSTRUCTIONAL_BUTTONS')
    displayedKey, displayedLabel = button, label
end

function DBA.updateHint(stance)
    local ox = DBA.oxCache
    if not Config.ShowHint or (stance and (stance.phase ~= 'outside' or not stance.aimStarted))
        or (not stance and ox and (not ox.vehicle or not ox.seat or ox.seat < 0 or ox.seat > 2)) then
        checkedAt, checkedStance = nil, nil
        hideHint()
        return false
    end

    local now = GetGameTimer()
    if not checkedAt or checkedStance ~= stance or now < checkedAt or now - checkedAt >= 200 then
        checkedAt, checkedStance = now, stance
        local context = stance or DrivebyAim.context()
        eligible = context and NetworkGetEntityIsNetworked(context.vehicle)
            and NetworkGetNetworkIdFromEntity(context.vehicle) ~= 0 and not DrivebyAim.cameraUnavailable()
        if eligible then key = GetControlInstructionalButton(0, DBA.leanControl, true) end
    end
    if not eligible or IsHudHidden() or IsPauseMenuActive() or IsNuiFocused() then
        hideHint()
        return false
    end

    if not movie then
        movie = RequestScaleformMovieInstance('INSTRUCTIONAL_BUTTONS')
        if movie == 0 then
            movie = nil
            return false
        end
    end
    if not HasScaleformMovieLoaded(movie) then return true end
    local button, label = key, stance and 'Tuck in' or 'Lean out'
    if not button or button == '' or button == 'b_995' then
        button, label = 't_?', 'Set a lean-out key in FiveM settings'
    end
    if button ~= displayedKey or label ~= displayedLabel then setButton(button, label) end
    DrawScaleformMovieFullscreen(movie, 255, 255, 255, 255, 1)
    return true
end

AddEventHandler('onResourceStop', function(resource)
    if resource == GetCurrentResourceName() then hideHint() end
end)
