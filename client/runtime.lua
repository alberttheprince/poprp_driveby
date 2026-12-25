DBA = {}

local windowBones = { [0] = 'window_rf', [1] = 'window_lr', [2] = 'window_rr' }
local standardLayout = joaat('LAYOUT_STANDARD')
local removableRoofModels = { [joaat('stalion')] = true, [joaat('stalion2')] = true }
local extrasConvertibleFlag = 17
local noRoofFlag = 64
local restrictedHeightFlag = 89
local restrictedHeightHighFlag = 166
local restrictedHeightMidFlag = 192
local pistolGroup = joaat('GROUP_PISTOL')
local extras = {}
for _, name in ipairs({ 'WEAPON_STUNGUN', 'WEAPON_MICROSMG', 'WEAPON_MACHINEPISTOL',
                        'WEAPON_MINISMG', 'WEAPON_TECPISTOL' }) do
    extras[joaat(name)] = true
end

function DBA.isOneHanded(weapon)
    return extras[weapon] == true or GetWeapontypeGroup(weapon) == pistolGroup
end

local function aimHeightMode(vehicle)
    if GetVehicleHasFlag(vehicle, restrictedHeightFlag) then return restrictedHeightFlag end
    if GetVehicleHasFlag(vehicle, restrictedHeightHighFlag) then return restrictedHeightHighFlag end
    if GetVehicleHasFlag(vehicle, restrictedHeightMidFlag) then return restrictedHeightMidFlag end
    return 0
end

local function hasFittedRoof(vehicle, options)
    for _, extra in ipairs(options) do
        if DoesExtraExist(vehicle, extra) and IsVehicleExtraTurnedOn(vehicle, extra) then return true end
    end
    return false
end

local tampaGT = joaat('tampa4')
local tampaLayout = joaat('LAYOUT_STD_TAMPA4')

function DBA.passengerWindow(vehicle, seat, model)
    if seat == 0 and (model or GetEntityModel(vehicle)) == tampaGT and GetVehicleLayoutHash(vehicle) == tampaLayout then
        return 5, 'window_rm'
    end
    return seat + 1, windowBones[seat]
end

function DBA.leanClipset(vehicle, seat, vehicleModel, vehicleLayout, passengerCount)
    local window = windowBones[seat]
    if not window or seat >= (passengerCount or GetVehicleMaxNumberOfPassengers(vehicle)) then
        return nil, 'Move to a front or rear window passenger seat.'
    end
    local model = vehicleModel or GetEntityModel(vehicle)
    if not IsThisModelACar(model) then
        return nil, 'Use a car with a passenger window, such as the Asea.'
    end
    local layout = vehicleLayout or GetVehicleLayoutHash(vehicle)
    local roofSpec = Config.StockRoofSeats[model]
    if roofSpec then
        if layout ~= roofSpec.layout or not roofSpec[seat] then
            return nil, 'This seat has no matching side-window lean animation.'
        end
        if roofSpec.blockedMods then
            for _, slot in ipairs(roofSpec.blockedMods) do
                if GetVehicleMod(vehicle, slot) ~= -1 then
                    return nil, 'This modification changes the stock passenger opening.'
                end
            end
        end
        if roofSpec.roof == 'folding' then
            if not IsVehicleAConvertible(vehicle, false) or GetConvertibleRoofState(vehicle) ~= 0 then
                return nil, 'Fully raise the roof before starting the passenger lean.'
            end
        elseif roofSpec.roof == 'extra' and not hasFittedRoof(vehicle, roofSpec.parts[seat]) then
            return nil, 'Fit the factory roof over this passenger seat to lean out.'
        end
    elseif removableRoofModels[model] or IsVehicleAConvertible(vehicle, false) or GetVehicleHasFlag(vehicle, extrasConvertibleFlag)
        or GetVehicleHasFlag(vehicle, noRoofFlag) then
        return nil, 'Use a fixed-roof car or a supported convertible with its roof raised.'
    end
    local seats = Config.LeanLayouts[layout]
    local modelLayouts = Config.StockPassengerLeans[model]
    local addition = modelLayouts and modelLayouts[layout]
    if not seats and not addition and not roofSpec then
        return nil, 'This vehicle layout has no passenger lean animation.'
    end
    local set = roofSpec and roofSpec[seat] or seats and seats[seat]
    local stockSet = addition and addition[seat]
    if not set and not stockSet then
        return nil, 'This seat has no matching side-window lean animation.'
    end
    local height = layout ~= standardLayout and aimHeightMode(vehicle) or 0
    if stockSet and height == addition.height then
        set = stockSet
    elseif height ~= 0 or not set then
        return nil, 'This model restricts passenger aim height.'
    end
    if not GetIsDoorValid(vehicle, seat + 1) then
        return nil, 'This passenger seat needs its own door.'
    end
    local _, pane = DBA.passengerWindow(vehicle, seat, model)
    if GetEntityBoneIndexByName(vehicle, pane) < 0 then
        return nil, 'This passenger seat needs its own side window.'
    end
    local fit = seat == 0 and Config.FrontPassengerFits[model]
    if fit and fit.layout == layout and fit.base == set then set = fit.clipset end
    return set
end

local requested = {}
function DBA.loadLeanClipset(name)
    if HasAnimSetLoaded(name) then return true end
    local now = GetGameTimer()
    if not requested[name] or now - requested[name] >= 500 then
        requested[name] = now
        RequestAnimSet(name)
    end
    return false
end

local users = {}
local active = false
function DBA.setOverrideUser(owner, enabled)
    users[owner] = enabled or nil
    local needed = next(users) ~= nil
    if needed ~= active then
        OverridePedsUseDefaultDriveByClipset(needed)
        active = needed
    end
end

CreateThread(function()
    for _, set in pairs(Config.LeanLayouts[standardLayout]) do
        DBA.loadLeanClipset(set)
    end
end)

AddEventHandler('onResourceStop', function(name)
    if name ~= GetCurrentResourceName() then return end
    if active then OverridePedsUseDefaultDriveByClipset(false) end
    active = false
    users = {}
    for set in pairs(requested) do RemoveAnimSet(set) end
end)
