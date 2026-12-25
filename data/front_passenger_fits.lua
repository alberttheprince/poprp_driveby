Config.FrontPassengerFits = {}
local function addFit(layout, base, profile, minimum, maximum, models)
    local fit = { layout = joaat(layout), base = 'poprp@lean@' .. base, clipset = 'poprp@lean@' .. profile, left = -minimum, right = maximum }
    for _, model in ipairs(models) do Config.FrontPassengerFits[joaat(model)] = fit end
end

addFit('LAYOUT_4X4', 'riot_ps', 'riot_crusader_ps', 1, 141, {
    'dubsta', 'dubsta2',
})
addFit('LAYOUT_4X4', 'riot_ps', 'riot_crusader_ps', 6, 138, {
    'mesa',
})
addFit('LAYOUT_4X4', 'riot_ps', 'riot_crusader_ps', 22, 138, {
    'crusader',
})
addFit('LAYOUT_4X4', 'riot_ps', 'riot_ps', 0, 114, {
    'mesa2',
})
addFit('LAYOUT_4X4', 'riot_ps', 'riot_ps', 0, 139, {
    'mesa3',
})
addFit('LAYOUT_4X4', 'riot_ps', 'riot_ps', 4, 139, {
    'sadler',
})
addFit('LAYOUT_4X4', 'riot_ps', 'riot_riata_ps', 3, 140, {
    'sadler2',
})
addFit('LAYOUT_4X4_DUBSTA', 'riot_ps', 'riot_crusader_ps', 2, 140, {
    'dubsta3',
})
addFit('LAYOUT_FIRETRUCK', 'riot_ps', 'riot_firetruk_ps', 6, 142, {
    'firetruk',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_c_banshee2_ps', 2, 138, {
    'rapidgt2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_c_banshee2_ps', 18, 138, {
    'rapidgt',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_c_coquette_ps', 12, 137, {
    'carbonizzare',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_c_coquette_ps', 36, 138, {
    'coquette', 'driftcoquette', 'poprppolcoquette',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_c_driftremus_ps', 39, 137, {
    'rapidgt3',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_c_nightshade_ps', 97, 139, {
    'peyote',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_banshee3_ps', 1, 139, {
    'penumbra',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_banshee3_ps', 5, 139, {
    'coquette6',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_banshee3_ps', 12, 136, {
    'fusilade',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_banshee3_ps', 19, 136, {
    'bestiagts',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_coquette_ps', 2, 137, {
    'schwarzer',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_coquette_ps', 8, 138, {
    'f620',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_coquette_ps', 10, 139, {
    'cybercarone',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_coquette_ps', 12, 138, {
    'pigalle',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_driftremus_ps', 3, 137, {
    'poprpkanjo',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_driftremus_ps', 3, 139, {
    'kanjo',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_driftremus_ps', 7, 135, {
    'imorgon',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_driftremus_ps', 48, 137, {
    'lynx',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_driftremus_ps', 67, 140, {
    'driftremus', 'remus',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_peyote_ps', 0, 136, {
    'nightshade',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_peyote_ps', 0, 140, {
    'ellie',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_peyote_ps', 0, 141, {
    'vigero',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_peyote_ps', 1, 139, {
    'dukes', 'dukes3',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_peyote_ps', 9, 139, {
    'voodoo2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 0, 140, {
    'prairie',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 2, 138, {
    'sabregt',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 3, 136, {
    'imperator', 'imperator2', 'imperator3',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 3, 137, {
    'pariah',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 17, 137, {
    'lurcher',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 18, 136, {
    'zion',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 26, 137, {
    'buccaneer',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 28, 129, {
    'banshee2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 28, 133, {
    'banshee',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 37, 136, {
    'zion2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 46, 136, {
    'surano',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_tampa_ps', 58, 139, {
    'ninef',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 0, 138, {
    'driftelegy', 'elegy', 'elegyheritage', 'elegyrace', 'poprppolelegyretro',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 0, 139, {
    'cogcabrio',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 0, 140, {
    'vamos',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 1, 139, {
    'ninef2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 2, 138, {
    'jester', 'jester2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 2, 139, {
    'gauntlet', 'gauntlet2', 'tampa',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 2, 140, {
    'massacro', 'massacro2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 4, 140, {
    'jb700', 'jb7002',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 5, 133, {
    'jester5',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 5, 137, {
    'driftjester', 'jester4', 'poprpjesterkitty',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 8, 135, {
    'vacca',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 26, 139, {
    'phoenix',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 29, 138, {
    'stalion2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_cab_vigero_ps', 31, 138, {
    'virgo3',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_coquette6_ps', 41, 140, {
    'penumbra2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_coquette6_ps', 91, 137, {
    'sentinel',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_exact_eques_ps', 4, 136, {
    'eques',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_exact_stalion_ps', 29, 139, {
    'stalion',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_ps', 21, 133, {
    'feltzer2',
})
addFit('LAYOUT_LOW', 'low_ps', 'low_ps', 53, 134, {
    'comet2', 'comet5',
})
addFit('LAYOUT_LOW_AUTARCH', 'tightlow_ps', 'tightlow_fr36_ps', 15, 120, {
    'autarch',
})
addFit('LAYOUT_LOW_BANSHEE3', 'low_ps', 'low_c_banshee2_ps', 47, 134, {
    'banshee3', 'poprppolbanshee3',
})
addFit('LAYOUT_LOW_BFINJECTION', 'low_ps', 'low_cab_tampa_ps', 3, 136, {
    'bfinjection',
})
addFit('LAYOUT_LOW_BLADE', 'low_ps', 'low_cab_vigero_ps', 3, 139, {
    'blade',
})
addFit('LAYOUT_LOW_CALICO', 'tightlow_ps', 'tightlow_cab_previon_ps', 15, 120, {
    'calico',
})
addFit('LAYOUT_LOW_CARTUCCIA', 'tightlow_ps', 'tightlow_feltzer3_ps', 25, 120, {
    'cartuccia',
})
addFit('LAYOUT_LOW_CHEETAH', 'tightlow_ps', 'tightlow_sabregt2_ps', 72, 134, {
    'cheetah',
})
addFit('LAYOUT_LOW_CORSITA', 'tightlow_ps', 'tightlow_feltzer3_ps', 15, 120, {
    'virtue',
})
addFit('LAYOUT_LOW_CORSITA', 'tightlow_ps', 'tightlow_feltzer3_ps', 20, 120, {
    'corsita',
})
addFit('LAYOUT_LOW_DELUXO', 'low_ps', 'low_cab_banshee3_ps', 4, 138, {
    'deluxo',
})
addFit('LAYOUT_LOW_DOMINATOR3', 'tightlow_ps', 'tightlow_cab_faction2_ps', 29, 120, {
    'dominator3', 'poprppoldominatorgtx', 'poprpsamsdominatorgtx',
})
addFit('LAYOUT_LOW_ENTITY3', 'tightlow_ps', 'tightlow_c_osiris_ps', 35, 120, {
    'entity3',
})
addFit('LAYOUT_LOW_ENTITYXF', 'tightlow_ps', 'tightlow_c_fmj2_ps', 35, 120, {
    'gb200',
})
addFit('LAYOUT_LOW_ENTITYXF', 'tightlow_ps', 'tightlow_cab_faction2_ps', 20, 120, {
    'entityxf',
})
addFit('LAYOUT_LOW_ENTITYXF', 'tightlow_ps', 'tightlow_hotknife_ps', 28, 104, {
    'fmj',
})
addFit('LAYOUT_LOW_EUROSX32', 'low_ps', 'low_cab_peyote_ps', 0, 141, {
    'eurosx32',
})
addFit('LAYOUT_LOW_FELTZER3', 'tightlow_ps', 'tightlow_feltzer3_ps', 56, 120, {
    'feltzer3',
})
addFit('LAYOUT_LOW_FMJ2', 'tightlow_ps', 'tightlow_fr36_ps', 63, 120, {
    'fmj2',
})
addFit('LAYOUT_LOW_FURIA', 'tightlow_restricted_ps', 'tightlow_restricted_c_furia_ps', 46, 135, {
    'furia',
})
addFit('LAYOUT_LOW_FURORE', 'low_ps', 'low_cab_banshee3_ps', 11, 135, {
    'furoregt',
})
addFit('LAYOUT_LOW_GT750', 'tightlow_ps', 'tightlow_driftrt3000_ps', 38, 120, {
    'itali2',
})
addFit('LAYOUT_LOW_GT750', 'tightlow_ps', 'tightlow_tenf_ps', 28, 120, {
    'gt750',
})
addFit('LAYOUT_LOW_HORUS', 'tightlow_ps', 'tightlow_driftfr36_ps', 35, 120, {
    'horus',
})
addFit('LAYOUT_LOW_IGNUS', 'tightlow_restricted_ps', 'tightlow_restricted_c_torero2_ps', 23, 135, {
    'ignus', 'polignus',
})
addFit('LAYOUT_LOW_INFERNUS', 'tightlow_ps', 'tightlow_c_osiris_ps', 31, 120, {
    'zentorno',
})
addFit('LAYOUT_LOW_INFERNUS', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 120, {
    'infernus',
})
addFit('LAYOUT_LOW_INFERNUS', 'tightlow_ps', 'tightlow_deveste_ps', 22, 120, {
    'deveste',
})
addFit('LAYOUT_LOW_INFERNUS', 'tightlow_ps', 'tightlow_fr36_ps', 21, 120, {
    't20',
})
addFit('LAYOUT_LOW_INFERNUS', 'tightlow_ps', 'tightlow_italigtb2_ps', 33, 120, {
    'niobe',
})
addFit('LAYOUT_LOW_INFERNUS2', 'tightlow_ps', 'tightlow_feltzer3_ps', 18, 120, {
    'gp1',
})
addFit('LAYOUT_LOW_INFERNUS2', 'tightlow_ps', 'tightlow_feltzer3_ps', 48, 120, {
    'infernus2',
})
addFit('LAYOUT_LOW_ISSI7', 'tightlow_ps', 'tightlow_driftrt3000_ps', 15, 120, {
    'issi7',
})
addFit('LAYOUT_LOW_ITALIGTO', 'tightlow_ps', 'tightlow_cab_previon_ps', 31, 120, {
    'stingertt',
})
addFit('LAYOUT_LOW_ITALIGTO', 'tightlow_ps', 'tightlow_driftrt3000_ps', 15, 120, {
    'italigto',
})
addFit('LAYOUT_LOW_ITALIRSX', 'tightlow_ps', 'tightlow_tenf_ps', 15, 120, {
    'italirsx',
})
addFit('LAYOUT_LOW_KRIEGER', 'tightlow_ps', 'tightlow_tenf_ps', 47, 120, {
    'krieger',
})
addFit('LAYOUT_LOW_LE7B', 'tightlow_ps', 'tightlow_driftrt3000_ps', 27, 120, {
    'tyrus',
})
addFit('LAYOUT_LOW_LE7B', 'tightlow_ps', 'tightlow_driftrt3000_ps', 30, 120, {
    'le7b',
})
addFit('LAYOUT_LOW_LOWRIDER', 'tightlow_ps', 'tightlow_cab_virgo2_ps', 15, 120, {
    'voodoo',
})
addFit('LAYOUT_LOW_LOWRIDER', 'tightlow_ps', 'tightlow_cab_virgo2_ps', 85, 139, {
    'buccaneer2',
})
addFit('LAYOUT_LOW_LOWRIDER2', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 120, {
    'sabregt2',
})
addFit('LAYOUT_LOW_LOWRIDER2', 'tightlow_ps', 'tightlow_cab_virgo2_ps', 17, 120, {
    'virgo2',
})
addFit('LAYOUT_LOW_LOWRIDER2_FACTION3', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 120, {
    'faction3',
})
addFit('LAYOUT_LOW_LOWRIDER_FACTION', 'tightlow_ps', 'tightlow_cab_faction2_ps', 14, 138, {
    'faction',
})
addFit('LAYOUT_LOW_LOWRIDER_FACTION', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 120, {
    'faction2', 'polfaction2',
})
addFit('LAYOUT_LOW_LRCGT', 'tightlow_ps', 'tightlow_tenf_ps', 70, 120, {
    'lrcgt',
})
addFit('LAYOUT_LOW_MICHELLI', 'tightlow_ps', 'tightlow_cab_previon_ps', 15, 89, {
    'michelli',
})
addFit('LAYOUT_LOW_NEO', 'tightlow_ps', 'tightlow_fr36_ps', 51, 120, {
    'neo',
})
addFit('LAYOUT_LOW_OSIRIS', 'tightlow_ps', 'tightlow_c_osiris_ps', 55, 120, {
    'osiris',
})
addFit('LAYOUT_LOW_PEYOTE2', 'tightlow_ps', 'tightlow_ruiner_ps', 93, 137, {
    'peyote2',
})
addFit('LAYOUT_LOW_PEYOTE3', 'low_ps', 'low_c_nightshade_ps', 97, 139, {
    'peyote3',
})
addFit('LAYOUT_LOW_PIPISTRELLO', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 120, {
    'pipistrello',
})
addFit('LAYOUT_LOW_PROTO', 'tightlow_ps', 'tightlow_cab_prototipo_ps', 49, 120, {
    'prototipo',
})
addFit('LAYOUT_LOW_PROTO', 'tightlow_ps', 'tightlow_feltzer3_ps', 29, 120, {
    'vagner',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_c_fmj2_ps', 25, 120, {
    'astrale',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_c_fmj2_ps', 28, 120, {
    'comet6', 'poprppolcomets2',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_c_fmj2_ps', 87, 120, {
    'tempesta',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_c_fmj2_ps', 102, 120, {
    'dominator7',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_c_osiris_ps', 44, 120, {
    'pfister811',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_c_osiris_ps', 48, 120, {
    'tropos',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_c_osiris_ps', 57, 120, {
    'hotknife',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 120, {
    'bullet', 'monroe', 'nero', 'nero2', 'sheava', 'zorrusso',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_cab_faction2_ps', 20, 112, {
    'casco',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_cab_faction2_ps', 90, 120, {
    'cyclone',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_cab_previon_ps', 7, 102, {
    'stinger',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_cab_specter2_ps', 73, 120, {
    'specter', 'specter2',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_cab_virgo2_ps', 15, 120, {
    'penetrator',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_cab_virgo2_ps', 30, 141, {
    'ruiner',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_driftrt3000_ps', 17, 120, {
    'turismo2',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_driftrt3000_ps', 23, 120, {
    'cheetah3',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_driftrt3000_ps', 26, 120, {
    'cheetah2',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_driftrt3000_ps', 85, 120, {
    'z190',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_feltzer3_ps', 15, 120, {
    'comet4', 'seven70',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_feltzer3_ps', 50, 120, {
    'comet3',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_fr36_ps', 15, 120, {
    'panthere', 'rapidgt4', 'reaper',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_fr36_ps', 16, 120, {
    'champion',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_fr36_ps', 44, 134, {
    'voltic',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_fr36_ps', 54, 120, {
    'tenf',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_italigtb2_ps', 19, 135, {
    'comet7',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_italigtb2_ps', 31, 120, {
    'gt500',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_sabregt2_ps', 41, 120, {
    'adder',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_suzume_ps', 54, 120, {
    'r300',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_tenf_ps', 14, 139, {
    'ruiner4',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_tenf_ps', 15, 120, {
    'coquette4', 'polcoquette4',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_tenf_ps', 25, 120, {
    'italigtb',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'growlerc_native_ps', 28, 120, {
    'growler',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_tenf_ps', 30, 120, {
    'stingergt',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_ps', 'tightlow_tenf_ps', 59, 120, {
    'italigtb2',
})
addFit('LAYOUT_LOW_RESTRICTED', 'tightlow_restricted_ps', 'tightlow_restricted_hermes_ps', 91, 135, {
    'hermes',
})
addFit('LAYOUT_LOW_RESTRICTED_DOMINATOR8', 'tightlow_ps', 'tightlow_feltzer3_ps', 15, 120, {
    'dominator8', 'driftdominator8',
})
addFit('LAYOUT_LOW_RESTRICTED_EMERUS', 'tightlow_ps', 'tightlow_feltzer3_ps', 15, 120, {
    'emerus',
})
addFit('LAYOUT_LOW_RESTRICTED_EUROS', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 120, {
    'drifteuros', 'euros',
})
addFit('LAYOUT_LOW_RESTRICTED_EUROS', 'tightlow_ps', 'tightlow_feltzer3_ps', 50, 120, {
    'driftfr36', 'fr36',
})
addFit('LAYOUT_LOW_RESTRICTED_GAUNTLET3', 'tightlow_ps', 'tightlow_driftrt3000_ps', 57, 120, {
    'gauntlet3',
})
addFit('LAYOUT_LOW_RESTRICTED_GAUNTLET3', 'tightlow_ps', 'tightlow_feltzer3_ps', 92, 120, {
    'thrax',
})
addFit('LAYOUT_LOW_RESTRICTED_GAUNTLET3', 'tightlow_ps', 'tightlow_ps', 99, 120, {
    'gauntlet5',
})
addFit('LAYOUT_LOW_RESTRICTED_POSTLUDE', 'tightlow_ps', 'tightlow_cab_previon_ps', 15, 120, {
    'postlude',
})
addFit('LAYOUT_LOW_RESTRICTED_RT3000', 'tightlow_ps', 'tightlow_driftrt3000_ps', 28, 123, {
    'driftrt3000', 'rt3000',
})
addFit('LAYOUT_LOW_RESTRICTED_SCHLAGEN', 'tightlow_ps', 'tightlow_cab_faction2_ps', 87, 120, {
    'schlagen',
})
addFit('LAYOUT_LOW_RESTRICTED_SCRAMJET', 'tightlow_ps', 'tightlow_cab_previon_ps', 15, 26, {
    'scramjet',
})
addFit('LAYOUT_LOW_RESTRICTED_SWINGER', 'tightlow_ps', 'tightlow_cab_faction2_ps', 20, 120, {
    'swinger',
})
addFit('LAYOUT_LOW_RESTRICTED_TENF2', 'tightlow_ps', 'tightlow_tenf_ps', 33, 120, {
    'tenf2',
})
addFit('LAYOUT_LOW_RUINER2', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 140, {
    'ruiner2',
})
addFit('LAYOUT_LOW_RUSTON', 'tightlow_ps', 'tightlow_feltzer3_ps', 22, 120, {
    'ardent',
})
addFit('LAYOUT_LOW_SC1', 'tightlow_ps', 'tightlow_driftrt3000_ps', 35, 120, {
    'viseris',
})
addFit('LAYOUT_LOW_SC1', 'tightlow_ps', 'tightlow_fr36_ps', 15, 120, {
    'sc1',
})
addFit('LAYOUT_LOW_SENTINEL2', 'low_ps', 'low_cab_banshee3_ps', 18, 138, {
    'sentinel2',
})
addFit('LAYOUT_LOW_SENTINEL2', 'low_ps', 'low_cab_banshee3_ps', 71, 137, {
    'driftsentinel2',
})
addFit('LAYOUT_LOW_SUZUME', 'tightlow_ps', 'tightlow_feltzer3_ps', 60, 120, {
    'suzume',
})
addFit('LAYOUT_LOW_TAIPAN', 'tightlow_ps', 'tightlow_feltzer3_ps', 15, 120, {
    'taipan',
})
addFit('LAYOUT_LOW_TAIPAN', 'tightlow_ps', 'tightlow_fr36_ps', 26, 120, {
    'entity2',
})
addFit('LAYOUT_LOW_TAMPA3', 'low_ps', 'low_cab_vigero_ps', 2, 139, {
    'tampa3',
})
addFit('LAYOUT_LOW_TEZERACT', 'tightlow_ps', 'tightlow_cab_faction2_ps', 37, 120, {
    'tyrant',
})
addFit('LAYOUT_LOW_TEZERACT', 'tightlow_ps', 'tightlow_feltzer3_ps', 28, 120, {
    'tezeract',
})
addFit('LAYOUT_LOW_TIGON', 'tightlow_restricted_ps', 'tightlow_restricted_c_tigon_ps', 94, 123, {
    'tigon',
})
addFit('LAYOUT_LOW_TORERO', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 120, {
    'torero', 'xa21',
})
addFit('LAYOUT_LOW_TORERO2', 'tightlow_restricted_ps', 'tightlow_restricted_c_torero2_ps', 47, 134, {
    'torero2',
})
addFit('LAYOUT_LOW_TURISMOR', 'tightlow_ps', 'tightlow_cab_faction2_ps', 15, 120, {
    'turismor',
})
addFit('LAYOUT_LOW_VELENOGT', 'tightlow_ps', 'tightlow_fr36_ps', 72, 120, {
    'velenogt',
})
addFit('LAYOUT_LOW_VERLIERER', 'tightlow_ps', 'tightlow_cab_previon_ps', 2, 96, {
    'mamba',
})
addFit('LAYOUT_LOW_VERLIERER', 'tightlow_ps', 'tightlow_driftrt3000_ps', 15, 120, {
    'verlierer2',
})
addFit('LAYOUT_LOW_VISIONE', 'tightlow_ps', 'tightlow_sabregt2_ps', 87, 120, {
    'visione',
})
addFit('LAYOUT_LOW_WEEVIL2', 'tightlow_ps', 'tightlow_tenf_ps', 30, 120, {
    'weevil2',
})
addFit('LAYOUT_LOW_XTREME', 'tightlow_ps', 'tightlow_feltzer3_ps', 15, 120, {
    'xtreme',
})
addFit('LAYOUT_LOW_ZENO', 'tightlow_ps', 'tightlow_cab_faction2_ps', 30, 120, {
    'zeno',
})
addFit('LAYOUT_LOW_ZR350', 'tightlow_ps', 'tightlow_cab_previon_ps', 15, 120, {
    'previon',
})
addFit('LAYOUT_LOW_ZR350', 'tightlow_ps', 'tightlow_driftrt3000_ps', 15, 120, {
    'driftzr350', 'zr350',
})
addFit('LAYOUT_PCXL_8SIDE', 'ranger_ps', 'ranger_ps', 35, 139, {
    'poprpcavxl',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_fbi2_ps', 35, 139, {
    'lguard',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_fbi2_ps', 35, 140, {
    'landstalker',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_monstrociti_ps', 35, 137, {
    'monstrociti',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_policeold1_ps', 35, 138, {
    'hellion', 'policeold1', 'rancherxl', 'rancherxl2',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_poprpguardiantow_ps', 91, 140, {
    'poprpguardiantow',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_ps', 35, 139, {
    'cavalcade3', 'nkscout2020', 'poprppolcavalcadexl',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_ps', 35, 141, {
    'contender',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_seminole_ps', 35, 138, {
    'landstalker2',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_seminole_ps', 35, 139, {
    'seminole',
})
addFit('LAYOUT_RANGER', 'ranger_ps', 'ranger_seminole_ps', 35, 140, {
    'cavalcade', 'cavalcade2',
})
addFit('LAYOUT_RANGER', 'vantight_ps', 'vantight_speedo4_ps', 39, 139, {
    'patriot',
})
addFit('LAYOUT_RANGER_CARACARA', 'van_ps', 'van_caracara_ps', 5, 141, {
    'caracara',
})
addFit('LAYOUT_RANGER_CARACARA2', 'ranger_ps', 'ranger_ps', 56, 142, {
    'caracara2', 'polcaracara', 'poprpcaracara2tow', 'poprppolcaracara4x4', 'poprppowerwashcaracara', 'poprpsamscaracara4x4',
})
addFit('LAYOUT_RANGER_EVERON', 'everon_ps', 'everon_ps', 9, 139, {
    'everon',
})
addFit('LAYOUT_RANGER_JUBILEE', 'ranger_ps', 'ranger_ps', 35, 139, {
    'jubilee',
})
addFit('LAYOUT_RANGER_NOVAK', 'vantight_ps', 'vantight_ps', 105, 140, {
    'novak',
})
addFit('LAYOUT_RANGER_PATRIOT2', 'riot_ps', 'riot_ps', 7, 139, {
    'patriot2',
})
addFit('LAYOUT_RANGER_REBLA', 'ranger_ps', 'ranger_ps', 35, 139, {
    'rebla',
})
addFit('LAYOUT_RANGER_RIATA', 'riot_ps', 'riot_riata_ps', 60, 140, {
    'riata',
})
addFit('LAYOUT_RANGER_SANDKING', 'ranger_ps', 'ranger_poprpsandkingtow_ps', 35, 138, {
    'poprpsandkingtow', 'sandking', 'sandking2',
})
addFit('LAYOUT_RANGER_SEMINOLE2', 'seminole2_ps', 'seminole2_ps', 0, 139, {
    'seminole2',
})
addFit('LAYOUT_RANGER_SWAT', 'ranger_ps', 'ranger_fbi2_ps', 35, 139, {
    'fbi2', 'granger', 'poprppolgranger', 'pranger', 'sheriff2',
})
addFit('LAYOUT_RANGER_TOROS', 'ranger_ps', 'ranger_dorado_ps', 35, 137, {
    'toros',
})
addFit('LAYOUT_RIOT_VAN', 'riot_ps', 'riot_riata_ps', 66, 138, {
    'riot', 'stockade', 'stockade4',
})
addFit('LAYOUT_RIOT_VAN', 'riot_ps', 'riot_riata_ps', 79, 136, {
    'stockade3',
})
addFit('LAYOUT_SLAMTRUCK', 'riot_ps', 'riot_freecrawler_ps', 67, 127, {
    'slamtruck',
})
addFit('LAYOUT_SQUADDIE', 'riot_ps', 'riot_crusader_ps', 48, 142, {
    'squaddie',
})
addFit('LAYOUT_STANDARD_BUFFALO4', 'astron_ps', 'astron_ps', 42, 106, {
    'buffalo4',
})
addFit('LAYOUT_STD_ALEUTIAN', 'ranger_ps', 'ranger_aleutian_ps', 35, 140, {
    'aleutian', 'poprppolaleutian',
})
addFit('LAYOUT_STD_ARENA_1HONLY', 'dominator4_ps', 'dominator4_dominator4_ps', 83, 127, {
    'dominator4', 'dominator6',
})
addFit('LAYOUT_STD_ARENA_1HONLY', 'dominator4_ps', 'dominator4_dominator4_ps', 87, 138, {
    'dominator5',
})
addFit('LAYOUT_STD_ARENA_1HONLY', 'dominator4_ps', 'dominator4_impaler2_ps', 14, 139, {
    'impaler3',
})
addFit('LAYOUT_STD_ARENA_1HONLY', 'dominator4_ps', 'dominator4_impaler2_ps', 97, 139, {
    'impaler2', 'impaler4',
})
addFit('LAYOUT_STD_ASTEROPE2', 'astron2_ps', 'astron2_asterope2_ps', 2, 107, {
    'asterope2',
})
addFit('LAYOUT_STD_ASTRON', 'astron_ps', 'astron_ps', 3, 105, {
    'astron',
})
addFit('LAYOUT_STD_BLISTA2', 'ztype_ps', 'ztype_blista2_ps', 90, 138, {
    'blista2', 'blista3',
})
addFit('LAYOUT_STD_BRIOSO', 'ztype_ps', 'ztype_blista2_ps', 94, 139, {
    'brioso',
})
addFit('LAYOUT_STD_BRUISER', 'dominator4_ps', 'dominator4_ps', 29, 140, {
    'bruiser', 'bruiser2', 'bruiser3',
})
addFit('LAYOUT_STD_CLIQUE', 'ztype_ps', 'ztype_c_coquette2_ps', 89, 137, {
    'clique',
})
addFit('LAYOUT_STD_COQUETTE2', 'ztype_ps', 'ztype_exact_coquette2_ps', 87, 132, {
    'coquette2',
})
addFit('LAYOUT_STD_CYPHER', 'ztype_ps', 'ztype_c_coquette2_ps', 91, 138, {
    'cypher', 'driftcypher',
})
addFit('LAYOUT_STD_DORADO', 'ranger_ps', 'ranger_seminole_ps', 35, 140, {
    'dorado', 'poldorado',
})
addFit('LAYOUT_STD_DYNASTY', 'ztype_ps', 'ztype_c_coquette2_ps', 47, 138, {
    'jugular',
})
addFit('LAYOUT_STD_DYNASTY', 'ztype_restricted_ps', 'ztype_restricted_ps', 101, 139, {
    'dynasty',
})
addFit('LAYOUT_STD_EVERON3', 'astron_ps', 'astron_everon3_ps', 7, 107, {
    'everon3',
})
addFit('LAYOUT_STD_FIREBOLT', 'astron2_ps', 'astron2_firebolt_ps', 13, 139, {
    'firebolt',
})
addFit('LAYOUT_STD_GRANGER2', 'ranger_ps', 'ranger_ps', 35, 127, {
    'poprppolgranger2',
})
addFit('LAYOUT_STD_GRANGER2', 'ranger_ps', 'ranger_ps', 35, 140, {
    'granger2', 'poprpsamsgranger3600lx',
})
addFit('LAYOUT_STD_GREENWOOD', 'greenwood_ps', 'greenwood_greenwood_ps', 6, 138, {
    'greenwood',
})
addFit('LAYOUT_STD_GREENWOOD', 'greenwood_ps', 'greenwood_ps', 5, 138, {
    'impaler6',
})
addFit('LAYOUT_STD_GREENWOOD', 'greenwood_ps', 'greenwood_ps', 6, 138, {
    'polgreenwood',
})
addFit('LAYOUT_STD_HUNTLEY', 'ztype_ps', 'ztype_huntley_ps', 54, 97, {
    'huntley',
})
addFit('LAYOUT_STD_HUSTLER', 'vantight225_ps', 'vantight225_ps', 7, 134, {
    'hustler',
})
addFit('LAYOUT_STD_ISSI8', 'astron_ps', 'astron_everon3_ps', 2, 107, {
    'issi8',
})
addFit('LAYOUT_STD_LOWRIDER2_SIDEDOOR', 'ztype_ps', 'ztype_minivan2_ps', 98, 129, {
    'minivan2',
})
addFit('LAYOUT_STD_LOWRIDER2_SLAMVAN', 'ztype_ps', 'ztype_c_coquette2_ps', 48, 139, {
    'yosemite',
})
addFit('LAYOUT_STD_LOWRIDER2_SLAMVAN', 'ztype_ps', 'ztype_c_coquette2_ps', 92, 137, {
    'slamvan3',
})
addFit('LAYOUT_STD_LOWRIDER2_SLAMVAN', 'ztype_ps', 'ztype_c_coquette2_ps', 94, 137, {
    'driftyosemite', 'yosemite2',
})
addFit('LAYOUT_STD_LOWRIDER_SIDEDOOR', 'ztype_ps', 'ztype_ps', 46, 89, {
    'moonbeam',
})
addFit('LAYOUT_STD_LOWRIDER_SIDEDOOR', 'ztype_ps', 'ztype_ps', 46, 90, {
    'moonbeam2',
})
addFit('LAYOUT_STD_PANTO', 'panto_ps', 'panto_ps', 102, 143, {
    'panto',
})
addFit('LAYOUT_STD_PATRIOT3', 'ranger_ps', 'ranger_patriot3_ps', 35, 141, {
    'patriot3',
})
addFit('LAYOUT_STD_POLBUFFALO6', 'astron_ps', 'astron_ps', 41, 106, {
    'polbuffalo6',
})
addFit('LAYOUT_STD_POLIMPALER6', 'greenwood_ps', 'greenwood_ps', 5, 138, {
    'polimpaler6',
})
addFit('LAYOUT_STD_POLTERMINUS', 'astron2_ps', 'astron2_ps', 2, 105, {
    'polterminus',
})
addFit('LAYOUT_STD_RHINEHART', 'astron_ps', 'astron_rhinehart_ps', 4, 93, {
    'rhinehart',
})
addFit('LAYOUT_STD_RIPLEY', 'ztype_ps', 'ztype_c_coquette2_ps', 91, 136, {
    'slamvan',
})
addFit('LAYOUT_STD_RIPLEY', 'ztype_ps', 'ztype_c_coquette2_ps', 104, 146, {
    'ratloader2',
})
addFit('LAYOUT_STD_RIPLEY', 'ztype_ps', 'ztype_c_coquette2_ps', 105, 136, {
    'ratloader',
})
addFit('LAYOUT_STD_RIPLEY', 'ztype_ps', 'ztype_exact_ripley_ps', 63, 142, {
    'ripley',
})
addFit('LAYOUT_STD_RIPLEY', 'ztype_ps', 'ztype_yosemite_ps', 88, 137, {
    'towtruck2',
})
addFit('LAYOUT_STD_SLAMVAN4', 'dominator4_ps', 'dominator4_dominator4_ps', 9, 165, {
    'slamvan5',
})
addFit('LAYOUT_STD_STRATUM', 'low_ps', 'low_cab_vigero_ps', 1, 139, {
    'stratum',
})
addFit('LAYOUT_STD_STRETCH', 'ztype_ps', 'ztype_ps', 51, 104, {
    'stretch',
})
addFit('LAYOUT_STD_TAMPA4', 'greenwood_ps', 'greenwood_greenwood_ps', 6, 138, {
    'tampa4',
})
addFit('LAYOUT_STD_TECHNICAL3', 'ztype_ps', 'ztype_ps', 100, 142, {
    'technical3',
})
addFit('LAYOUT_STD_TERMINUS', 'astron2_ps', 'astron2_ps', 2, 105, {
    'terminus',
})
addFit('LAYOUT_STD_WARDEN', 'riot_ps', 'riot_freecrawler_ps', 31, 139, {
    'warden',
})
addFit('LAYOUT_STD_WARRENER2', 'ztype_ps', 'ztype_c_coquette2_ps', 45, 139, {
    'warrener2',
})
addFit('LAYOUT_STD_WEEVIL', 'weevil_ps', 'weevil_ps', 1, 72, {
    'weevil',
})
addFit('LAYOUT_STD_ZTYPE', 'ztype_ps', 'ztype_ztype_ps', 80, 135, {
    'ztype',
})
addFit('LAYOUT_TOURBUS', 'van_ps', 'van_poprpsamsaemsv450_ps', 45, 95, {
    'tourbus',
})
addFit('LAYOUT_TOURBUS', 'van_ps', 'van_poprpsamsaemsv450_ps', 45, 96, {
    'rentalbus',
})
addFit('LAYOUT_TRUCK', 'truck_ps', 'truck_barracks2_ps', 68, 115, {
    'barracks2',
})
addFit('LAYOUT_TRUCK', 'truck_ps', 'truck_hauler_ps', 40, 85, {
    'hauler',
})
addFit('LAYOUT_TRUCK', 'truck_ps', 'truck_ps', 71, 115, {
    'flatbed', 'packer', 'phantom', 'phantom4', 'pounder',
})
addFit('LAYOUT_TRUCK', 'truck_ps', 'truck_rallytruck_ps', 40, 71, {
    'rallytruck',
})
addFit('LAYOUT_TRUCK', 'truck_ps', 'truck_rubble_ps', 70, 115, {
    'rubble',
})
addFit('LAYOUT_TRUCK_BARRACKS', 'truck_ps', 'truck_scrap_ps', 70, 114, {
    'barracks', 'barracks3',
})
addFit('LAYOUT_TRUCK_BIFF', 'truck_ps', 'truck_mixer2_ps', 40, 115, {
    'biff',
})
addFit('LAYOUT_TRUCK_BIFF', 'truck_ps', 'truck_mixer_ps', 61, 115, {
    'tiptruck2',
})
addFit('LAYOUT_TRUCK_BRICKADE', 'truck_ps', 'truck_scrap_ps', 40, 115, {
    'brickade', 'brickade2',
})
addFit('LAYOUT_TRUCK_FLATBED2', 'truck_ps', 'truck_ps', 71, 115, {
    'flatbed2',
})
addFit('LAYOUT_TRUCK_GUARDIAN', 'truck_ps', 'truck_mixer2_ps', 40, 115, {
    'guardian',
})
addFit('LAYOUT_TRUCK_HAULER2', 'riot_ps', 'riot_cab_hauler2_ps', 102, 141, {
    'hauler2',
})
addFit('LAYOUT_TRUCK_MIXER', 'truck_ps', 'truck_mixer2_ps', 40, 115, {
    'mixer', 'tiptruck',
})
addFit('LAYOUT_TRUCK_MONSTER3', 'vantight_ps', 'vantight_ps', 46, 134, {
    'monster4',
})
addFit('LAYOUT_TRUCK_MONSTER3', 'vantight_ps', 'vantight_ps', 46, 138, {
    'monster3', 'monster5',
})
addFit('LAYOUT_TRUCK_PHANTOMBULL', 'truck_ps', 'truck_ps', 71, 115, {
    'phantom3',
})
addFit('LAYOUT_TRUCK_PHANTOMBULL', 'truck_ps', 'truck_scrap_ps', 77, 98, {
    'phantom2',
})
addFit('LAYOUT_TRUCK_POUNDER2', 'truck_ps', 'truck_ps', 71, 115, {
    'pounder2',
})
addFit('LAYOUT_TRUCK_TERBYTE', 'truck_ps', 'truck_terbyte_ps', 40, 88, {
    'terbyte',
})
addFit('LAYOUT_TRUCK_TOW', 'truck_ps', 'truck_mixer2_ps', 61, 115, {
    'mixer2',
})
addFit('LAYOUT_TRUCK_TOW', 'truck_ps', 'truck_scrap_ps', 71, 115, {
    'scrap', 'towtruck', 'towtruck3', 'towtruck4',
})
addFit('LAYOUT_TRUCK_VETIR', 'vetir_ps', 'vetir_ps', 38, 139, {
    'vetir',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_burrito3_ps', 5, 140, {
    'surfer', 'surfer2',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_burrito3_ps', 7, 139, {
    'burrito2',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_burrito3_ps', 8, 139, {
    'burrito3', 'burrito4',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_burrito3_ps', 9, 139, {
    'burrito',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_burrito3_ps', 58, 139, {
    'gburrito', 'gburrito2',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_burrito_ps', 104, 126, {
    'camper',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_policet3_ps', 8, 139, {
    'burrito5',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_poprpsamsaemsv450_ps', 5, 140, {
    'youga',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_poprpsamsaemsv450_ps', 24, 139, {
    'utillitruck3',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_poprpsamsaemsv450_ps', 44, 96, {
    'ambulance',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_ps', 5, 102, {
    'speedo',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_ps', 5, 103, {
    'speedo2',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_ps', 11, 140, {
    'paradise',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_ps', 12, 140, {
    'rumpo', 'rumpo2',
})
addFit('LAYOUT_VAN', 'van_ps', 'van_ps', 91, 140, {
    'pony2',
})
addFit('LAYOUT_VAN_APOCOLYPSE', 'riot_ps', 'riot_exact_boxville5_ps', 90, 141, {
    'boxville5',
})
addFit('LAYOUT_VAN_ARMORED', 'riot225_ps', 'riot225_insurgent2_ps', 88, 140, {
    'insurgent2',
})
addFit('LAYOUT_VAN_ARMORED', 'riot225_ps', 'riot225_ps', 88, 121, {
    'insurgent', 'insurgent3',
})
addFit('LAYOUT_VAN_BOXVILLE', 'riot_ps', 'riot_boxville_ps', 30, 142, {
    'boxville4',
})
addFit('LAYOUT_VAN_BOXVILLE', 'riot_ps', 'riot_boxville_ps', 31, 142, {
    'boxville2',
})
addFit('LAYOUT_VAN_BOXVILLE', 'riot_ps', 'riot_boxville_ps', 36, 142, {
    'boxville', 'boxville3', 'boxville6',
})
addFit('LAYOUT_VAN_BRUTUS', 'riot225_ps', 'riot225_brutus_ps', 10, 141, {
    'brutus', 'brutus2', 'brutus3',
})
addFit('LAYOUT_VAN_FRANKEN', 'franken_ps', 'franken_ps', 83, 133, {
    'btype2',
})
addFit('LAYOUT_VAN_FREECRAWLER', 'riot_ps', 'riot_freecrawler_ps', 3, 141, {
    'freecrawler',
})
addFit('LAYOUT_VAN_HALFTRACK', 'riot_ps', 'riot_freecrawler_ps', 8, 132, {
    'halftrack',
})
addFit('LAYOUT_VAN_JOURNEY', 'riot_ps', 'riot_boxville_ps', 41, 143, {
    'journey',
})
addFit('LAYOUT_VAN_JOURNEY2', 'riot_ps', 'riot_boxville_ps', 41, 143, {
    'journey2',
})
addFit('LAYOUT_VAN_KEITORA', 'vantight_ps', 'vantight_driftkeitora_ps', 4, 150, {
    'driftkeitora', 'keitora',
})
addFit('LAYOUT_VAN_MENACER', 'riot225_ps', 'riot225_menacer_ps', 6, 102, {
    'menacer',
})
addFit('LAYOUT_VAN_MULE', 'riot225_ps', 'riot225_cab_mule_ps', 13, 132, {
    'bertsmule', 'mule', 'mule2', 'mule3',
})
addFit('LAYOUT_VAN_MULE', 'riot225_ps', 'riot225_ps', 7, 138, {
    'utillitruck', 'utillitruck2',
})
addFit('LAYOUT_VAN_MULE', 'riot225_ps', 'riot225_trash_ps', 91, 127, {
    'benson', 'benson2',
})
addFit('LAYOUT_VAN_MULE4', 'riot225_ps', 'riot225_cab_mule_ps', 13, 132, {
    'mule4',
})
addFit('LAYOUT_VAN_MULE5', 'riot225_ps', 'riot225_cab_mule_ps', 13, 132, {
    'mule5',
})
addFit('LAYOUT_VAN_NIGHTSHARK', 'van_ps', 'van_burrito3_ps', 5, 138, {
    'nightshark',
})
addFit('LAYOUT_VAN_POLICET3', 'van_ps', 'van_policet3_ps', 7, 139, {
    'policet3',
})
addFit('LAYOUT_VAN_PONY', 'van_ps', 'van_ps', 91, 140, {
    'pony',
})
addFit('LAYOUT_VAN_ROOSEVELT', 'roosevelt_ps', 'roosevelt_ps', 4, 139, {
    'btype',
})
addFit('LAYOUT_VAN_ROOSEVELT2', 'franken_ps', 'franken_btype3_ps', 6, 141, {
    'btype3',
})
addFit('LAYOUT_VAN_RUMPO3', 'van_ps', 'rumpo3_std_ps', 12, 140, {
    'rumpo3',
})
addFit('LAYOUT_VAN_SLAMVAN', 'van_ps', 'van_policet3_ps', 91, 138, {
    'slamvan2',
})
addFit('LAYOUT_VAN_SPEEDO4', 'vantight_ps', 'vantight_speedo4_ps', 7, 140, {
    'speedo4', 'speedo5',
})
addFit('LAYOUT_VAN_TRASH', 'riot225_ps', 'riot225_ps', 9, 141, {
    'dloader',
})
addFit('LAYOUT_VAN_TRASH', 'riot225_ps', 'riot225_trash_ps', 67, 136, {
    'trash2',
})
addFit('LAYOUT_VAN_TRASH', 'riot225_ps', 'riot225_trash_ps', 81, 136, {
    'trash',
})
addFit('LAYOUT_VAN_VIVANITE', 'riot_ps', 'riot_ps', 0, 100, {
    'laufer',
})
addFit('LAYOUT_VAN_VIVANITE', 'riot_ps', 'riot_ps', 1, 140, {
    'vivanite', 'vivanite2',
})
addFit('LAYOUT_VAN_YOUGA3', 'riot_ps', 'riot_youga3_ps', 13, 140, {
    'youga3',
})
addFit('LAYOUT_VAN_YOUGA4', 'riot_ps', 'riot_freecrawler_ps', 0, 141, {
    'surfer3',
})
addFit('LAYOUT_VAN_YOUGA4', 'riot_ps', 'riot_youga3_ps', 14, 140, {
    'youga4', 'youga5',
})
addFit('PLEO_LAYOUT_STD_WARDEN', 'riot_ps', 'riot_freecrawler_ps', 31, 139, {
    'poprppolwarden',
})
addFit('SAMS_LAYOUT_VAN_AMBVAN', 'van_ps', 'van_poprpsamsvan_ps', 5, 141, {
    'poprpsamsvan',
})
addFit('SAMS_LAYOUT_VAN_SANDBULANCE', 'van_ps', 'van_ps', 15, 131, {
    'poprpsamssandbulance',
})
addFit('SAMS_LAYOUT_VAN_V450', 'van_ps', 'van_poprpsamsaemsv450_ps', 9, 132, {
    'poprpsamsaemsv450',
})
