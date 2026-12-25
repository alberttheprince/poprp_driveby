local rightWindow = {
    inside = { left = 15.0, right = 90.0 },
    outside = { left = 100.0, right = 165.0 },
}
local leftWindow = {
    inside = { left = 90.0, right = 15.0 },
    outside = { left = 165.0, right = 100.0 },
}

Config = {
    AutoLeanOnAim = false,
    UseOxLib = false,
    LeanKey = 'LCONTROL',
    ShowHint = true,
    SeatArcs = { [0] = rightWindow, [1] = leftWindow, [2] = rightWindow },
}

Config.LeanOutsideArcs = {}
local function outsideArc(profile, minimum, maximum, leftWindowSeat)
    local arc = { left = -minimum, right = maximum }
    if leftWindowSeat then arc = { left = maximum, right = -minimum } end
    Config.LeanOutsideArcs['poprp@lean@' .. profile] = arc
end
outsideArc('low_ps', 0, 165)
outsideArc('tightlow_ps', 15, 120)
outsideArc('growlerc_ps', 15, 120)
outsideArc('growlerc_native_ps', 15, 120)
outsideArc('zentornoc_ps', 15, 120)
outsideArc('zentornoc_native_ps', 15, 120)
outsideArc('van_ps', 5, 165)
outsideArc('ranger_ps', 35, 145)
outsideArc('ranger_rds', 35, 125, true)
outsideArc('ranger_rps', 35, 130)
outsideArc('bison_rds', 15, 165, true)
outsideArc('bison_rps', 15, 165)
outsideArc('riot225_ps', 5, 165)
outsideArc('riot_ps', 0, 165)
outsideArc('truck_ps', 40, 115)

Config.LeanLayouts = {}
local function addLayouts(frontRight, rearLeft, rearRight, layouts)
    local seats = {}
    if frontRight then seats[0] = 'poprp@lean@' .. frontRight end
    if rearLeft then seats[1] = 'poprp@lean@' .. rearLeft end
    if rearRight then seats[2] = 'poprp@lean@' .. rearRight end
    for _, layout in ipairs(layouts) do
        Config.LeanLayouts[joaat(layout)] = seats
    end
end

addLayouts('std_ps', 'std_rds', 'std_rps', {
    'LAYOUT_STANDARD', 'LAYOUT_STANDARD_SENTINEL4', 'LAYOUT_STD_BALLER4', 'LAYOUT_STD_BALLER8',
    'LAYOUT_STD_BRIGHAM', 'LAYOUT_STD_CASTIGATOR', 'LAYOUT_STD_CINQUEMILA', 'LAYOUT_STD_DEITY',
    'LAYOUT_STD_DOMINATOR9', 'LAYOUT_STD_DRAUGUR', 'LAYOUT_STD_ESTRIDE', 'LAYOUT_STD_EXITFIXUP',
    'LAYOUT_STD_HABANERO', 'LAYOUT_STD_HIGHWINDOW', 'LAYOUT_STD_IMPALER5', 'LAYOUT_STD_ISSI3',
    'LAYOUT_STD_LOWRIDER', 'LAYOUT_STD_LOWRIDER2', 'LAYOUT_STD_LOWROOF', 'LAYOUT_STD_MERULA',
    'LAYOUT_STD_NEON', 'LAYOUT_STD_SENTINEL6', 'LAYOUT_STD_WARRENER', 'LAYOUT_STD_WINDSOR2',
    'LAYOUT_STD_XLS', 'PLEO_LAYOUT_STD_MERULA',
})

addLayouts(nil, 'std_rds', 'std_rps', {
    'LAYOUT_RANGER_SEMINOLE2', 'LAYOUT_STANDARD_BUFFALO4', 'LAYOUT_STD_ASTEROPE2', 'LAYOUT_STD_ASTRON',
    'LAYOUT_STD_ASTRON2', 'LAYOUT_STD_BRUISER', 'LAYOUT_STD_DYNASTY', 'LAYOUT_STD_GREENWOOD',
    'LAYOUT_STD_HUNTLEY', 'LAYOUT_STD_ISSI8', 'LAYOUT_STD_KURUMA2', 'LAYOUT_STD_POLBUFFALO6',
    'LAYOUT_STD_POLIMPALER6', 'LAYOUT_STD_POLTERMINUS', 'LAYOUT_STD_RHINEHART', 'LAYOUT_STD_SENTINEL5',
    'LAYOUT_STD_STRETCH', 'LAYOUT_STD_TERMINUS',
})

addLayouts('low_ps', nil, nil, {
    'LAYOUT_LOW', 'LAYOUT_LOW_BANSHEE3', 'LAYOUT_LOW_BFINJECTION', 'LAYOUT_LOW_BLADE', 'LAYOUT_LOW_DELUXO',
    'LAYOUT_LOW_DUNE', 'LAYOUT_LOW_EUROSX32', 'LAYOUT_LOW_FURORE', 'LAYOUT_LOW_PEYOTE3',
    'LAYOUT_LOW_SENTINEL2', 'LAYOUT_LOW_TAMPA3',
})

addLayouts('low_ps', 'std_rds', 'std_rps', {
    'LAYOUT_STD_STRATUM',
})

addLayouts('ranger_ps', nil, nil, {
    'LAYOUT_RANGER_CARACARA2', 'LAYOUT_RANGER_REBLA',
})

addLayouts('ranger_ps', 'ranger_rds', 'ranger_rps', {
    'LAYOUT_PCXL_8SIDE', 'LAYOUT_RANGER', 'LAYOUT_RANGER_JUBILEE', 'LAYOUT_RANGER_SANDKING',
    'LAYOUT_RANGER_SWAT', 'LAYOUT_STD_ALEUTIAN', 'LAYOUT_STD_GRANGER2', 'LAYOUT_STD_PATRIOT3',
})

addLayouts('ranger_ps', 'std_rds', 'std_rps', {
    'LAYOUT_RANGER_TOROS', 'LAYOUT_STD_DORADO',
})

addLayouts('riot225_ps', nil, nil, {
    'LAYOUT_VAN_ARMORED', 'LAYOUT_VAN_BRUTUS', 'LAYOUT_VAN_MENACER', 'LAYOUT_VAN_MULE', 'LAYOUT_VAN_MULE4',
    'LAYOUT_VAN_MULE5', 'LAYOUT_VAN_TRASH',
})

