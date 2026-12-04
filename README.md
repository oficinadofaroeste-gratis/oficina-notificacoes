<p align="center"><img src="banner.webp" alt="Oficina Notificações"></p>

<h1 align="center">🔔 Oficina Notificações</h1>

<p align="center">
  <b>Avisos com a cara do velho oeste</b>, com som e no canto da tela que você escolher.<br>
  <i>Western-style notifications for RedM (RSG Core and VORP). Hooks into rsg-core and ox_lib with one console command.</i>
</p>

<p align="center">
  <img src="https://img.shields.io/badge/RedM-cerulean-b9781f?style=for-the-badge" alt="RedM">
  <img src="https://img.shields.io/badge/RSG_Core-✔-2e7d32?style=for-the-badge" alt="RSG Core">
  <img src="https://img.shields.io/badge/VORP_Core-✔-2e7d32?style=for-the-badge" alt="VORP Core">
  <img src="https://img.shields.io/badge/versão-1.1.0-e8a93c?style=for-the-badge" alt="Versão 1.1.0">
  <img src="https://img.shields.io/badge/grátis-sem_chave-c8432f?style=for-the-badge" alt="Grátis">
  <img src="https://img.shields.io/badge/licença-CC_BY--NC--SA_4.0-555?style=for-the-badge" alt="Licença CC BY-NC-SA 4.0">
</p>

<p align="center">
  <a href="https://oficinadofaroeste.shop/scripts/oficina-notificacoes/">🌐 Site</a> ·
  <a href="https://oficinadofaroeste.shop/docs/oficina-notificacoes/">📚 Documentação</a> ·
  <a href="../../releases/latest">⬇️ Baixar</a> ·
  <a href="https://discord.gg/xFrQa5n6sv">💬 Discord</a>
</p>

---

## 🛠️ Requisitos

| Precisa de | Para quê |
|---|---|
| 🤠 **rsg-core** ou **vorp_core** | o core da sua cidade |
| ⚙️ **ox_lib** | opcional: se estiver na cidade, os avisos dele também mudam |

## ✨ O que tem

### 🎨 Visual velho oeste
- **4 tipos**, cada um com cor e som: ✅ sucesso · ❌ erro · ⚠️ atenção · ℹ️ aviso
- **8 posições** na tela: cantos, topo, base e laterais
- Ícone do Font Awesome em cada aviso (opcional)
- Os mais velhos somem sozinhos quando passa do limite na tela

### 🔌 Liga nos avisos que a cidade já usa
- Um comando no console (`notificacoes_instalar`) coloca **3 linhas** no **rsg-core** e no **ox_lib**
- A partir daí, **todos os scripts** que usam os avisos deles passam a mostrar o visual novo
- Guarda uma **cópia do original** (`.antes_oficina`) e tem o comando para **desfazer**
- Se a versão do seu core for diferente, ele **não mexe em nada** e avisa no console
- Desligou o script? O rsg-core e o ox_lib voltam a mostrar os avisos deles sozinhos

### 🧑‍💻 Para os seus scripts
- Export no cliente e evento a partir do servidor
- Aceita os dois jeitos de escrever: tabela ou texto curto

## 📂 Instalação

1. Baixe o **[oficina_notificacoes.zip](../../releases/latest)** e extraia.
2. Coloque a pasta `oficina_notificacoes` em `resources` (não mude o nome).
3. No `server.cfg`, logo depois do core:
   ```cfg
   ensure rsg-core              # ou vorp_core
   ensure oficina_notificacoes
   ```
4. Reinicie o servidor.
5. **Ligue no rsg-core e no ox_lib** (uma vez só). No console do servidor:
   ```
   notificacoes_instalar
   ```
   e reinicie o servidor de novo.
6. No jogo, digite **`/testenotificacao`** para ver os 4 tipos. 🎉

