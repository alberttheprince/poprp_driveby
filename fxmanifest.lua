fx_version 'cerulean'
game 'gta5'

name 'poprp_driveby'
author 'PopcornRP'
description 'Front and rear passenger window leans with native seat-specific weapon grips'
version '1.1.0'
license 'GPL-3.0-only'

dependency '/onesync'

files { 'data/clip_sets.xml' }
data_file 'CLIP_SETS_FILE' 'data/clip_sets.xml'

client_scripts {
    'config.lua',
    'data/front_passenger_fits.lua',
    'client/runtime.lua',
    'client/controls.lua',
    'client/trace.lua',
    'client/aim.lua',
    'client/hint.lua',
    'client/observers.lua',
    'client/main.lua',
}

server_script 'server/main.lua'
