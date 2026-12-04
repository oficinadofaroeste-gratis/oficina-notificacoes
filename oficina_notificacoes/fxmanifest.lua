fx_version 'cerulean'
rdr3_warning 'I acknowledge that this is a prerelease build of RedM, and I am aware my resources *will* become incompatible once RedM ships.'
game 'rdr3'
lua54 'yes'

name 'oficina_notificacoes'
author 'Oficina Do Faroeste'
description 'Notificações e alertas no estilo velho oeste. Grátis, sem chave. Substitui as notificações do rsg-core e do ox_lib (comando notificacoes_instalar).'
version '1.1.0'

shared_script 'config.lua'
client_script 'client/main.lua'
server_script 'server/instalar.lua'

ui_page 'html/index.html'
files {
    'html/index.html',
    'html/style.css',
    'html/script.js',
}