> 💡 Ao ligar o servidor, o console avisa se ainda falta ligar no rsg-core ou no ox_lib.
> Atualizou o rsg-core ou o ox_lib? Rode `notificacoes_instalar` de novo.

## 🎮 Comandos

| Comando | Onde | O que faz |
|---|---|---|
| `notificacoes_instalar` | console | Liga no rsg-core e no ox_lib (guarda cópia do original) |
| `notificacoes_desinstalar` | console | Tira as linhas e volta como era |
| `/testenotificacao` | jogo | Mostra um exemplo de cada tipo, só na sua tela |

## ⚙️ Configuração (`config.lua`)

```lua
Config.Position   = 'top-right' -- top-right | top-left | top | bottom-right | bottom-left | bottom | center-right | center-left
Config.Duration   = 5000        -- tempo na tela (ms) quando o script não diz
Config.MaxVisible = 5           -- quantas aparecem juntas
Config.Sound      = true        -- toca som ao aparecer

Config.Labels = {               -- texto pequeno em cima de cada tipo
    success = 'Sucesso',
    error   = 'Erro',
    warning = 'Atenção',
    inform  = 'Aviso',
}

Config.TestCommand = 'testenotificacao' -- '' desliga o comando de teste
```

## 🧑‍💻 Usar no seu script

```lua
-- no cliente (tabela)
exports['oficina_notificacoes']:Notify({
    title       = 'Saque',
    description = 'Você achou pão',
    type        = 'success',   -- success | error | warning | inform
    duration    = 5000,        -- opcional
})

-- no cliente (curto)
exports['oficina_notificacoes']:Notify('Banco', 'Dinheiro insuficiente', 'error', 5000)

-- do servidor para um jogador
TriggerClientEvent('oficina_notificacoes:notify', source, {
    title = 'Xerife', description = 'Você está sendo procurado.', type = 'warning'
})
```

### 🏷️ Campos do aviso

| Campo | O que faz |
|---|---|
| `title` | Título (pode ficar sem) |
| `description` | O texto do aviso |
| `type` | `success`, `error`, `warning` ou `inform` (também aceita `primary`, `info`, `warn`) |
| `duration` | Tempo na tela, em milissegundos |
| `icon` | Ícone Font Awesome, ex.: `'fa-solid fa-horse'` ou só `'horse'` |
| `position` | Muda o canto só deste aviso |
| `sound` | `false` tira o som; `{ name = ..., set = ... }` toca outro |

## ❓ Problemas comuns

<details><summary><b>O /testenotificacao fica bonito, mas os avisos da cidade continuam antigos</b></summary>

Falta ligar no rsg-core e no ox_lib: rode `notificacoes_instalar` no console e reinicie o servidor inteiro.
</details>

<details><summary><b>O console diz que não achou onde colocar as linhas</b></summary>

A sua versão do rsg-core ou do ox_lib é diferente. Nada foi mexido. Veja como colar na mão na [documentação](https://oficinadofaroeste.shop/docs/oficina-notificacoes/).
</details>

<details><summary><b>Quero voltar como era</b></summary>

Rode `notificacoes_desinstalar` e reinicie. A cópia do original também fica ao lado de cada arquivo (`.antes_oficina`).
</details>

## 🤝 Créditos

- **Oficina Do Faroeste**: código, visual e ideia
- Sons: os do próprio jogo
- Ícones: **Font Awesome**

## 📜 Licença

**[CC BY-NC-SA 4.0](LICENSE)** (Creative Commons, uso não comercial).

- ✅ Pode usar de graça no seu servidor
- ✅ Pode mudar para a sua cidade
- ✅ Pode repassar, **dando o crédito** à Oficina Do Faroeste e mantendo esta mesma licença
- ❌ **Não pode vender**, revender nem colocar dentro de scripts pagos

<sub>Red Dead Redemption 2 pertence à Rockstar Games. Projeto sem ligação oficial com ela.</sub>