addLayouts('riot_ps', nil, nil, {
    'LAYOUT_RANGER_RIATA', 'LAYOUT_RIOT_VAN', 'LAYOUT_SLAMTRUCK', 'LAYOUT_SQUADDIE',
    'LAYOUT_TRUCK_HAULER2', 'LAYOUT_TRUCK_MONSTER3', 'LAYOUT_VAN_APOCOLYPSE', 'LAYOUT_VAN_BOXVILLE',
    'LAYOUT_VAN_FREECRAWLER', 'LAYOUT_VAN_HALFTRACK', 'LAYOUT_VAN_JOURNEY', 'LAYOUT_VAN_JOURNEY2',
    'LAYOUT_VAN_VIVANITE', 'LAYOUT_VAN_YOUGA3', 'LAYOUT_VAN_YOUGA4',
})

addLayouts('riot_ps', 'ranger_rds', nil, {
    'LAYOUT_FIRETRUCK',
})

addLayouts('riot_ps', 'ranger_rds', 'ranger_rps', {
    'LAYOUT_RANGER_PATRIOT2',
})

addLayouts('riot_ps', 'std_rds', 'std_rps', {
    'LAYOUT_4X4', 'LAYOUT_4X4_DUBSTA', 'LAYOUT_STD_WARDEN', 'PLEO_LAYOUT_STD_WARDEN',
})

addLayouts('std_ps', nil, nil, {
    'LAYOUT_POPRP_MINICHINO', 'LAYOUT_STANDARD_SULTAN3', 'LAYOUT_STD_BARRAGE', 'LAYOUT_STD_BASIC',
    'LAYOUT_STD_BOOR', 'LAYOUT_STD_BRAWLER', 'LAYOUT_STD_CHINO', 'LAYOUT_STD_COUREUR',
    'LAYOUT_STD_DEVIANT', 'LAYOUT_STD_DEVIANT4', 'LAYOUT_STD_DOMINATOR10', 'LAYOUT_STD_DRAFTER',
    'LAYOUT_STD_DRIFTJESTER3', 'LAYOUT_STD_ENVISAGE', 'LAYOUT_STD_HOTRING', 'LAYOUT_STD_ISSI4',
    'LAYOUT_STD_L35', 'LAYOUT_STD_LIMOTURRET', 'LAYOUT_STD_LOWRIDER_CHINO', 'LAYOUT_STD_OMNIS',
    'LAYOUT_STD_OUTLAW', 'LAYOUT_STD_PARAGON', 'LAYOUT_STD_POLGAUNTLET', 'LAYOUT_STD_RATEL',
    'LAYOUT_STD_TAHOMA', 'LAYOUT_STD_TECHNICAL', 'LAYOUT_STD_TROPHY', 'LAYOUT_STD_YOSEMITE3',
    'LAYOUT_STD_ZION3',
})

addLayouts('std_ps', 'bison_rds', 'bison_rps', {
    'LAYOUT_BISON', 'PLEO_BISON_4SEAT',
})

addLayouts('std_ps', 'ranger_rds', 'ranger_rps', {
    'LAYOUT_STD_I-WAGEN',
})

addLayouts('tightlow_ps', nil, nil, {
    'LAYOUT_LOW_AUTARCH', 'LAYOUT_LOW_CALICO', 'LAYOUT_LOW_CARTUCCIA', 'LAYOUT_LOW_CHEETAH',
    'LAYOUT_LOW_CORSITA', 'LAYOUT_LOW_DOMINATOR3', 'LAYOUT_LOW_DUKES2', 'LAYOUT_LOW_ENTITY3',
    'LAYOUT_LOW_ENTITYXF', 'LAYOUT_LOW_FELTZER3', 'LAYOUT_LOW_FMJ2', 'LAYOUT_LOW_FURIA',
    'LAYOUT_LOW_GT750', 'LAYOUT_LOW_HORUS', 'LAYOUT_LOW_IGNUS', 'LAYOUT_LOW_IGNUS2', 'LAYOUT_LOW_INFERNUS',
    'LAYOUT_LOW_INFERNUS2', 'LAYOUT_LOW_ISSI7', 'LAYOUT_LOW_ITALIGTO', 'LAYOUT_LOW_ITALIRSX',
    'LAYOUT_LOW_KRIEGER', 'LAYOUT_LOW_LE7B', 'LAYOUT_LOW_LOWRIDER', 'LAYOUT_LOW_LOWRIDER2',
    'LAYOUT_LOW_LOWRIDER2_FACTION3', 'LAYOUT_LOW_LOWRIDER_FACTION', 'LAYOUT_LOW_LRCGT', 'LAYOUT_LOW_LUIVA',
    'LAYOUT_LOW_MICHELLI', 'LAYOUT_LOW_NEO', 'LAYOUT_LOW_OSIRIS', 'LAYOUT_LOW_PEYOTE2',
    'LAYOUT_LOW_PIPISTRELLO', 'LAYOUT_LOW_PROTO', 'LAYOUT_LOW_RESTRICTED',
    'LAYOUT_LOW_RESTRICTED_DOMINATOR8', 'LAYOUT_LOW_RESTRICTED_EMERUS', 'LAYOUT_LOW_RESTRICTED_EUROS',
    'LAYOUT_LOW_RESTRICTED_GAUNTLET3', 'LAYOUT_LOW_RESTRICTED_LOCUST', 'LAYOUT_LOW_RESTRICTED_POSTLUDE',
    'LAYOUT_LOW_RESTRICTED_RT3000', 'LAYOUT_LOW_RESTRICTED_SCHLAGEN', 'LAYOUT_LOW_RESTRICTED_SCRAMJET',
    'LAYOUT_LOW_RESTRICTED_SWINGER', 'LAYOUT_LOW_RESTRICTED_TENF2', 'LAYOUT_LOW_RUINER2',
    'LAYOUT_LOW_RUSTON', 'LAYOUT_LOW_SC1', 'LAYOUT_LOW_SUZUME', 'LAYOUT_LOW_TAIPAN', 'LAYOUT_LOW_TEZERACT',
    'LAYOUT_LOW_TIGON', 'LAYOUT_LOW_TORERO', 'LAYOUT_LOW_TORERO2', 'LAYOUT_LOW_TURISMOR',
    'LAYOUT_LOW_VELENOGT', 'LAYOUT_LOW_VERLIERER', 'LAYOUT_LOW_VISIONE', 'LAYOUT_LOW_WEEVIL2',
    'LAYOUT_LOW_XTREME', 'LAYOUT_LOW_ZENO', 'LAYOUT_LOW_ZR350',
})

