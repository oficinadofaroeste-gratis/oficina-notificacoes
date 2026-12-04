<p align="center"><img src="banner.webp" alt="Oficina Do Faroeste"></p>

# Oficina Notificações

Avisos com a cara do velho oeste, **grátis** e **sem chave**, da **Oficina Do Faroeste**. Funciona em **RSG Core** e **VORP Core**.

Site: **https://oficinadofaroeste.shop**

## O que tem

- Visual velho oeste
- 4 tipos: **sucesso**, **erro**, **atenção** e **aviso**
- Som em cada tipo
- 8 posições na tela
- Funciona com os scripts que você já tem: um comando liga no rsg-core e no ox_lib e os avisos passam a usar o visual novo
- Grátis e sem chave

## Download

- Botão verde **Code → Download ZIP**, aqui em cima, ou
- aba **[Releases](../../releases/latest)** → `oficina_notificacoes.zip`

## Como instalar

1. Coloque a pasta `oficina_notificacoes` em `resources` (não mude o nome).
2. No `server.cfg`, logo depois do core da sua cidade:
   ```cfg
   ensure oficina_notificacoes
   ```
3. Reinicie o servidor.
4. **Ligue no rsg-core e no ox_lib** (uma vez só): no console do servidor digite
   ```
   notificacoes_instalar
   ```
   e reinicie o servidor de novo. Ele coloca 3 linhas no `rsg-core` e no `ox_lib` para os avisos dos seus scripts passarem a usar o visual novo, e guarda uma cópia do original (`.antes_oficina`).
   Para voltar como era: `notificacoes_desinstalar` e reinicie.
5. Para ver como fica, digite **`/testenotificacao`** no jogo (aparece só na sua tela).

> Ao ligar o servidor, o console avisa se o rsg-core ou o ox_lib ainda não foram ligados.
> Atualizou o rsg-core ou o ox_lib? Rode `notificacoes_instalar` de novo.

## Comandos

| Comando | Onde | O que faz |
|---|---|---|
| `notificacoes_instalar` | console | Liga no rsg-core e no ox_lib (guarda cópia do original) |
| `notificacoes_desinstalar` | console | Tira as linhas e volta como era |
| `/testenotificacao` | jogo | Mostra um exemplo de cada tipo, só na sua tela |

## Ajustes (`config.lua`)

| Ajuste | O que muda |
|---|---|
| `Config.Position` | Onde aparece: `top-right`, `top-left`, `top`, `bottom-right`, `bottom-left`, `bottom`, `center-right`, `center-left` |
| `Config.Duration` | Quanto tempo fica na tela (milissegundos) |
| `Config.MaxVisible` | Quantas aparecem juntas |
| `Config.Sound` | Liga ou desliga o som |
| `Config.Labels` | Texto pequeno em cima de cada tipo |
| `Config.TestCommand` | Nome do comando de teste (deixe `''` para desligar) |

## Usar no seu script

```lua
exports['oficina_notificacoes']:Notify({ title = 'Saque', description = 'Você achou pão', type = 'success' })
exports['oficina_notificacoes']:Notify('Saque', 'Você achou pão', 'success', 5000)
```
Tipos: `success`, `error`, `warning`, `inform`.

## Suporte

No Discord da Oficina Do Faroeste (link no site).

## Licença

Este script é da **Oficina Do Faroeste** e usa a licença **[CC BY-NC-SA 4.0](LICENSE)** (Creative Commons, uso não comercial).

- ✅ Pode usar de graça no seu servidor
- ✅ Pode mudar para a sua cidade
- ✅ Pode repassar, **dando o crédito** à Oficina Do Faroeste e mantendo esta mesma licença
- ❌ **Não pode vender**, revender nem colocar dentro de scripts pagos

Texto completo: [LICENSE](LICENSE) · https://creativecommons.org/licenses/by-nc-sa/4.0/deed.pt-br

---

Script gratuito: **proibido vender, revender ou colocar dentro de scripts pagos.**
Red Dead Redemption 2 pertence à Rockstar Games. Projeto sem ligação oficial com ela.
