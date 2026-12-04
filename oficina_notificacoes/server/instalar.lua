-- Oficina Notificações - ligar no rsg-core e no ox_lib
--
-- O rsg-core e o ox_lib mostram os avisos deles com o visual deles. Para os avisos que
-- os OUTROS scripts mandam passarem a usar o visual da Oficina, os dois precisam de
-- 3 linhas que chamam este script. Os comandos abaixo (só no console do servidor) fazem isso:
--
--   notificacoes_instalar      coloca as linhas no rsg-core e no ox_lib (guarda uma cópia antes)
--   notificacoes_desinstalar   tira as linhas (volta tudo como era)
--
-- Depois de qualquer um dos dois, reinicie o servidor.
-- Se este script for desligado, o rsg-core e o ox_lib voltam a mostrar os avisos deles sozinhos.

local MARCA_INI = '-- [oficina_notificacoes] inicio (colocado pelo comando notificacoes_instalar)'
local MARCA_FIM = '-- [oficina_notificacoes] fim'

-- onde entra o gancho em cada recurso: depois da linha "ancora"
local ALVOS = {
    {
        recurso = 'rsg-core',
        arquivo = 'client/functions.lua',
        ancora  = 'if not data.title and not data.description then return end',
        gancho  = {
            "    if GetResourceState('oficina_notificacoes') == 'started' then",
            "        if pcall(function() exports['oficina_notificacoes']:Show(data) end) then return end",
            '    end',
        },
    },
    {
        recurso = 'ox_lib',
        arquivo = 'resource/interface/client/notify.lua',
        ancora  = 'function lib.notify(data)',
        gancho  = {
            "    if type(data) == 'table' and GetResourceState('oficina_notificacoes') == 'started' then",
            "        if pcall(function() exports['oficina_notificacoes']:Show(data) end) then return end",
            '    end',
        },
    },
}

local function log(cor, msg) print(('^%d[oficina_notificacoes]^7 %s'):format(cor, msg)) end

local function existe(recurso)
    local st = GetResourceState(recurso)
    return st ~= 'missing' and st ~= 'unknown'
end

-- 'ligado' | 'desligado' | 'sem_recurso' | 'sem_arquivo'
local function situacao(a)
    if not existe(a.recurso) then return 'sem_recurso' end
    local txt = LoadResourceFile(a.recurso, a.arquivo)
    if not txt then return 'sem_arquivo' end
    if txt:find('oficina_notificacoes', 1, true) then return 'ligado' end
    return 'desligado'
end

local function instalar(a)
    local st = situacao(a)
    if st == 'sem_recurso' then return log(8, ('%s: não está no servidor, pulei.'):format(a.recurso)) end
    if st == 'sem_arquivo' then return log(1, ('%s: não achei o arquivo %s.'):format(a.recurso, a.arquivo)) end
    if st == 'ligado' then return log(2, ('%s: já está ligado.'):format(a.recurso)) end

    local txt = LoadResourceFile(a.recurso, a.arquivo)
    local ini, fim = txt:find(a.ancora, 1, true)
    if not ini then
        return log(1, ('%s: esta versão é diferente e não achei onde colocar as linhas. Veja como fazer na mão na documentação do site.'):format(a.recurso))
    end
    local nl = txt:find('\r\n', 1, true) and '\r\n' or '\n'
    local quebra = txt:find('\n', fim, true)
    if not quebra then return log(1, ('%s: arquivo fora do esperado, não mexi.'):format(a.recurso)) end

    -- o bloco entra logo depois da linha da ancora
    local bloco = '    ' .. MARCA_INI .. nl .. table.concat(a.gancho, nl) .. nl .. '    ' .. MARCA_FIM .. nl
    local novo = txt:sub(1, quebra) .. bloco .. txt:sub(quebra + 1)

    if not SaveResourceFile(a.recurso, a.arquivo .. '.antes_oficina', txt, -1) then
        return log(1, ('%s: não consegui guardar a cópia de segurança, não mexi.'):format(a.recurso))
    end
    if not SaveResourceFile(a.recurso, a.arquivo, novo, -1) then
        return log(1, ('%s: não consegui salvar o arquivo (veja se a pasta não é só leitura).'):format(a.recurso))
    end
    log(2, ('%s: ligado. Cópia do original em %s.antes_oficina'):format(a.recurso, a.arquivo))
    return true
end

local function desinstalar(a)
    if not existe(a.recurso) then return end
    local txt = LoadResourceFile(a.recurso, a.arquivo)
    if not txt then return end
    local ini = txt:find(MARCA_INI, 1, true)
    if not ini then
        if txt:find('oficina_notificacoes', 1, true) then
            log(3, ('%s: as linhas foram colocadas na mão (sem a marca do instalador). Tire na mão se quiser.'):format(a.recurso))
        else
            log(8, ('%s: não tinha nada para tirar.'):format(a.recurso))
        end
        return
    end
    local _, fimMarca = txt:find(MARCA_FIM, ini, true)
    if not fimMarca then return log(1, ('%s: achei o começo mas não o fim do bloco, não mexi.'):format(a.recurso)) end
    local comeco = txt:sub(1, ini - 1):match('^(.*\n)[ \t]*$') or txt:sub(1, ini - 1)
    local depois = txt:sub(fimMarca + 1):gsub('^\r?\n', '', 1)
    local novo = comeco .. depois
    if SaveResourceFile(a.recurso, a.arquivo, novo, -1) then
        log(2, ('%s: linhas tiradas, voltou ao original.'):format(a.recurso))
        return true
    end
    log(1, ('%s: não consegui salvar o arquivo.'):format(a.recurso))
end

RegisterCommand('notificacoes_instalar', function(src)
    if src ~= 0 then return end
    local mudou = false
    for _, a in ipairs(ALVOS) do if instalar(a) then mudou = true end end
    if mudou then log(3, 'Pronto. Reinicie o SERVIDOR para valer (não só este script).') end
end, true)

RegisterCommand('notificacoes_desinstalar', function(src)
    if src ~= 0 then return end
    local mudou = false
    for _, a in ipairs(ALVOS) do if desinstalar(a) then mudou = true end end
    if mudou then log(3, 'Pronto. Reinicie o SERVIDOR para valer.') end
end, true)

-- ao ligar: diz se falta ligar no rsg-core / ox_lib
CreateThread(function()
    Wait(3000)
    local falta = {}
    for _, a in ipairs(ALVOS) do
        if situacao(a) == 'desligado' then falta[#falta + 1] = a.recurso end
    end
    if #falta == 0 then
        log(2, 'pronto.')
    else
        log(3, ('pronto, mas o %s ainda mostra os avisos com o visual antigo.'):format(table.concat(falta, ' e o ')))
        log(3, 'Para ligar: digite notificacoes_instalar aqui no console e reinicie o servidor.')
    end
end)