addLayouts('truck_ps', nil, nil, {
    'LAYOUT_TRUCK', 'LAYOUT_TRUCK_BARRACKS', 'LAYOUT_TRUCK_BIFF', 'LAYOUT_TRUCK_BRICKADE',
    'LAYOUT_TRUCK_FLATBED2', 'LAYOUT_TRUCK_MARSHALL', 'LAYOUT_TRUCK_MIXER', 'LAYOUT_TRUCK_MONSTER',
    'LAYOUT_TRUCK_PHANTOMBULL', 'LAYOUT_TRUCK_POUNDER2', 'LAYOUT_TRUCK_TERBYTE', 'LAYOUT_TRUCK_TOW',
    'LAYOUT_TRUCK_WASTELANDER',
})

addLayouts('truck_ps', 'ranger_rds', 'ranger_rps', {
    'LAYOUT_TRUCK_GUARDIAN',
})

addLayouts('van_ps', nil, nil, {
    'LAYOUT_TOURBUS', 'LAYOUT_VAN', 'LAYOUT_VAN_CADDY', 'LAYOUT_VAN_CADDY3', 'LAYOUT_VAN_POLICET3',
    'LAYOUT_VAN_PONY', 'LAYOUT_VAN_RUMPO3', 'LAYOUT_VAN_SLAMVAN', 'LAYOUT_VAN_YOUGA2',
    'SAMS_LAYOUT_VAN_AMBVAN', 'SAMS_LAYOUT_VAN_SANDBULANCE', 'SAMS_LAYOUT_VAN_V450',
})

addLayouts('van_ps', 'ranger_rds', 'ranger_rps', {
    'LAYOUT_VAN_NIGHTSHARK',
})

Config.StockPassengerLeans = {}
local function addStockSeats(layout, height, frontRight, rearLeft, rearRight, models)
    local seats = { layout = joaat(layout), height = height }
    if frontRight then seats[0] = 'poprp@lean@' .. frontRight end
    if rearLeft then seats[1] = 'poprp@lean@' .. rearLeft end
    if rearRight then seats[2] = 'poprp@lean@' .. rearRight end
    for _, model in ipairs(models) do
        local hash = joaat(model)
        local layouts = Config.StockPassengerLeans[hash] or {}
        layouts[seats.layout] = seats
        Config.StockPassengerLeans[hash] = layouts
    end
end

addStockSeats('LAYOUT_LOW_RESTRICTED', 0, 'growlerc_native_ps', nil, nil, { 'growlerc' })
addStockSeats('LAYOUT_LOW_INFERNUS', 0, 'zentornoc_native_ps', nil, nil, { 'zentornoc' })
addStockSeats('LAYOUT_POPRP_GROWLERC', 0, 'growlerc_native_ps', nil, nil, { 'growlerc' })
addStockSeats('LAYOUT_POPRP_ZENTORNOC', 0, 'zentornoc_native_ps', nil, nil, { 'zentornoc' })

addStockSeats('LAYOUT_POPRP_GROWLERC_RH', 0, 'growlerc_ps', nil, nil, { 'growlerc' })
addStockSeats('LAYOUT_POPRP_ZENTORNOC_RH', 0, 'zentornoc_ps', nil, nil, { 'zentornoc' })

addStockSeats('LAYOUT_FIRETRUCK', 0, nil, nil, 'firetruck_rps', {
    'firetruk',
})

addStockSeats('LAYOUT_LOW_FURIA', 192, 'tightlow_restricted_ps', nil, nil, {
    'furia',
})

addStockSeats('LAYOUT_LOW_IGNUS', 192, 'tightlow_restricted_ps', nil, nil, {
    'ignus', 'polignus',
})

addStockSeats('LAYOUT_LOW_RESTRICTED', 166, 'tightlow_restricted_ps', nil, nil, {
    'hermes',
})

addStockSeats('LAYOUT_LOW_TIGON', 192, 'tightlow_restricted_ps', nil, nil, {
    'tigon',
})

addStockSeats('LAYOUT_LOW_TORERO2', 192, 'tightlow_restricted_ps', nil, nil, {
    'torero2',
})

addStockSeats('LAYOUT_RANGER', 89, 'vantight_ps', 'ranger_restricted_rds', 'ranger_restricted_rps', {
    'patriot',
})

addStockSeats('LAYOUT_RANGER_CARACARA', 0, 'van_ps', 'riot_rds', 'riot_rps', {
    'caracara',
})

addStockSeats('LAYOUT_RANGER_CARACARA2', 0, nil, 'caracara2_rds', 'caracara2_rps', {
    'caracara2', 'polcaracara',
})

addStockSeats('LAYOUT_RANGER_EVERON', 0, 'everon_ps', 'everon_rds', 'everon_rps', {
    'everon',
})

addStockSeats('LAYOUT_RANGER_NOVAK', 0, 'vantight_ps', 'riot_rds', 'riot_rps', {
    'novak',
})

addStockSeats('LAYOUT_RANGER_REBLA', 0, nil, 'rebla_rds', 'rebla_rps', {
    'rebla',
})

addStockSeats('LAYOUT_RANGER_SEMINOLE2', 0, 'seminole2_ps', nil, nil, {
    'seminole2',
})

addStockSeats('LAYOUT_STANDARD_BUFFALO4', 0, 'astron_ps', nil, nil, {
    'buffalo4',
})

addStockSeats('LAYOUT_STD_ARENA_1HONLY', 0, 'dominator4_ps', nil, nil, {
    'dominator4', 'dominator5', 'dominator6', 'impaler2', 'impaler3', 'impaler4',
})

addStockSeats('LAYOUT_STD_ASTEROPE2', 0, 'astron2_ps', nil, nil, {
    'asterope2',
})

addStockSeats('LAYOUT_STD_ASTRON', 0, 'astron_ps', nil, nil, {
    'astron',
})

addStockSeats('LAYOUT_STD_BLISTA2', 0, 'ztype_ps', nil, nil, {
    'blista2', 'blista3',
})

addStockSeats('LAYOUT_STD_BRIOSO', 0, 'ztype_ps', nil, nil, {
    'brioso',
})

addStockSeats('LAYOUT_STD_BRUISER', 0, 'dominator4_ps', nil, nil, {
    'bruiser', 'bruiser2', 'bruiser3',
})

addStockSeats('LAYOUT_STD_CLIQUE', 0, 'ztype_ps', nil, nil, {
    'clique',
})

addStockSeats('LAYOUT_STD_CYPHER', 0, 'ztype_ps', nil, nil, {
    'cypher', 'driftcypher',
})

addStockSeats('LAYOUT_STD_DYNASTY', 0, 'ztype_ps', nil, nil, {
    'jugular',
})

addStockSeats('LAYOUT_STD_DYNASTY', 166, 'ztype_restricted_ps', 'dynasty_rds', 'dynasty_rps', {
    'dynasty',
})

addStockSeats('LAYOUT_STD_EVERON3', 0, 'astron_ps', nil, nil, {
    'everon3',
})

