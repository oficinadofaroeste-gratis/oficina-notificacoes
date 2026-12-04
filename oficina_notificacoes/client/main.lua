-- Oficina Notificações
-- Mostra as notificações do servidor no estilo velho oeste.
-- O rsg-core e o ox_lib mandam para cá quando este script está ligado;
-- se ele for desligado, os dois voltam a mostrar as notificações deles.
--
-- Como usar em qualquer script:
--   exports['oficina_notificacoes']:Notify({ title = 'Saque', description = 'Você achou pão', type = 'success' })
--   exports['oficina_notificacoes']:Notify('Saque', 'Você achou pão', 'success', 5000)
--   TriggerClientEvent('oficina_notificacoes:notify', src, { title = '...', description = '...', type = 'error' })

local TYPES = {
    primary = 'inform', inform = 'inform', info = 'inform',
    success = 'success', error = 'error',
    warning = 'warning', warn = 'warning',
}

local function asText(v)
    if v == nil then return nil end
    v = tostring(v)
    if v == '' then return nil end
    return v
end

-- aceita tabela (jeito ox_lib/rsg-core) ou (titulo, texto, tipo, tempo, icone) ou (texto, tipo, tempo)
local function normalize(a, b, c, d, e)
    if type(a) == 'table' then return a end
    if type(b) == 'table' then return b end
    if type(b) == 'string' and TYPES[b] and (c == nil or type(c) == 'number') then
        return { description = a, type = b, duration = c }
    end
    return { title = a, description = b, type = c, duration = d, icon = e }
end

local function Show(a, b, c, d, e)
    local data = normalize(a, b, c, d, e)
    local title, desc = asText(data.title), asText(data.description)
    if not title and not desc then return end
    local nType = TYPES[data.type or data.status] or 'inform'

    local icon = data.icon
    if type(icon) == 'table' then icon = ('fa-%s fa-%s'):format(icon[1] or 'solid', icon[2] or 'info') end
    if type(icon) == 'string' and not icon:find('fa-', 1, true) then icon = 'fa-solid fa-' .. icon end

    SendNUIMessage({
        action = 'notify',
        data = {
            id = data.id and tostring(data.id) or nil,
            title = title,
            description = desc,
            type = nType,
            label = Config.Labels[nType],
            duration = tonumber(data.duration) or Config.Duration,
            icon = type(icon) == 'string' and icon or nil,
            position = data.position or Config.Position,
            max = Config.MaxVisible,
        }
    })

    local sound = data.sound
    if sound == nil then sound = Config.Sound end
    if type(sound) == 'table' and sound.name then
        PlaySoundFrontend(sound.name, sound.set, true, 0)
    elseif sound then
        local s = Config.Sounds[nType]
        if s then PlaySoundFrontend(s[1], s[2], true, 0) end
    end
end

exports('Show', Show)
exports('Notify', Show)
RegisterNetEvent('oficina_notificacoes:notify', Show)

if Config.TestCommand and Config.TestCommand ~= '' then
    RegisterCommand(Config.TestCommand, function() CreateThread(function()
        Show({ title = 'Saque', description = 'Você encontrou Pãozinho', type = 'success' })
        Wait(400)
        Show({ title = 'Banco', description = 'Dinheiro insuficiente para essa compra.', type = 'error' })
        Wait(400)
        Show({ title = 'Xerife', description = 'Você está sendo procurado em Valentine.', type = 'warning' })
        Wait(400)
        Show({ title = 'Estábulo', description = 'Seu cavalo está descansado.', type = 'inform', icon = 'fa-solid fa-horse' })
        Wait(400)
        Show('Só o texto, sem título.', 'inform')
    end) end, false)
end
