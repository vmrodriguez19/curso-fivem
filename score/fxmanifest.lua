fx_version 'cerulean'
games { 'gta5' }
lua54 'yes'

author 'Papito'
description 'Para saber cuantos jugadores hay conectados.'
client_scripts {
    'client.lua'
}

server_scripts {
    'server.lua'
}

shared_scripts {
    '@ox_lib/init.lua'
}