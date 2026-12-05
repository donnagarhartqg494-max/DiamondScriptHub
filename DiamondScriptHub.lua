--[[
    Multi-Game Script Hub — V1 [BETA]
    Одна вкладка • Мультиязычность • Авто-закрытие • Fallback-ссылки
]]

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

-- ==========================================
-- ПЕРЕВОДЫ
-- ==========================================
local Translations = {
    RU = { buttons = {
        brook1 = "Brookhaven — ESP + Телепорт",
        brook2 = "Brookhaven — Qwakk Hub",
        boat1  = "Build a Boat — DiamondBoatHub",
        univ   = "Universal — Diamond Universal Hub",
        mm2    = "Murder Mystery 2 — Diamond MM2 [BETA]",
    }},
    EN = { buttons = {
        brook1 = "Brookhaven — ESP + Teleport",
        brook2 = "Brookhaven — Qwakk Hub",
        boat1  = "Build a Boat — DiamondBoatHub",
        univ   = "Universal — Diamond Universal Hub",
        mm2    = "Murder Mystery 2 — Diamond MM2 [BETA]",
    }},
    UA = { buttons = {
        brook1 = "Brookhaven — ESP + Телепорт",
        brook2 = "Brookhaven — Qwakk Hub",
        boat1  = "Build a Boat — DiamondBoatHub",
        univ   = "Universal — Diamond Universal Hub",
        mm2    = "Murder Mystery 2 — Diamond MM2 [BETA]",
    }},
    ES = { buttons = {
        brook1 = "Brookhaven — ESP + Teletransporte",
        brook2 = "Brookhaven — Qwakk Hub",
        boat1  = "Build a Boat — DiamondBoatHub",
        univ   = "Universal — Diamond Universal Hub",
        mm2    = "Murder Mystery 2 — Diamond MM2 [BETA]",
    }},
    DE = { buttons = {
        brook1 = "Brookhaven — ESP + Teleport",
        brook2 = "Brookhaven — Qwakk Hub",
        boat1  = "Build a Boat — DiamondBoatHub",
        univ   = "Universal — Diamond Universal Hub",
        mm2    = "Murder Mystery 2 — Diamond MM2 [BETA]",
    }},
    FR = { buttons = {
        brook1 = "Brookhaven — ESP + Téléportation",
        brook2 = "Brookhaven — Qwakk Hub",
        boat1  = "Build a Boat — DiamondBoatHub",
        univ   = "Universal — Diamond Universal Hub",
        mm2    = "Murder Mystery 2 — Diamond MM2 [BETA]",
    }},
}

local LangMap = {
    ["🇷🇺 Русский"]     = "RU",
    ["🇬🇧 English"]     = "EN",
    ["🇺🇦 Українська"]  = "UA",
    ["🇪🇸 Español"]     = "ES",
    ["🇩🇪 Deutsch"]     = "DE",
    ["🇫🇷 Français"]    = "FR",
}

-- ==========================================
-- ОКНО
-- ==========================================
local Window = Rayfield:CreateWindow({
   Name = "Multi-Game Script Hub — V1 [BETA]",
   LoadingTitle = "Loading Hub V1 [BETA]...",
   LoadingSubtitle = "multilingual • auto-close • fallback",
   ConfigurationSaving = {
      Enabled = true,
      FolderName = "MultiGameHub",
      FileName = "Config"
   },
   KeySystem = false
})

local Tab = Window:CreateTab("📜 Hub — V1 [BETA]", 4483362458)

-- ==========================================
-- ЯДРО: ЗАПУСК СКРИПТА + ЗАКРЫТИЕ ХАБА
-- ==========================================
local function DestroyHub()
    pcall(function() Rayfield:Destroy() end)
    pcall(function()
        for _, gui in ipairs(game:GetService("CoreGui"):GetChildren()) do
            if gui.Name:find("Rayfield") then gui:Destroy() end
        end
    end)
    task.wait(0.15)
end

