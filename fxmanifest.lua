fx_version 'cerulean'
game 'gta5'

author 'AU PRO Script'
description 'Advanced AU System'
version '2.0.0'

shared_script 'config.lua'

ui_page 'html/index.html'
shared_script '@ox_lib/init.lua'
files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
    'html/au_bg.png'
}

client_script 'client.lua'
server_script 'server.lua'
