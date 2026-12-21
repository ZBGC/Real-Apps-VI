--!strict
-- Real Apps VI v1.0.0
-- Rebrands GTA VI in-game phone apps (RydeMe -> Uber, BuckMe -> Cash App, WhatUp -> WhatsApp,
-- Snapmatic -> Instagram, WAiNK -> ChatGPT) cleanly via VISE 0.9.5+ text_override.
-- License: MIT

local VERSION = "1.0.0"
local TAG = "[RealAppsVI] "

local ok_cfg, Config = pcall(require, "real_apps_vi_config")
if not ok_cfg or type(Config) ~= "table" then
    vise.log(TAG .. "ERROR: could not load scripts/lib/real_apps_vi_config.luau: " .. tostring(Config))
    return
end

local applied_hashes: { number } = {}
local applied_count = 0
local failed_count = 0
local initialized = false

local function apply_all()
    if initialized then return end
    local g = (vise :: any).gameui
    if type(g) ~= "table" or type(g.text_override) ~= "function" then
        vise.log(TAG .. "ERROR: vise.gameui.text_override not available (requires VISE 0.9.5+)")
        initialized = true
        return
    end

    local enabled = (Config :: any).enabled or {}
    local apps_tbl = (Config :: any).apps or {}
    local seen: { [number]: boolean } = {}

    for app_key, entries in pairs(apps_tbl) do
        if enabled[app_key] ~= false and type(entries) == "table" then
            for _, item in ipairs(entries) do
                local h = item.hash
                local txt = item.text
                if type(h) == "number" and h ~= 0 and type(txt) == "string" and #txt > 0 and #txt <= 255 and not seen[h] then
                    seen[h] = true
                    local ok, res, err = pcall(g.text_override, h, txt)
                    if ok and res == true then
                        applied_count += 1
                        table.insert(applied_hashes, h)
                    else
                        failed_count += 1
                        if failed_count <= 5 then
                            vise.log(string.format("%sWARN: failed 0x%08X (%s): %s", TAG, h, tostring(app_key), tostring(err or res)))
                        end
                    end
                end
            end
        end
    end

    initialized = true
    vise.log(string.format("%sv%s loaded: %d app label(s) overridden (%d failed)",
        TAG, VERSION, applied_count, failed_count))
end

vise.on_tick(function(_dt: number)
    if not initialized then
        apply_all()
    end
end)

vise.on_unload(function()
    local g = (vise :: any).gameui
    if type(g) == "table" and type(g.text_clear) == "function" then
        for _, h in ipairs(applied_hashes) do
            pcall(g.text_clear, h)
        end
    end
    vise.log(string.format("%sunloaded: cleared %d app override(s)", TAG, #applied_hashes))
end)