-- Пытается загрузить и выполнить скрипт по URL.
-- Возвращает true при успехе, false при любой ошибке.
local function TryLoad(url)
    local ok = pcall(function()
        local src = game:HttpGet(url, true)
        if not src or src == "" or #src < 20 then
            error("empty response")
        end
        local fn, compileErr = loadstring(src)
        if not fn then error("compile: " .. tostring(compileErr)) end
        fn()
    end)
    return ok
end

-- Запускает список URL по порядку — первый успешный выигрывает.
-- Если все упали — выводит warn в консоль.
local function RunWithFallback(...)
    DestroyHub()
    local urls = {...}
    for i, url in ipairs(urls) do
        local ok = TryLoad(url)
        if ok then
            if i > 1 then
                warn("[Hub V1 [BETA]] Primary failed, loaded fallback #" .. (i - 1))
            end
            return true
        else
            warn("[Hub V1 [BETA]] Source #" .. i .. " failed: " .. url)
        end
    end
    warn("[Hub V1 [BETA]] All sources failed — script not loaded.")
    return false
end

-- ==========================================
-- ССЫЛКИ НА КНОПКИ
-- ==========================================
local ButtonRefs = {}

local function RegisterButton(key, callback)
    local btn = Tab:CreateButton({
        Name = Translations.RU.buttons[key],
        Callback = callback,
    })
    ButtonRefs[key] = btn
end

-- ==========================================
-- ЯЗЫКОВОЙ ДРОПДАУН
-- ==========================================
Tab:CreateDropdown({
    Name = "🌐 Language / Язык",
    Options = {
        "🇷🇺 Русский", "🇬🇧 English", "🇺🇦 Українська",
        "🇪🇸 Español", "🇩🇪 Deutsch", "🇫🇷 Français"
    },
    CurrentOption = {"🇷🇺 Русский"},
    MultipleOptions = false,
    Flag = "SelectedLanguage",
    Callback = function(opt)
        local lang = LangMap[opt] or "RU"
        local T = Translations[lang]
        if not T then return end
        for key, btn in pairs(ButtonRefs) do
            pcall(function() btn:Set({Name = T.buttons[key]}) end)
        end
    end,
})

-- ==========================================
-- BROOKHAVEN
-- ==========================================
Tab:CreateSection("Brookhaven")

RegisterButton("brook1", function()
    RunWithFallback(
        "https://pastebin.ai/raw/2tNmSSrEr"
    )
end)

RegisterButton("brook2", function()
    RunWithFallback(
        "https://pastebin.com/raw/FVLTqa3x"
    )
end)

-- ==========================================
-- BUILD A BOAT  (с fallback-ссылкой)
-- ==========================================
Tab:CreateSection("Build a Boat")

RegisterButton("boat1", function()
    RunWithFallback(
        "https://raw.githubusercontent.com/donnagarhartqg494-max/DiamondBoatHub/main/DiamondBoatHub.lua", -- основная
        "https://pastefy.app/OX4LrGqn/raw" -- запасная
    )
end)

-- ==========================================
-- UNIVERSAL
-- ==========================================
Tab:CreateSection("Universal")

RegisterButton("univ", function()
    RunWithFallback(
        "https://raw.githubusercontent.com/donnagarhartqg494-max/DIAMOND-UNIVERSAL-HUB/refs/heads/main/DIAMOND%20UNIVERSAL%20HUB.lua"
    )
end)

-- ==========================================
-- MURDER MYSTERY 2
-- ==========================================
Tab:CreateSection("Murder Mystery 2")

RegisterButton("mm2", function()
    RunWithFallback(
        "https://raw.githubusercontent.com/donnagarhartqg494-max/DIAMOND-MM2/refs/heads/main/DIAMOND%20MM2.lua"
    )
end)

-- ==========================================
-- УВЕДОМЛЕНИЕ
-- ==========================================
Rayfield:Notify({
   Title = "Hub V1 [BETA] Loaded",
   Content = "Pick a script — hub will auto-close. GitHub has fallback.",
   Duration = 6,
   Image = 4483362458,
})