addStockSeats('LAYOUT_STD_FIREBOLT', 0, 'astron2_ps', nil, nil, {
    'firebolt',
})

addStockSeats('LAYOUT_STD_GREENWOOD', 0, 'greenwood_ps', nil, nil, {
    'greenwood', 'impaler6', 'polgreenwood',
})

addStockSeats('LAYOUT_STD_HUNTLEY', 0, 'ztype_ps', nil, nil, {
    'huntley',
})

addStockSeats('LAYOUT_STD_HUSTLER', 89, 'vantight225_ps', nil, nil, {
    'hustler',
})

addStockSeats('LAYOUT_STD_ISSI8', 0, 'astron_ps', nil, nil, {
    'issi8',
})

addStockSeats('LAYOUT_STD_LIMOTURRET', 0, nil, 'limo2_rds', 'limo2_rps', {
    'limo2',
})

addStockSeats('LAYOUT_STD_LOWRIDER2_SIDEDOOR', 0, 'ztype_ps', 'sliding_rds', 'sliding_rps', {
    'minivan2',
})

addStockSeats('LAYOUT_STD_LOWRIDER2_SLAMVAN', 0, 'ztype_ps', nil, nil, {
    'driftyosemite', 'slamvan3', 'yosemite', 'yosemite2',
})

addStockSeats('LAYOUT_STD_LOWRIDER_SIDEDOOR', 0, 'ztype_ps', 'sliding_rds', 'sliding_rps', {
    'moonbeam', 'moonbeam2',
})

addStockSeats('LAYOUT_STD_PANTO', 0, 'panto_ps', nil, nil, {
    'panto',
})

addStockSeats('LAYOUT_STD_POLBUFFALO6', 0, 'astron_ps', nil, nil, {
    'polbuffalo6',
})

addStockSeats('LAYOUT_STD_POLIMPALER6', 0, 'greenwood_ps', nil, nil, {
    'polimpaler6',
})

addStockSeats('LAYOUT_STD_POLTERMINUS', 0, 'astron2_ps', nil, nil, {
    'polterminus',
})

addStockSeats('LAYOUT_STD_RHINEHART', 0, 'astron_ps', nil, nil, {
    'rhinehart',
})

addStockSeats('LAYOUT_STD_RIPLEY', 0, 'ztype_ps', nil, nil, {
    'ratloader', 'ratloader2', 'ripley', 'slamvan', 'towtruck2',
})

addStockSeats('LAYOUT_STD_SENTINEL5', 0, 'sentinel5_ps', nil, nil, {
    'sentinel5',
})

addStockSeats('LAYOUT_STD_SLAMVAN4', 0, 'dominator4_ps', nil, nil, {
    'slamvan5',
})

addStockSeats('LAYOUT_STD_STRETCH', 0, 'ztype_ps', nil, nil, {
    'stretch',
})

addStockSeats('LAYOUT_STD_TAMPA4', 0, 'greenwood_ps', nil, nil, {
    'tampa4',
})

addStockSeats('LAYOUT_STD_TECHNICAL3', 0, 'ztype_ps', nil, nil, {
    'technical3',
})

addStockSeats('LAYOUT_STD_TERMINUS', 0, 'astron2_ps', nil, nil, {
    'terminus',
})

addStockSeats('LAYOUT_STD_WARRENER2', 0, 'ztype_ps', nil, nil, {
    'warrener2',
})

addStockSeats('LAYOUT_STD_WEEVIL', 0, 'weevil_ps', nil, nil, {
    'weevil',
})

addStockSeats('LAYOUT_STD_ZTYPE', 0, 'ztype_ps', nil, nil, {
    'ztype',
})

addStockSeats('LAYOUT_TRUCK_MONSTER3', 89, 'vantight_ps', nil, nil, {
    'monster3', 'monster4', 'monster5',
})

addStockSeats('LAYOUT_TRUCK_VETIR', 0, 'vetir_ps', nil, nil, {
    'vetir',
})

addStockSeats('LAYOUT_VAN_ARMORED', 0, nil, 'riot_rds', 'riot225_rps', {
    'insurgent', 'insurgent2', 'insurgent3',
})

addStockSeats('LAYOUT_VAN_FRANKEN', 0, 'franken_ps', nil, nil, {
    'btype2',
})

addStockSeats('LAYOUT_VAN_FREECRAWLER', 0, nil, 'franken_rds', 'franken_rps', {
    'freecrawler',
})

addStockSeats('LAYOUT_VAN_KEITORA', 0, 'vantight_ps', nil, nil, {
    'driftkeitora', 'keitora',
})

addStockSeats('LAYOUT_VAN_MENACER', 0, nil, 'menacer_rds', 'menacer_rps', {
    'menacer',
})

addStockSeats('LAYOUT_VAN_RIOT2', 0, nil, 'riot2_rds', 'riot2_rps', {
    'riot2',
})

addStockSeats('LAYOUT_VAN_ROOSEVELT', 0, 'roosevelt_ps', 'roosevelt_rds', 'roosevelt_rps', {
    'btype',
})

addStockSeats('LAYOUT_VAN_ROOSEVELT2', 0, 'franken_ps', 'franken_rds', 'franken_rps', {
    'btype3',
})

addStockSeats('LAYOUT_VAN_SPEEDO4', 0, 'vantight_ps', nil, nil, {
    'speedo4', 'speedo5',
})

addStockSeats('LAYOUT_VAN_VIVANITE', 0, nil, 'sliding_rds', 'sliding_rps', {
    'laufer', 'vivanite', 'vivanite2',
})

addStockSeats('LAYOUT_VAN_YOUGA4', 0, nil, 'sliding_rds', 'sliding_rps', {
    'surfer3',
})

