fx_version 'cerulean'
game 'gta5'

author 'thirst aka programmernb-ctrl'
description 'a boilerplate using vue + tailwind & shadcn/ui'
version '1.0.0'

shared_scripts {
    'config.lua',
    '@ox_lib/init.lua'
}

client_scripts {
    'client/cl_*.lua',
}

server_script 'server/sv_main.lua'

files {
    'web/build/**/*',
    'web/build/*'
}

ui_page 'web/build/index.html'