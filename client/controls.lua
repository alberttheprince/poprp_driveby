local command = 'passengerlean'
local description = 'Passenger window: lean out / tuck in'
DBA.leanControl = joaat('+' .. command) | 0x80000000

local function setupOxLib(toggle)
    if GetResourceState('ox_lib') ~= 'started' then error('Start ox_lib first.', 0) end
    local source = assert(LoadResourceFile('ox_lib', 'init.lua'), 'Missing ox_lib/init.lua')
    local init = assert(load(source, '@@ox_lib/init.lua', 't'))
    init()
    if cache.vehicle == nil or cache.seat == nil then error('Missing ox_lib vehicle cache.', 0) end
    if not Config.AutoLeanOnAim then
        lib.addKeybind({
            name = command,
            description = description,
            defaultMapper = 'keyboard',
            defaultKey = Config.LeanKey,
            onPressed = toggle,
        })
    end
    DBA.oxCache = cache
end

function DBA.registerControls(toggle)
    if Config.UseOxLib then
        local ok, reason = pcall(setupOxLib, toggle)
        if not ok then print(('[poprp_driveby] Using native controls. %s'):format(reason)) end
    end
    if Config.AutoLeanOnAim then return end
    RegisterCommand(command, toggle, false)
    if DBA.oxCache then return end
    RegisterCommand('+' .. command, toggle, false)
    RegisterCommand('-' .. command, function() end, false)
    RegisterKeyMapping('+' .. command, description, 'keyboard', Config.LeanKey)
end

function DBA.notify(message)
    if DBA.oxCache and pcall(lib.notify, {
        id = 'poprp_passengerlean',
        title = 'Passenger lean',
        description = message,
        type = 'info',
    }) then return end
    BeginTextCommandThefeedPost('STRING')
    AddTextComponentSubstringPlayerName(message)
    EndTextCommandThefeedPostTicker(false, false)
end

AddEventHandler('onClientResourceStop', function(resource)
    if resource == 'ox_lib' then DBA.oxCache = nil end
end)