Config.ModelOutsideArcs = {
    [joaat('asterope2')] = { layout = joaat('LAYOUT_STD_ASTEROPE2'), [0] = { left = 0, right = 142 } },
    [joaat('astron')] = { layout = joaat('LAYOUT_STD_ASTRON'), [0] = { left = 0, right = 144 } },
    [joaat('banshee')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -28, right = 165 } },
    [joaat('banshee2')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -28, right = 165 } },
    [joaat('blista2')] = { layout = joaat('LAYOUT_STD_BLISTA2'), [0] = { left = -36, right = 165 } },
    [joaat('blista3')] = { layout = joaat('LAYOUT_STD_BLISTA2'), [0] = { left = -36, right = 165 } },
    [joaat('brioso')] = { layout = joaat('LAYOUT_STD_BRIOSO'), [0] = { left = -3, right = 165 } },
    [joaat('bruiser')] = { layout = joaat('LAYOUT_STD_BRUISER'), [0] = { left = 0, right = 165 } },
    [joaat('bruiser2')] = { layout = joaat('LAYOUT_STD_BRUISER'), [0] = { left = 0, right = 165 } },
    [joaat('bruiser3')] = { layout = joaat('LAYOUT_STD_BRUISER'), [0] = { left = 0, right = 165 } },
    [joaat('btype')] = { layout = joaat('LAYOUT_VAN_ROOSEVELT'), [0] = { left = -1, right = 165 }, [1] = { left = 165, right = 0 }, [2] = { left = -2, right = 146 } },
    [joaat('btype2')] = { layout = joaat('LAYOUT_VAN_FRANKEN'), [0] = { left = 0, right = 163 } },
    [joaat('btype3')] = { layout = joaat('LAYOUT_VAN_ROOSEVELT2'), [0] = { left = -1, right = 165 }, [1] = { left = 165, right = 0 }, [2] = { left = -1, right = 165 } },
    [joaat('buccaneer2')] = { layout = joaat('LAYOUT_LOW_LOWRIDER'), [0] = { left = -85, right = 165 } },
    [joaat('buffalo4')] = { layout = joaat('LAYOUT_STANDARD_BUFFALO4'), [0] = { left = 0, right = 141 } },
    [joaat('caracara')] = { layout = joaat('LAYOUT_RANGER_CARACARA'), [0] = { left = -4, right = 165 }, [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('caracara2')] = { layout = joaat('LAYOUT_RANGER_CARACARA2'), [1] = { left = 141, right = 0 }, [2] = { left = 0, right = 142 } },
    [joaat('carbonizzare')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = 0, right = 165 } },
    [joaat('casco')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), [0] = { left = -20, right = 112 } },
    [joaat('cheetah')] = { layout = joaat('LAYOUT_LOW_CHEETAH'), [0] = { left = -28, right = 165 } },
    [joaat('chino')] = { layout = joaat('LAYOUT_STD_CHINO'), [0] = { left = -23, right = 64 } },
    [joaat('chino2')] = { layout = joaat('LAYOUT_STD_LOWRIDER_CHINO'), [0] = { left = -23, right = 64 } },
    [joaat('clique')] = { layout = joaat('LAYOUT_STD_CLIQUE'), [0] = { left = -29, right = 165 } },
    [joaat('cogcabrio')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = 0, right = 165 } },
    [joaat('comet7')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), [0] = { left = -15, right = 165 } },
    [joaat('coquette')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -29, right = 165 } },
    [joaat('coquette2')] = { layout = joaat('LAYOUT_STD_COQUETTE2'), [0] = { left = -24, right = 165 } },
    [joaat('coquette3')] = { layout = joaat('LAYOUT_STD_EXITFIXUP'), [0] = { left = -24, right = 155 } },
    [joaat('cypher')] = { layout = joaat('LAYOUT_STD_CYPHER'), [0] = { left = 0, right = 165 } },
    [joaat('dominator4')] = { layout = joaat('LAYOUT_STD_ARENA_1HONLY'), [0] = { left = -56, right = 127 } },
    [joaat('dominator5')] = { layout = joaat('LAYOUT_STD_ARENA_1HONLY'), [0] = { left = -29, right = 165 } },
    [joaat('dominator6')] = { layout = joaat('LAYOUT_STD_ARENA_1HONLY'), [0] = { left = -56, right = 127 } },
    [joaat('dominator9')] = { layout = joaat('LAYOUT_STD_DOMINATOR9'), [0] = { left = -13, right = 141 } },
    [joaat('driftcoquette')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -29, right = 165 } },
    [joaat('driftcypher')] = { layout = joaat('LAYOUT_STD_CYPHER'), [0] = { left = 0, right = 165 } },
    [joaat('driftdominator9')] = { layout = joaat('LAYOUT_STD_DOMINATOR9'), [0] = { left = -13, right = 141 } },
    [joaat('driftkeitora')] = { layout = joaat('LAYOUT_VAN_KEITORA'), [0] = { left = 0, right = 165 } },
    [joaat('driftrt3000')] = { layout = joaat('LAYOUT_LOW_RESTRICTED_RT3000'), [0] = { left = 0, right = 123 } },
    [joaat('driftyosemite')] = { layout = joaat('LAYOUT_STD_LOWRIDER2_SLAMVAN'), [0] = { left = 0, right = 165 } },
    [joaat('dynasty')] = { layout = joaat('LAYOUT_STD_DYNASTY'), [0] = { left = 0, right = 165 }, [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('everon')] = { layout = joaat('LAYOUT_RANGER_EVERON'), [0] = { left = -5, right = 165 }, [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('everon3')] = { layout = joaat('LAYOUT_STD_EVERON3'), [0] = { left = 0, right = 140 } },
    [joaat('faction')] = { layout = joaat('LAYOUT_LOW_LOWRIDER_FACTION'), [0] = { left = -14, right = 165 } },
    [joaat('felon2')] = { layout = joaat('LAYOUT_STD_EXITFIXUP'), [0] = { left = -4, right = 141 } },
    [joaat('firebolt')] = { layout = joaat('LAYOUT_STD_FIREBOLT'), [0] = { left = 0, right = 142 } },
    [joaat('firetruk')] = { layout = joaat('LAYOUT_FIRETRUCK'), [2] = { left = 0, right = 165 } },
    [joaat('freecrawler')] = { layout = joaat('LAYOUT_VAN_FREECRAWLER'), [1] = { left = 132, right = 0 }, [2] = { left = 0, right = 129 } },
    [joaat('furia')] = { layout = joaat('LAYOUT_LOW_FURIA'), [0] = { left = -25, right = 165 } },
    [joaat('greenwood')] = { layout = joaat('LAYOUT_STD_GREENWOOD'), [0] = { left = 0, right = 142 } },
    [joaat('hermes')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), [0] = { left = -76, right = 165 } },
    [joaat('huntley')] = { layout = joaat('LAYOUT_STD_HUNTLEY'), [0] = { left = -54, right = 165 } },
    [joaat('hustler')] = { layout = joaat('LAYOUT_STD_HUSTLER'), [0] = { left = -3, right = 165 } },
    [joaat('ignus')] = { layout = joaat('LAYOUT_LOW_IGNUS'), [0] = { left = -23, right = 165 } },
    [joaat('impaler2')] = { layout = joaat('LAYOUT_STD_ARENA_1HONLY'), [0] = { left = -64, right = 150 } },
    [joaat('impaler3')] = { layout = joaat('LAYOUT_STD_ARENA_1HONLY'), [0] = { left = -14, right = 165 } },
    [joaat('impaler4')] = { layout = joaat('LAYOUT_STD_ARENA_1HONLY'), [0] = { left = -64, right = 150 } },
    [joaat('impaler6')] = { layout = joaat('LAYOUT_STD_GREENWOOD'), [0] = { left = 0, right = 141 } },
    [joaat('insurgent')] = { layout = joaat('LAYOUT_VAN_ARMORED'), [1] = { left = 165, right = -3 }, [2] = { left = -4, right = 165 } },
    [joaat('insurgent2')] = { layout = joaat('LAYOUT_VAN_ARMORED'), [1] = { left = 165, right = -3 }, [2] = { left = -4, right = 165 } },
    [joaat('insurgent3')] = { layout = joaat('LAYOUT_VAN_ARMORED'), [1] = { left = 165, right = -3 }, [2] = { left = -4, right = 165 } },
    [joaat('issi2')] = { layout = joaat('LAYOUT_STANDARD'), [0] = { left = 0, right = 147 } },
    [joaat('issi8')] = { layout = joaat('LAYOUT_STD_ISSI8'), [0] = { left = -2, right = 144 } },
    [joaat('jugular')] = { layout = joaat('LAYOUT_STD_DYNASTY'), [0] = { left = -10, right = 165 } },
    [joaat('keitora')] = { layout = joaat('LAYOUT_VAN_KEITORA'), [0] = { left = 0, right = 165 } },
    [joaat('laufer')] = { layout = joaat('LAYOUT_VAN_VIVANITE'), [1] = { left = 165, right = -15 }, [2] = { left = -17, right = 165 } },
    [joaat('limo2')] = { layout = joaat('LAYOUT_STD_LIMOTURRET'), [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('mamba')] = { layout = joaat('LAYOUT_LOW_VERLIERER'), [0] = { left = 0, right = 103 } },
    [joaat('manana')] = { layout = joaat('LAYOUT_STANDARD'), [0] = { left = -7, right = 140 } },
    [joaat('manana2')] = { layout = joaat('LAYOUT_STD_EXITFIXUP'), [0] = { left = -7, right = 140 } },
    [joaat('menacer')] = { layout = joaat('LAYOUT_VAN_MENACER'), [1] = { left = 165, right = -75 }, [2] = { left = -76, right = 165 } },
    [joaat('minivan')] = { layout = joaat('LAYOUT_STD_HIGHWINDOW'), [0] = { left = -3, right = 140 }, [1] = { left = 165, right = -13 }, [2] = { left = -14, right = 165 } },
    [joaat('minivan2')] = { layout = joaat('LAYOUT_STD_LOWRIDER2_SIDEDOOR'), [0] = { left = 0, right = 165 }, [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('monster3')] = { layout = joaat('LAYOUT_TRUCK_MONSTER3'), [0] = { left = -6, right = 165 } },
    [joaat('monster4')] = { layout = joaat('LAYOUT_TRUCK_MONSTER3'), [0] = { left = -6, right = 156 } },
    [joaat('monster5')] = { layout = joaat('LAYOUT_TRUCK_MONSTER3'), [0] = { left = -6, right = 165 } },
    [joaat('moonbeam')] = { layout = joaat('LAYOUT_STD_LOWRIDER_SIDEDOOR'), [0] = { left = -26, right = 165 }, [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('moonbeam2')] = { layout = joaat('LAYOUT_STD_LOWRIDER_SIDEDOOR'), [0] = { left = -26, right = 165 }, [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('ninef2')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -1, right = 165 } },
    [joaat('novak')] = { layout = joaat('LAYOUT_RANGER_NOVAK'), [0] = { left = 0, right = 165 }, [1] = { left = 165, right = -39 }, [2] = { left = 0, right = 165 } },
    [joaat('panto')] = { layout = joaat('LAYOUT_STD_PANTO'), [0] = { left = 0, right = 165 } },
    [joaat('patriot')] = { layout = joaat('LAYOUT_RANGER'), [0] = { left = -11, right = 165 }, [1] = { left = 165, right = -14 }, [2] = { left = -15, right = 165 } },
    [joaat('peyote')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -97, right = 165 } },
    [joaat('peyote2')] = { layout = joaat('LAYOUT_LOW_PEYOTE2'), [0] = { left = -93, right = 165 } },
    [joaat('peyote3')] = { layout = joaat('LAYOUT_LOW_PEYOTE3'), [0] = { left = -97, right = 165 } },
    [joaat('phoenix')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -26, right = 165 } },
    [joaat('polbuffalo6')] = { layout = joaat('LAYOUT_STD_POLBUFFALO6'), [0] = { left = 0, right = 141 } },
    [joaat('polcaracara')] = { layout = joaat('LAYOUT_RANGER_CARACARA2'), [1] = { left = 141, right = 0 }, [2] = { left = 0, right = 142 } },
    [joaat('polgreenwood')] = { layout = joaat('LAYOUT_STD_GREENWOOD'), [0] = { left = 0, right = 142 } },
    [joaat('polignus')] = { layout = joaat('LAYOUT_LOW_IGNUS'), [0] = { left = -23, right = 165 } },
    [joaat('polimpaler6')] = { layout = joaat('LAYOUT_STD_POLIMPALER6'), [0] = { left = 0, right = 141 } },
    [joaat('polterminus')] = { layout = joaat('LAYOUT_STD_POLTERMINUS'), [0] = { left = 0, right = 143 } },
    [joaat('rapidgt2')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = 0, right = 165 } },
    [joaat('ratloader')] = { layout = joaat('LAYOUT_STD_RIPLEY'), [0] = { left = -5, right = 165 } },
    [joaat('ratloader2')] = { layout = joaat('LAYOUT_STD_RIPLEY'), [0] = { left = -30, right = 165 } },
    [joaat('rebla')] = { layout = joaat('LAYOUT_RANGER_REBLA'), [1] = { left = 165, right = -15 }, [2] = { left = -17, right = 165 } },
    [joaat('rentalbus')] = { layout = joaat('LAYOUT_TOURBUS'), [0] = { left = -13, right = 164 } },
    [joaat('rhinehart')] = { layout = joaat('LAYOUT_STD_RHINEHART'), [0] = { left = 0, right = 143 } },
    [joaat('riot2')] = { layout = joaat('LAYOUT_VAN_RIOT2'), [1] = { left = 121, right = -60 }, [2] = { left = -60, right = 121 } },
    [joaat('ripley')] = { layout = joaat('LAYOUT_STD_RIPLEY'), [0] = { left = -13, right = 165 } },
    [joaat('rt3000')] = { layout = joaat('LAYOUT_LOW_RESTRICTED_RT3000'), [0] = { left = 0, right = 123 } },
    [joaat('ruiner')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), [0] = { left = -30, right = 165 } },
    [joaat('ruiner2')] = { layout = joaat('LAYOUT_LOW_RUINER2'), [0] = { left = -15, right = 165 } },
    [joaat('ruiner4')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), [0] = { left = -13, right = 165 } },
    [joaat('seminole2')] = { layout = joaat('LAYOUT_RANGER_SEMINOLE2'), [0] = { left = 0, right = 165 } },
    [joaat('sentinel2')] = { layout = joaat('LAYOUT_LOW_SENTINEL2'), [0] = { left = -18, right = 165 } },
    [joaat('slamvan')] = { layout = joaat('LAYOUT_STD_RIPLEY'), [0] = { left = -28, right = 165 } },
    [joaat('slamvan3')] = { layout = joaat('LAYOUT_STD_LOWRIDER2_SLAMVAN'), [0] = { left = -20, right = 165 } },
    [joaat('slamvan5')] = { layout = joaat('LAYOUT_STD_SLAMVAN4'), [0] = { left = -9, right = 165 } },
    [joaat('speedo4')] = { layout = joaat('LAYOUT_VAN_SPEEDO4'), [0] = { left = -4, right = 165 } },
    [joaat('speedo5')] = { layout = joaat('LAYOUT_VAN_SPEEDO4'), [0] = { left = -4, right = 165 } },
    [joaat('stalion')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -29, right = 165 } },
    [joaat('stalion2')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -29, right = 165 } },
    [joaat('stinger')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), [0] = { left = -1, right = 165 } },
    [joaat('stretch')] = { layout = joaat('LAYOUT_STD_STRETCH'), [0] = { left = -26, right = 165 } },
    [joaat('surano')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -46, right = 165 } },
    [joaat('surfer3')] = { layout = joaat('LAYOUT_VAN_YOUGA4'), [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('tampa4')] = { layout = joaat('LAYOUT_STD_TAMPA4'), [0] = { left = 0, right = 141 } },
    [joaat('technical3')] = { layout = joaat('LAYOUT_STD_TECHNICAL3'), [0] = { left = -23, right = 165 } },
    [joaat('terminus')] = { layout = joaat('LAYOUT_STD_TERMINUS'), [0] = { left = 0, right = 143 } },
    [joaat('tigon')] = { layout = joaat('LAYOUT_LOW_TIGON'), [0] = { left = -41, right = 165 } },
    [joaat('torero2')] = { layout = joaat('LAYOUT_LOW_TORERO2'), [0] = { left = -26, right = 165 } },
    [joaat('tornado2')] = { layout = joaat('LAYOUT_STANDARD'), [0] = { left = 0, right = 141 } },
    [joaat('tornado5')] = { layout = joaat('LAYOUT_STD_LOWRIDER2'), [0] = { left = 0, right = 141 } },
    [joaat('towtruck2')] = { layout = joaat('LAYOUT_STD_RIPLEY'), [0] = { left = -32, right = 165 } },
    [joaat('vetir')] = { layout = joaat('LAYOUT_TRUCK_VETIR'), [0] = { left = -6, right = 165 } },
    [joaat('vigero3')] = { layout = joaat('LAYOUT_STD_DOMINATOR9'), [0] = { left = -3, right = 142 } },
    [joaat('vivanite')] = { layout = joaat('LAYOUT_VAN_VIVANITE'), [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('vivanite2')] = { layout = joaat('LAYOUT_VAN_VIVANITE'), [1] = { left = 165, right = 0 }, [2] = { left = 0, right = 165 } },
    [joaat('voltic')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), [0] = { left = -31, right = 165 } },
    [joaat('warrener2')] = { layout = joaat('LAYOUT_STD_WARRENER2'), [0] = { left = 0, right = 165 } },
    [joaat('weevil')] = { layout = joaat('LAYOUT_STD_WEEVIL'), [0] = { left = 0, right = 165 } },
    [joaat('windsor2')] = { layout = joaat('LAYOUT_STD_WINDSOR2'), [0] = { left = -25, right = 140 }, [1] = { left = 165, right = 0 }, [2] = { left = -1, right = 165 } },
    [joaat('yosemite')] = { layout = joaat('LAYOUT_STD_LOWRIDER2_SLAMVAN'), [0] = { left = 0, right = 165 } },
    [joaat('yosemite2')] = { layout = joaat('LAYOUT_STD_LOWRIDER2_SLAMVAN'), [0] = { left = 0, right = 165 } },
    [joaat('zion2')] = { layout = joaat('LAYOUT_LOW'), [0] = { left = -37, right = 165 } },
    [joaat('ztype')] = { layout = joaat('LAYOUT_STD_ZTYPE'), [0] = { left = -80, right = 165 } },
}

