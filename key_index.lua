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
        {1423454410, 0},   -- very giant nathan
        {1444915788, 0},   -- miner
        {4218185116, 0},   -- giant nathan (alt)
        {8442957669, 0},   -- ||SORROW||
        {3154396521, 0},   -- Yyds_76
        {2477587769, 0},   -- sheikh taha
        {1822684,    0},   -- clay
        {1156197630, 0},   -- burhan1
        {8045794117, 0},   -- すいちゃん
        {8515255161, 0},   -- すいちゃん alt
        {5245226964, 0},   -- You:
    },

    -- ── Secondary permanent key ─────────────────────────────
    ["lol"] = {
        {8564113260, 0},   -- alt account
    },

    -- ── Timed keys — use whitelist_manager to set expiry ───
    -- (0 below means permanent until you regenerate via the manager)
    ["HB_1_month_key"] = {
        {12345678, 0},     -- placeholder — run manager to set real timestamp
    },

    ["HB_1_week_key"] = {
        {7978703259, 0},   -- Ilovecammy:3
        {2588443269, 0},   -- leethang ;-;
        {7425628320, 0},   -- You:
    },

    ["HB_1_day_key"] = {
        {12345678, 0},     -- placeholder
    },

}
