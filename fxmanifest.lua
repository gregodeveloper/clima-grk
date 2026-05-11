fx_version 'cerulean'
game 'gta5'

author 'GrK ~grego+top!'
description 'Sistema de Clima Real com NUI e GlobalState'
version '0.0.1'

ui_page 'nui/index.html'

files {
    'nui/index.html',
    'nui/style.css',
    'nui/script.js'
}

shared_script 'config.lua'
server_script {
    '@vrp/lib/Utils.lua',
    'server.lua'
}
client_script 'client.lua'