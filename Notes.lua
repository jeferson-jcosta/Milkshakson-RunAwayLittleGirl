-- Release notes shown once after an update (MilkshaksonUI:WhatsNew) and by the
-- "What's new" button in Options. Newest first; en = English, pt = Portuguese.
-- At each release: add the new version on top (from CHANGELOG.md).
local ADDON, ns = ...

ns.NOTES = {
    { v = "2.9.3",
      en = {
        "**Options in tabs:** the settings page is grouped by subject instead of one long page; the open tab is kept when you change the language.",
      },
      pt = {
        "**Opções em abas:** a página de configurações fica agrupada por assunto, em vez de uma página longa; a aba aberta continua ao trocar o idioma.",
      } },
    { v = "2.9.2",
      en = {
        "**Translation packs:** a separate addon can add a new language; the language picker lists it.",
      },
      pt = {
        "**Pacotes de tradução:** um addon separado pode adicionar um idioma novo; o seletor de idioma mostra ele.",
      } },
    { v = "2.9.1",
      en = {
        "**Laugh when you run from a fight:** without low health your character now laughs only after a real fight (a mob hit you or you attacked) that you ran away from, not when you just pulled aggro running by and the mob gave up. The original laugh (low health warning + you got away) is unchanged.",
      },
      pt = {
        "Correção: **rir quando você foge de uma luta:** sem vida baixa seu personagem agora só ri depois de uma luta de verdade (um mob te acertou ou você atacou) da qual você fugiu, não quando você só passou puxando o aggro e o mob desistiu. A risada original (aviso de vida baixa + você escapou) continua igual.",
      } },
    { v = "2.9.0",
      en = {
        "**Re-equip your weapons:** while the fishing pole is equipped, a button under the pole icon shows the weapons you had before (remembered per character). One click puts them back, in combat too. Options > Fishing (on).",
      },
      pt = {
        "**Reequipar suas armas:** com a vara de pesca equipada, um botão sob o ícone da vara mostra as armas que você usava antes (guardadas por personagem). Um clique as recoloca, em combate também. Opções > Pesca (ligado).",
      } },
    { v = "2.8.0",
      en = {
        "**Laugh after every chase** (Options, on by default): your character also laughs when you run away from mobs and they give up on you, even when your health was not low. Not when you kill them or die.",
        "**Game freeze with Nat Pagle** (\"C stack overflow\" when starting or stopping fishing): it no longer loops.",
      },
      pt = {
        "**Rir depois de toda perseguição** (Opções, ligado por padrão): seu personagem também ri quando você foge dos mobs e eles desistem, mesmo sem vida baixa. Não quando você os mata ou morre.",
        "Correção: **travamento com o Nat Pagle** (\"C stack overflow\" ao começar ou parar de pescar): não entra mais em loop.",
      } },
    { v = "2.7.0",
      en = {
        "**Theme switch on the mirror** (in test / move mode): Alliance / Horde, right click back to your faction.",
        "**Windows fit your monitor** on smaller screens.",
        "**What's new** window redesigned.",
      },
      pt = {
        "**Troca de tema no espelho** (no modo teste / mover): Aliança / Horda, botão direito volta à sua facção.",
        "**Janelas cabem no monitor** em telas menores.",
        "Janela de **novidades** redesenhada.",
      } },
    { v = "2.6.1",
      en = {
        "**Fair play notice** in Options and About: the addon follows the game's rules and every action needs your own click.",
      },
      pt = {
        "**Aviso de fair play** nas Opções e no Sobre: o addon segue as regras do jogo e toda ação precisa do seu clique.",
      } },
    { v = "2.6.0",
      en = {
        "**No lure?** While you fish with no lure on the pole, a pulsing lure icon with **No lure!** shows where the pole icon sits.",
        "**Alliance / Horde colors** for the mirror window — Options > Appearance.",
      },
      pt = {
        "**Sem isca?** Enquanto você pesca sem isca na vara, um ícone de isca pulsando com **Sem isca!** aparece onde fica o ícone da vara.",
        "**Cores da Aliança / Horda** na janela do espelho — Opções > Aparência.",
      } },
    { v = "2.5.0",
      en = {
        "**Fishing**: Nat Pagle and the fishing pole in the middle of the screen while a pole is equipped and you are not fishing (hidden while you fish).",
        "**Fishing pole warning**: in combat, or a minute without fishing, a warning sound (horn, alarm, raid warning or spoken).",
        "Nat and the pole can be moved and resized (untick “Lock”).",
        "**Skill up**: the new level rises in blue from the middle of the screen. Professions / fishing only / all skills / off.",
        "**What's new** popup after an update (this window), also from Options.",
      },
      pt = {
        "**Pesca**: Nat Pagle e a vara no meio da tela com a vara equipada e sem pescar (somem enquanto você pesca).",
        "**Aviso da vara**: em combate, ou um minuto sem pescar, toca um aviso (corneta, alarme, aviso de raide ou falado).",
        "Nat e a vara podem ser movidos e redimensionados (desmarque “Travar”).",
        "**Habilidade subiu**: o novo nível sobe em azul do meio da tela. Profissões / só pesca / todas / desligado.",
        "Janela de **novidades** depois de atualizar (esta), também pelas Opções.",
      } },
    { v = "2.4.2",
      en = {
        "Options: “Buy me a coffee” at the top of the page.",
      },
      pt = {
        "Opções: “Me pague um café” no topo da página.",
      } },
}

local function Version()
    local get = (C_AddOns and C_AddOns.GetAddOnMetadata) or GetAddOnMetadata
    return get and get(ADDON, "Version") or "?"
end

function ns:ShowWhatsNew(force)
    local UI = MilkshaksonUI
    if not (UI and UI.WhatsNew) then return end
    UI:WhatsNew({ title = "Run Away Little Girl", addon = ADDON, accent = ns.Theme and ns.Theme:Get().accent, version = Version(), notes = ns.NOTES,
        db = RunAwayLittleGirlDB, lang = ns.localeCode, force = force })
end

-- Options > About: the addon's description (About.lua, same text as the README / CurseForge page)
function ns:ShowAbout()
    local UI = MilkshaksonUI
    if not (UI and UI.About and ns.ABOUT) then return end
    UI:About({ title = "Run Away Little Girl", addon = ADDON, accent = ns.Theme and ns.Theme:Get().accent, version = Version(), about = ns.ABOUT, lang = ns.localeCode })
end

local f = CreateFrame("Frame")
f:RegisterEvent("PLAYER_ENTERING_WORLD")
f:SetScript("OnEvent", function()
    f:UnregisterAllEvents()
    ns:ShowWhatsNew(false)
end)
