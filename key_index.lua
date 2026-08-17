-- ============================================================
--  KEY INDEX — Host this file on pastefy (raw)
--  Update your key index URL in hub.lua to point here
--
--  FORMAT per entry: {userId, expires}
--    expires = 0            → permanent
--    expires = Unix timestamp → timed access
--
--  Use whitelist_manager.lua to add users and generate this
--  file automatically — don't edit timestamps by hand.
-- ============================================================

KeyIndex = {

    -- ── Permanent lifetime key ──────────────────────────────
    ["ghI78dkhasfiu0"] = {
        {11477197424,    0},   -- clay
    },

    -- ── Secondary permanent key ─────────────────────────────
    ["lol"] = {
        {123456789, 0},   -- alt account
    },

    -- ── Timed keys — use whitelist_manager to set expiry ───
    -- (0 below means permanent until you regenerate via the manager)
    ["HB_1_month_key"] = {
        {12345678, 0},     -- placeholder — run manager to set real timestamp
    },

    ["HB_1_week_key"] = {
        {,123456789 0},   -- ???

    },

    ["HB_1_day_key"] = {
        {12345678, 0},     -- placeholder
    },

}
