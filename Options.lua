-- Options panel: Options > AddOns > Milkshakson > Run Away Little Girl
local _, ns = ...
local L = ns.L

function ns:BuildOptions(db)
    local UI = MilkshaksonUI
    if not UI then return end

    local root = UI:NewPanel("Run Away Little Girl", L.CFG_DESC)
    if UI.FairPlay then UI:FairPlay(root, ns.localeCode) end -- fair play notice (all Milkshakson addons)
    -- settings grouped in tabs (lib v16; older lib: one long page with sections)
    local function Tab(name, section)
        if UI.Tab then return UI:Tab(root, name) end
        UI:Section(root, section or name)
        return root
    end

    local p = Tab(L.CFG_ACTIVATION)
    UI:Note(p, L.CFG_TRIGGER)
    UI:Check(p, L.CFG_RUNNING, L.CFG_RUNNING_TIP, function() return db.requireRunning end, function(v) db.requireRunning = v end)
    UI:Slider(p, L.CFG_SECS, 0, 10, 0.5, "%.1f s", function() return db.secs end, function(v) db.secs = v end, L.CFG_SECS_TIP)
    UI:Check(p, L.CFG_SOUND, L.CFG_SOUND_TIP, function() return db.sound end, function(v) db.sound = v end)
    UI:Buttons(p, { { L.CFG_WOLF_TRY, function() if ns.PlayWolf then ns.PlayWolf() end end } })
    UI:Check(p, L.CFG_LAUGH, L.CFG_LAUGH_TIP, function() return db.escapeLaugh end, function(v) db.escapeLaugh = v end)
    UI:Check(p, L.CFG_LAUGH_ALWAYS, L.CFG_LAUGH_ALWAYS_TIP, function() return db.alwaysLaugh end, function(v) db.alwaysLaugh = v end)
    UI:Buttons(p, { { L.CFG_LAUGH_TRY, function() if ns.PlayLaugh then ns.PlayLaugh() end end } })

    p = Tab(L.CFG_MIRROR)
    UI:Check(p, L.CFG_LOCKED, L.CFG_LOCKED_TIP, function() return db.locked end, function(v) if ns.SetLocked then ns.SetLocked(v) end end)
    UI:Buttons(p, {
        { L.CFG_MOVE, function() SlashCmdList.RUNAWAYLITTLEGIRL("move") end, L.MOVE_ON },
        { function() return ns.IsTesting and ns.IsTesting() and L.CFG_STOP_TEST or L.CFG_TEST end,
          function() SlashCmdList.RUNAWAYLITTLEGIRL("test") end, L.TEST_ON },
        { L.CFG_RESET, function() SlashCmdList.RUNAWAYLITTLEGIRL("reset") end },
    })

    p = Tab(L.CFG_FISHING)
    UI:Check(p, L.CFG_FISHING_NAT, L.CFG_FISHING_NAT_TIP, function() return db.fishingNat end,
        function(v) db.fishingNat = v; if ns.UpdateFishing then ns.UpdateFishing() end end)
    UI:Check(p, L.CFG_FISHING_ICON, L.CFG_FISHING_ICON_TIP, function() return db.fishingIcon end,
        function(v) db.fishingIcon = v; if ns.UpdateFishing then ns.UpdateFishing() end end)
    UI:Check(p, L.CFG_FISHING_REEQUIP, L.CFG_FISHING_REEQUIP_TIP, function() return db.fishingReequip end,
        function(v) db.fishingReequip = v; if ns.SyncReequip then ns.SyncReequip() end end)
    UI:Check(p, L.CFG_FISHING_LURE, L.CFG_FISHING_LURE_TIP, function() return db.fishingLure end,
        function(v) db.fishingLure = v; if ns.UpdateLure then ns.UpdateLure() end end)
    UI:Check(p, L.CFG_FISHING_LOCK, L.CFG_FISHING_LOCK_TIP, function() return db.fishingLocked end,
        function(v) db.fishingLocked = v; if ns.UpdateFishing then ns.UpdateFishing() end end)
    UI:Buttons(p, { { L.CFG_FISHING_RESET, function() if ns.FishingResetPosition then ns.FishingResetPosition() end end } })
    UI:Check(p, L.CFG_FISHING_IDLE, L.CFG_FISHING_IDLE_TIP, function() return db.fishingIdle end, function(v) db.fishingIdle = v end)
    UI:Note(p, L.CFG_FISHING_SOUND)
    UI:Radio(p, { { "failed", L.SOUND_FAILED }, { "alarm", L.SOUND_ALARM }, { "raid", L.SOUND_RAID }, { "speak", L.SOUND_SPEAK } },
        function() return db.fishingSound or "failed" end,
        function(v) db.fishingSound = v; if ns.FishingIdleWarn then ns.FishingIdleWarn() end end)
    UI:Buttons(p, {
        { L.CFG_FISHING_IDLE_TRY, function() if ns.FishingIdleWarn then ns.FishingIdleWarn() end end },
        { L.CFG_FISHING_TEST, function() if ns.FishingTest then ns.FishingTest() end end },
    })

    UI:Section(p, L.CFG_SKILLUP)
    UI:Note(p, L.CFG_SKILLUP_TIP)
    UI:Radio(p, { { "prof", L.SKILLUP_PROF }, { "fishing", L.SKILLUP_FISHING }, { "all", L.SKILLUP_ALL }, { "off", L.SKILLUP_OFF } },
        function() return ns.SkillUpMode() end,
        function(v) db.skillUpText = v; if v ~= "off" and ns.FishingSkillUp then ns.FishingSkillUp(nil, 76) end end)
    UI:Buttons(p, { { L.CFG_FISHING_SKILLUP_TRY, function() if ns.FishingSkillUp then ns.FishingSkillUp(nil, 76) end end } })

    p = Tab(L.TAB_GENERAL, L.CFG_LOOK)
    UI:Buttons(p, { { L.ABOUT, function() if ns.ShowAbout then ns:ShowAbout() end end }, { L.WHATS_NEW, function() if ns.ShowWhatsNew then ns:ShowWhatsNew(true) end end } })
    if UI.Tab then UI:Section(p, L.CFG_LOOK) end
    UI:Note(p, L.CFG_THEME)
    UI:Radio(p, { { "auto", L.CFG_THEME_AUTO }, { "alliance", L.CFG_THEME_ALLIANCE }, { "horde", L.CFG_THEME_HORDE } },
        function() return db.theme or "auto" end, function(v) db.theme = v; ns.Theme:Apply() end)

    UI:Section(p, L.CFG_LANGUAGE)
    UI:Language(p, ns, db, nil, L.CFG_LANG_NOTE)

    UI:Support(p)

    ns.optionsPanel = root
    ns.optionsCategory = UI:Register(root, "Run Away Little Girl")
end

function ns:OpenOptions()
    if MilkshaksonUI then MilkshaksonUI:Open(ns.optionsCategory) end
end