Config.StockRoofSeats = {
    [joaat('banshee')] = { layout = joaat('LAYOUT_LOW'), roof = 'extra', parts = { [0] = { 2 } }, blockedMods = { 7 }, [0] = 'poprp@lean@low_ps' },
    [joaat('banshee2')] = { layout = joaat('LAYOUT_LOW'), roof = 'extra', parts = { [0] = { 2 } }, [0] = 'poprp@lean@low_ps' },
    [joaat('buccaneer2')] = { layout = joaat('LAYOUT_LOW_LOWRIDER'), roof = 'extra', parts = { [0] = { 2, 3, 4 } }, [0] = 'poprp@lean@tightlow_ps' },
    [joaat('carbonizzare')] = { layout = joaat('LAYOUT_LOW'), roof = 'folding', [0] = 'poprp@lean@low_ps' },
    [joaat('casco')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), roof = 'extra', parts = { [0] = { 2 } }, [0] = 'poprp@lean@tightlow_ps' },
    [joaat('cheetah')] = { layout = joaat('LAYOUT_LOW_CHEETAH'), roof = 'fixed', [0] = 'poprp@lean@tightlow_ps' },
    [joaat('chino')] = { layout = joaat('LAYOUT_STD_CHINO'), roof = 'extra', parts = { [0] = { 2, 3 } }, [0] = 'poprp@lean@std_ps' },
    [joaat('chino2')] = { layout = joaat('LAYOUT_STD_LOWRIDER_CHINO'), roof = 'extra', parts = { [0] = { 2, 3 } }, [0] = 'poprp@lean@std_ps' },
    [joaat('cogcabrio')] = { layout = joaat('LAYOUT_LOW'), roof = 'folding', [0] = 'poprp@lean@low_ps' },
    [joaat('comet7')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), roof = 'folding', [0] = 'poprp@lean@tightlow_ps' },
    [joaat('coquette')] = { layout = joaat('LAYOUT_LOW'), roof = 'extra', parts = { [0] = { 2 } }, blockedMods = { 10 }, [0] = 'poprp@lean@low_ps' },
    [joaat('coquette2')] = { layout = joaat('LAYOUT_STD_COQUETTE2'), roof = 'extra', parts = { [0] = { 2 } }, [0] = 'poprp@lean@ztype_ps' },
    [joaat('coquette3')] = { layout = joaat('LAYOUT_STD_EXITFIXUP'), roof = 'extra', parts = { [0] = { 2 } }, [0] = 'poprp@lean@std_ps' },
    [joaat('dominator9')] = { layout = joaat('LAYOUT_STD_DOMINATOR9'), roof = 'folding', [0] = 'poprp@lean@std_ps' },
    [joaat('driftcoquette')] = { layout = joaat('LAYOUT_LOW'), roof = 'extra', parts = { [0] = { 2 } }, blockedMods = { 10 }, [0] = 'poprp@lean@low_ps' },
    [joaat('driftdominator9')] = { layout = joaat('LAYOUT_STD_DOMINATOR9'), roof = 'folding', [0] = 'poprp@lean@std_ps' },
    [joaat('driftrt3000')] = { layout = joaat('LAYOUT_LOW_RESTRICTED_RT3000'), roof = 'folding', [0] = 'poprp@lean@tightlow_ps' },
    [joaat('faction')] = { layout = joaat('LAYOUT_LOW_LOWRIDER_FACTION'), roof = 'extra', parts = { [0] = { 2, 3 } }, [0] = 'poprp@lean@tightlow_ps' },
    [joaat('felon2')] = { layout = joaat('LAYOUT_STD_EXITFIXUP'), roof = 'folding', [0] = 'poprp@lean@std_ps' },
    [joaat('issi2')] = { layout = joaat('LAYOUT_STANDARD'), roof = 'folding', [0] = 'poprp@lean@std_ps' },
    [joaat('mamba')] = { layout = joaat('LAYOUT_LOW_VERLIERER'), roof = 'extra', parts = { [0] = { 3 } }, [0] = 'poprp@lean@tightlow_ps' },
    [joaat('manana')] = { layout = joaat('LAYOUT_STANDARD'), roof = 'extra', parts = { [0] = { 2 } }, [0] = 'poprp@lean@std_ps' },
    [joaat('manana2')] = { layout = joaat('LAYOUT_STD_EXITFIXUP'), roof = 'extra', parts = { [0] = { 2, 3, 4 } }, [0] = 'poprp@lean@std_ps' },
    [joaat('minivan')] = { layout = joaat('LAYOUT_STD_HIGHWINDOW'), roof = 'fixed', [0] = 'poprp@lean@std_ps', [1] = 'poprp@lean@std_rds', [2] = 'poprp@lean@std_rps' },
    [joaat('ninef2')] = { layout = joaat('LAYOUT_LOW'), roof = 'folding', [0] = 'poprp@lean@low_ps' },
    [joaat('peyote')] = { layout = joaat('LAYOUT_LOW'), roof = 'extra', parts = { [0] = { 2 } }, [0] = 'poprp@lean@low_ps' },
    [joaat('peyote2')] = { layout = joaat('LAYOUT_LOW_PEYOTE2'), roof = 'extra', parts = { [0] = { 2, 3, 4 } }, [0] = 'poprp@lean@tightlow_ps' },
    [joaat('peyote3')] = { layout = joaat('LAYOUT_LOW_PEYOTE3'), roof = 'extra', parts = { [0] = { 2, 3, 4 } }, [0] = 'poprp@lean@low_ps' },
    [joaat('phoenix')] = { layout = joaat('LAYOUT_LOW'), roof = 'fixed', blockedMods = { 10 }, [0] = 'poprp@lean@low_ps' },
    [joaat('rapidgt2')] = { layout = joaat('LAYOUT_LOW'), roof = 'folding', [0] = 'poprp@lean@low_ps' },
    [joaat('rentalbus')] = { layout = joaat('LAYOUT_TOURBUS'), roof = 'fixed', [0] = 'poprp@lean@van_ps' },
    [joaat('rt3000')] = { layout = joaat('LAYOUT_LOW_RESTRICTED_RT3000'), roof = 'folding', [0] = 'poprp@lean@tightlow_ps' },
    [joaat('ruiner')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), roof = 'extra', parts = { [0] = { 2, 3 } }, [0] = 'poprp@lean@tightlow_ps' },
    [joaat('ruiner2')] = { layout = joaat('LAYOUT_LOW_RUINER2'), roof = 'fixed', [0] = 'poprp@lean@tightlow_ps' },
    [joaat('ruiner4')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), roof = 'extra', parts = { [0] = { 3 } }, blockedMods = { 10 }, [0] = 'poprp@lean@tightlow_ps' },
    [joaat('sentinel2')] = { layout = joaat('LAYOUT_LOW_SENTINEL2'), roof = 'folding', [0] = 'poprp@lean@low_ps' },
    [joaat('stalion')] = { layout = joaat('LAYOUT_LOW'), roof = 'extra', parts = { [0] = { 2, 3 } }, [0] = 'poprp@lean@low_ps' },
    [joaat('stalion2')] = { layout = joaat('LAYOUT_LOW'), roof = 'fixed', [0] = 'poprp@lean@low_ps' },
    [joaat('stinger')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), roof = 'extra', parts = { [0] = { 2 } }, [0] = 'poprp@lean@tightlow_ps' },
    [joaat('surano')] = { layout = joaat('LAYOUT_LOW'), roof = 'folding', [0] = 'poprp@lean@low_ps' },
    [joaat('tornado2')] = { layout = joaat('LAYOUT_STANDARD'), roof = 'folding', [0] = 'poprp@lean@std_ps' },
    [joaat('tornado5')] = { layout = joaat('LAYOUT_STD_LOWRIDER2'), roof = 'folding', [0] = 'poprp@lean@std_ps' },
    [joaat('vigero3')] = { layout = joaat('LAYOUT_STD_DOMINATOR9'), roof = 'folding', [0] = 'poprp@lean@std_ps' },
    [joaat('voltic')] = { layout = joaat('LAYOUT_LOW_RESTRICTED'), roof = 'extra', parts = { [0] = { 2, 3 } }, [0] = 'poprp@lean@tightlow_ps' },
    [joaat('windsor2')] = { layout = joaat('LAYOUT_STD_WINDSOR2'), roof = 'folding', [0] = 'poprp@lean@std_ps', [1] = 'poprp@lean@limo2_rds', [2] = 'poprp@lean@limo2_rps' },
    [joaat('zion2')] = { layout = joaat('LAYOUT_LOW'), roof = 'folding', [0] = 'poprp@lean@low_ps' },
}
