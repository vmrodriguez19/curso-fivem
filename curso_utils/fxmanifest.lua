fx_version 'cerulean'
games { 'gta5' }
version '1.0.0'

author 'Papito'
description 'Libreria de utilidades de Papito'

client_scripts {
    'client/main.lua'
}

server_scripts {
    'server/main.lua'
}

shared_scripts {
    '@ox_lib/init.lua',
    'shared/utils.lua'
}