-- Oficina Notificações: ajustes. Script livre, sem chave: pode usar e doar à vontade.
Config = {}

-- Onde aparece: top-right | top-left | top | bottom-right | bottom-left | bottom | center-right | center-left
Config.Position = 'top-right'

-- Quanto tempo fica na tela (em milissegundos) quando o script não diz
Config.Duration = 5000

-- Quantas aparecem juntas no mesmo canto (as mais velhas somem)
Config.MaxVisible = 5

-- Toca um som quando aparece
Config.Sound = true

-- Escrita pequena em cima do título de cada tipo
Config.Labels = {
    success = 'Sucesso',
    error   = 'Erro',
    warning = 'Atenção',
    inform  = 'Aviso',
}

-- Sons de cada tipo (nome, grupo)
Config.Sounds = {
    success = { 'PURCHASE', 'HUD_SHOP_SOUNDSET' },
    error   = { 'UNAFFORDABLE', 'Ledger_Sounds' },
    warning = { 'INFO', 'HUD_SHOP_SOUNDSET' },
    inform  = { 'INFO', 'HUD_SHOP_SOUNDSET' },
}

-- Comando para ver como fica (cada jogador vê só na tela dele). Deixe '' para desligar.
Config.TestCommand = 'testenotificacao'
