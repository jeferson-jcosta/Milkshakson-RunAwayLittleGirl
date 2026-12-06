# 🏃 Milkshakson - Run Away Little Girl

> ***"Run away, little girl!"*** A **rearview mirror** that shows the mobs still chasing you when you flee — plus a **fishing assistant** with Nat Pagle, lure and skill-up alerts. For WoW: Forever.

![WoW: Forever](https://img.shields.io/badge/WoW-Forever%201.60.1-orange) ![License: MIT](https://img.shields.io/badge/license-MIT-blue) ![Languages](https://img.shields.io/badge/lang-English%20%7C%20Portugu%C3%AAs-green)

## 🪞 Rearview mirror
- When the game's **low-health warning** fires while you flee, a mirror shows the mobs still chasing you: 3D model, name, health bar, *on you*.
- The Big Bad Wolf's line when it appears, your character's laugh when you **get away** — also when you run from a real fight without low health (not after mere aggro) (all optional).

## 🎣 Fishing assistant
- **Nat Pagle** (animated) and your pole in the middle of the screen while a pole is equipped and you are **not fishing** — so you never fight with a fishing pole.
- **Warning sound** in combat or after a minute without fishing (horn, alarm, raid warning or spoken).
- **No lure!** while you fish without a lure on the pole.
- **Re-equip button** under the pole: shows the weapons you had before; one click puts them back (in combat too).
- **Skill up:** the new level rises in blue from the middle of the screen (professions, fishing only, or every skill).

## 🎨 Your way
- Move and resize the mirror, Nat and the pole; **Alliance / Horde** colors; **What's new** after each update; English and Português.

> Requires enemy nameplates for the mirror (default key `V`).

## 🤝 Fair play
This addon follows the game's rules: it only shows what the game already tells you, and every action needs your own click. No automation, no unfair advantage: play fair and respect the other players.

## ⌨️ Commands
| Command | |
| --- | --- |
| `/rv` (`/mrv`, `/runaway`) | status and help |
| `/rv test` | preview with your target |
| `/rv config` | options |

Every command is also a button in the addon's window or options page (Options > AddOns > Milkshakson).

## 🔌 Optional integrations
None needed (uses the game's own sounds and models). Everything works with the game alone.

## 📦 Install
CurseForge app, or download the zip from [Releases](../../releases) and extract it into `World of Warcraft\_forever_\Interface\AddOns`.

---

## 🇧🇷 Português (Brasil)

***"Corre, garotinha!"*** Um **retrovisor** que mostra os mobs que ainda te perseguem quando você foge — e um **assistente de pesca** com o Nat Pagle, aviso de isca e de skill. Para o WoW: Forever.

### 🪞 Retrovisor
- Quando o **aviso de vida baixa** do jogo dispara enquanto você foge, um espelho mostra os mobs que ainda te perseguem: modelo 3D, nome, vida, *em você*.
- A fala do Lobo Mau quando aparece e a risada do seu personagem quando você **escapa** — também quando você foge de uma luta de verdade sem vida baixa (não por só puxar aggro) (opcionais).

### 🎣 Assistente de pesca
- **Nat Pagle** (animado) e a sua vara no meio da tela com a vara equipada e **sem pescar** — para nunca lutar de vara na mão.
- **Aviso sonoro** em combate ou depois de um minuto sem pescar (corneta, alarme, aviso de raide ou falado).
- **Sem isca!** enquanto você pesca sem isca na vara.
- **Botão de reequipar** sob a vara: mostra as armas que você usava antes; um clique as recoloca (em combate também).
- **Habilidade subiu:** o novo nível sobe em azul do meio da tela (profissões, só pesca, ou todas).

### 🎨 Do seu jeito
- Mova e redimensione o espelho, o Nat e a vara; cores da **Aliança / Horda**; **Novidades** a cada atualização; inglês e português.

> O espelho precisa das placas de nome inimigas (tecla padrão `V`).

### 🤝 Jogo limpo
Este addon segue as regras do jogo: só mostra o que o próprio jogo já informa, e toda ação precisa do seu clique. Sem automação, sem vantagem injusta: jogue limpo e respeite os outros jogadores.

**Comandos:** `/rv` (`/mrv`, `/runaway`) status e ajuda · `/rv test` prévia com o seu alvo · `/rv config` opções

---

**More Milkshakson addons for WoW: Forever / Mais addons Milkshakson:** Ready Quests, Phone, Ninjas, Rivals, Trader.

MIT License · by JJC

## 🌐 Translation packs

English and Portuguese come with the addon (Options > Language; Auto follows your game client). Another language can come from a separate addon, without changing this one: it fills

```lua
MilkshaksonLocalePacks = MilkshaksonLocalePacks or {}
MilkshaksonLocalePacks["Milkshakson-RunAwayLittleGirl"] = MilkshaksonLocalePacks["Milkshakson-RunAwayLittleGirl"] or {}
MilkshaksonLocalePacks["Milkshakson-RunAwayLittleGirl"].deDE = { _name = "Deutsch", --[[ keys of Locales/enUS.lua ]] }
```

Missing keys stay in English. Named `Milkshakson-Translations`, it loads before the addon. Names of the game's things (zones, dungeons, items) always come from the game, in your client's language.
