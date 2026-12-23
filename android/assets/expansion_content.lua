-- ============================================================================
-- Balatro Expansion v5 Module (expansion_content.lua)
-- Contains:
--   * 40 New Balanced Jokers (20 v3 + 20 v4 unique Balatro styles) + ERROR
--   * 10 New Vouchers + Royal Decree
--   * 30 New Animated Enhancements (12 distinct subtle pixel shader modes) + Obsidian
--   * 20 New Seals (Stamps) with full gameplay hooks, badges & tooltips
--   * 20 New Decks + 20 New Planet Cards + 6 New Booster Packs
--   * 20 New Tags + 20 New Boss/Showdown/Elite Blinds
--   * Beta Mode Ante (12) & Progressive Difficulty Scaling
--   * "Beta Stuff" Options menu showcase UI & Collection pagination
-- ============================================================================

EXP_CATALOG = {
    jokers = {
        'j_error',
        -- v3 (20 Jimbo-themed Jokers)
        'j_exp_copper', 'j_exp_silver', 'j_exp_tally', 'j_exp_acecol', 'j_exp_penny',
        'j_exp_tailor', 'j_exp_oddesc', 'j_exp_clock', 'j_exp_vault', 'j_exp_glassb',
        'j_exp_stargaze', 'j_exp_combo', 'j_exp_fmask', 'j_exp_alch', 'j_exp_rtax',
        'j_exp_prism', 'j_exp_obforge', 'j_exp_debt', 'j_exp_arch', 'j_exp_chrono',
        -- v4 (20 Unique Balatro Object/Emblem/Scenic Jokers)
        'j_exp2_01', 'j_exp2_02', 'j_exp2_03', 'j_exp2_04', 'j_exp2_05',
        'j_exp2_06', 'j_exp2_07', 'j_exp2_08', 'j_exp2_09', 'j_exp2_10',
        'j_exp2_11', 'j_exp2_12', 'j_exp2_13', 'j_exp2_14', 'j_exp2_15',
        'j_exp2_16', 'j_exp2_17', 'j_exp2_18', 'j_exp2_19', 'j_exp2_20',
        -- v9 Gold Jokers (5)
        'j_exp_g01', 'j_exp_g02', 'j_exp_g03', 'j_exp_g04', 'j_exp_g05',
    },
    jokers_no_error = {
        'j_exp_copper', 'j_exp_silver', 'j_exp_tally', 'j_exp_acecol', 'j_exp_penny',
        'j_exp_tailor', 'j_exp_oddesc', 'j_exp_clock', 'j_exp_vault', 'j_exp_glassb',
        'j_exp_stargaze', 'j_exp_combo', 'j_exp_fmask', 'j_exp_alch', 'j_exp_rtax',
        'j_exp_prism', 'j_exp_obforge', 'j_exp_debt', 'j_exp_arch', 'j_exp_chrono',
        'j_exp2_01', 'j_exp2_02', 'j_exp2_03', 'j_exp2_04', 'j_exp2_05',
        'j_exp2_06', 'j_exp2_07', 'j_exp2_08', 'j_exp2_09', 'j_exp2_10',
        'j_exp2_11', 'j_exp2_12', 'j_exp2_13', 'j_exp2_14', 'j_exp2_15',
        'j_exp2_16', 'j_exp2_17', 'j_exp2_18', 'j_exp2_19', 'j_exp2_20',
        'j_exp_g01', 'j_exp_g02', 'j_exp_g03', 'j_exp_g04', 'j_exp_g05',
    },
    decks = {
        'b_exp_01', 'b_exp_02', 'b_exp_03', 'b_exp_04', 'b_exp_05',
        'b_exp_06', 'b_exp_07', 'b_exp_08', 'b_exp_09', 'b_exp_10',
        'b_exp_11', 'b_exp_12', 'b_exp_13', 'b_exp_14', 'b_exp_15',
        'b_exp_16', 'b_exp_17', 'b_exp_18', 'b_exp_19', 'b_exp_20',
    },
    vouchers = {
        'v_royal_decree',
        'v_exp_pack1', 'v_exp_pack2',
        'v_exp_luck1', 'v_exp_luck2',
        'v_exp_shop1', 'v_exp_shop2',
        'v_exp_cons1', 'v_exp_cons2',
        'v_exp_score1', 'v_exp_score2',
        -- v9 Gold Vouchers (5)
        'v_exp_g01', 'v_exp_g02', 'v_exp_g03', 'v_exp_g04', 'v_exp_g05',
    },
    relics = {
        'v_exp_sixth',
        'v_exp_rel_01', 'v_exp_rel_02', 'v_exp_rel_03', 'v_exp_rel_04',
        'v_exp_rel_05', 'v_exp_rel_06', 'v_exp_rel_07', 'v_exp_rel_08',
        'v_exp_rel_09', 'v_exp_rel_10', 'v_exp_rel_11', 'v_exp_rel_12',
        'v_exp_rel_13', 'v_exp_rel_14', 'v_exp_rel_15', 'v_exp_rel_16',
    },
    enhancements = {
        'm_obsidian',
        -- v3 (10)
        'm_exp_jade', 'm_exp_ruby', 'm_exp_sapphire', 'm_exp_amber', 'm_exp_quartz',
        'm_exp_frost', 'm_exp_ember', 'm_exp_velvet', 'm_exp_prism', 'm_exp_aether',
        -- v4 (20)
        'm_exp2_01', 'm_exp2_02', 'm_exp2_03', 'm_exp2_04', 'm_exp2_05',
        'm_exp2_06', 'm_exp2_07', 'm_exp2_08', 'm_exp2_09', 'm_exp2_10',
        'm_exp2_11', 'm_exp2_12', 'm_exp2_13', 'm_exp2_14', 'm_exp2_15',
        'm_exp2_16', 'm_exp2_17', 'm_exp2_18', 'm_exp2_19', 'm_exp2_20',
        -- v9 Gold Enhancements (5)
        'm_exp_g01', 'm_exp_g02', 'm_exp_g03', 'm_exp_g04', 'm_exp_g05',
    },
    new_enhancements = {
        'm_exp_jade', 'm_exp_ruby', 'm_exp_sapphire', 'm_exp_amber', 'm_exp_quartz',
        'm_exp_frost', 'm_exp_ember', 'm_exp_velvet', 'm_exp_prism', 'm_exp_aether',
        'm_exp2_01', 'm_exp2_02', 'm_exp2_03', 'm_exp2_04', 'm_exp2_05',
        'm_exp2_06', 'm_exp2_07', 'm_exp2_08', 'm_exp2_09', 'm_exp2_10',
        'm_exp2_11', 'm_exp2_12', 'm_exp2_13', 'm_exp2_14', 'm_exp2_15',
        'm_exp2_16', 'm_exp2_17', 'm_exp2_18', 'm_exp2_19', 'm_exp2_20',
        'm_exp_g01', 'm_exp_g02', 'm_exp_g03', 'm_exp_g04', 'm_exp_g05',
    },
    seals = {
        'Emerald', 'Silver', 'Crimson', 'Obsidian', 'Rose',
        'Cyan', 'Amber', 'Void', 'Prism', 'Crown',
        'Sapphire', 'Topaz', 'Jade', 'Ruby', 'Onyx',
        'Pearl', 'Copper', 'Neon', 'Solar', 'Lunar',
    },
    all_seals = {
        'Gold', 'Red', 'Blue', 'Purple',
        'Emerald', 'Silver', 'Crimson', 'Obsidian', 'Rose',
        'Cyan', 'Amber', 'Void', 'Prism', 'Crown',
        'Sapphire', 'Topaz', 'Jade', 'Ruby', 'Onyx',
        'Pearl', 'Copper', 'Neon', 'Solar', 'Lunar',
    },
    tags = {
        'tag_exp_01', 'tag_exp_02', 'tag_exp_03', 'tag_exp_04', 'tag_exp_05',
        'tag_exp_06', 'tag_exp_07', 'tag_exp_08', 'tag_exp_09', 'tag_exp_10',
        'tag_exp_11', 'tag_exp_12', 'tag_exp_13', 'tag_exp_14', 'tag_exp_15',
        'tag_exp_16', 'tag_exp_17', 'tag_exp_18', 'tag_exp_19', 'tag_exp_20',
        'tag_exp_g01', 'tag_exp_g02', 'tag_exp_g03', 'tag_exp_g04', 'tag_exp_g05',
    },
    blinds = {
        'bl_exp_b01', 'bl_exp_b02', 'bl_exp_b03', 'bl_exp_b04', 'bl_exp_b05',
        'bl_exp_b06', 'bl_exp_b07', 'bl_exp_b08', 'bl_exp_b09', 'bl_exp_b10',
        'bl_exp_s01', 'bl_exp_s02', 'bl_exp_s03', 'bl_exp_s04', 'bl_exp_s05',
        'bl_exp_s06', 'bl_exp_s07', 'bl_exp_s08', 'bl_exp_s09', 'bl_exp_s10',
    },
    planets = {
        'c_exp_p01', 'c_exp_p02', 'c_exp_p03', 'c_exp_p04', 'c_exp_p05',
        'c_exp_p06', 'c_exp_p07', 'c_exp_p08', 'c_exp_p09', 'c_exp_p10',
        'c_exp_p11', 'c_exp_p12', 'c_exp_p13', 'c_exp_p14', 'c_exp_p15',
        'c_exp_p16', 'c_exp_p17', 'c_exp_p18', 'c_exp_p19', 'c_exp_p20',
    },
    packs = {
        'p_exp_beta_1', 'p_exp_beta_2',
        'p_exp_exo_1', 'p_exp_exo_2',
        'p_exp_relic_1', 'p_exp_vault_1',
    },
    specials = {
        'S_F', 'H_F', 'D_F', 'C_F', 'c_eclipse',
        'c_exp_g01', 'c_exp_g02', 'c_exp_g03', 'c_exp_g04', 'c_exp_g05',
    },
}

EXP_SEAL_POS = {
    Emerald  = {x = 0, y = 13},
    Silver   = {x = 1, y = 13},
    Crimson  = {x = 2, y = 13},
    Obsidian = {x = 3, y = 13},
    Rose     = {x = 4, y = 13},
    Cyan     = {x = 5, y = 13},
    Amber    = {x = 6, y = 13},
    Void     = {x = 0, y = 14},
    Prism    = {x = 1, y = 14},
    Crown    = {x = 2, y = 14},
    Sapphire = {x = 3, y = 14},
    Topaz    = {x = 4, y = 14},
    Jade     = {x = 5, y = 14},
    Ruby     = {x = 6, y = 14},
    Onyx     = {x = 0, y = 15},
    Pearl    = {x = 1, y = 15},
    Copper   = {x = 2, y = 15},
    Neon     = {x = 3, y = 15},
    Solar    = {x = 4, y = 15},
    Lunar    = {x = 5, y = 15},
}

EXP_SEAL_COLOURS = {
    emerald_seal  = HEX('2eb86b'),
    silver_seal   = HEX('9eb2c8'),
    crimson_seal  = HEX('d93448'),
    obsidian_seal = HEX('3b354d'),
    rose_seal     = HEX('eb64a6'),
    cyan_seal     = HEX('2cc8e8'),
    amber_seal    = HEX('e88d24'),
    void_seal     = HEX('7b35c8'),
    prism_seal    = HEX('c85ad8'),
    crown_seal    = HEX('e8b422'),
    sapphire_seal = HEX('2e68d6'),
    topaz_seal    = HEX('e8a220'),
    jade_seal     = HEX('48ac80'),
    ruby_seal     = HEX('ce244e'),
    onyx_seal     = HEX('3a3a4a'),
    pearl_seal    = HEX('b6aed4'),
    copper_seal   = HEX('b85c2e'),
    neon_seal     = HEX('c62094'),
    solar_seal    = HEX('f28a1c'),
    lunar_seal    = HEX('4658a2'),
}

-- ----------------------------------------------------------------------------
-- 1. Prototype & Seal Registration (called in game.lua)
-- ----------------------------------------------------------------------------
function exp_register_seals(P_SEALS)
    for idx, sname in ipairs(EXP_CATALOG.seals) do
        P_SEALS[sname] = {order = 4 + idx, discovered = true, set = "Seal"}
    end
end

function exp_register_shared_seals(game_obj)
    for sname, pos in pairs(EXP_SEAL_POS) do
        game_obj.shared_seals[sname] = Sprite(0, 0, game_obj.CARD_W, game_obj.CARD_H, game_obj.ASSET_ATLAS["centers"], pos)
    end
end

function exp_register_prototypes(P)
    -- Give Obsidian Card the live molten magma animation shader & high-contrast dark_front flag!
    if P.m_obsidian then
        P.m_obsidian.exp_anim = 1
        P.m_obsidian.exp_dark_card = true
    end

    -- 40 NEW JOKERS (Jokers.png rows 17..20, cols 0..9)
    local jokers = {
        -- v3 (Rows 17..18)
        j_exp_copper   = {order = 152, unlocked = true, discovered = true, blueprint_compat = false, perishable_compat = true, eternal_compat = true, rarity = 1, cost = 4, name = "Copper Penny",   pos = {x=0,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {cards_per = 5, dollars = 1, max_dollars = 6, scored = 0}}},
        j_exp_silver   = {order = 153, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Silver Lining",  pos = {x=1,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 40, mult = 6}}},
        j_exp_tally    = {order = 154, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Tallyman",       pos = {x=2,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 0, gain = 12}}},
        j_exp_acecol   = {order = 155, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Ace Collector",  pos = {x=3,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 25, mult = 3}}},
        j_exp_penny    = {order = 156, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Lucky Penny",    pos = {x=4,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {odds = 3, dollars = 3}}},
        j_exp_tailor   = {order = 157, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Tailor",         pos = {x=5,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult = 14}}},
        j_exp_oddesc   = {order = 158, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Odd Escalator",  pos = {x=6,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult = 8, chips = 40}}},
        j_exp_clock    = {order = 159, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 6, name = "Clockwork",      pos = {x=7,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult = 0, gain = 2}}},
        j_exp_vault    = {order = 160, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 6, name = "Iron Vault",     pos = {x=8,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips_per = 4, max_chips = 200}}},
        j_exp_glassb   = {order = 161, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 6, name = "Glass Blower",   pos = {x=9,y=17}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips_per = 8, mult = 6}}},
        j_exp_stargaze = {order = 162, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 6, name = "Stargazer",      pos = {x=0,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 0, gain = 15}}},
        j_exp_combo    = {order = 163, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 6, name = "Combo Streak",   pos = {x=1,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult = 0, gain = 3, last_hand = ''}}},
        j_exp_fmask    = {order = 164, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 7, name = "Fool's Mask",    pos = {x=2,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {xmult = 1.4}}},
        j_exp_alch     = {order = 165, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 7, name = "Alchemist",      pos = {x=3,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult = 0, gain = 2, bonus_dollars = 2}}},
        j_exp_rtax     = {order = 166, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 7, name = "Royal Tax",      pos = {x=4,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {dollars = 1, mult = 4}}},
        j_exp_prism    = {order = 167, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 8, name = "Prism Keeper",   pos = {x=5,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {xmult = 1.75}}},
        j_exp_obforge  = {order = 168, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 8, name = "Obsidian Forge", pos = {x=6,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 25, mult = 4}}},
        j_exp_debt     = {order = 169, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 8, name = "Debt Collector", pos = {x=7,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {xmult = 2, max_dollars = 10}}},
        j_exp_arch     = {order = 170, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 8, name = "The Architect",  pos = {x=8,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {h_size = 1, extra = {chips_per = 10}}},
        j_exp_chrono   = {order = 171, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 9, name = "Chronomancer",   pos = {x=9,y=18}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {xmult = 2.25}}},
        -- v4 (Rows 19..20 — Unique Balatro Object / Emblem / Scenic Jokers!)
        j_exp2_01 = {order = 172, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Loaded Dice",       pos = {x=0,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 15, mult = 2, odds = 4, dollars = 2}}},
        j_exp2_02 = {order = 173, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Golden Compass",    pos = {x=1,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 35, mult = 4}}},
        j_exp2_03 = {order = 174, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Wax Stamp",         pos = {x=2,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult = 10, per_seal = 4}}},
        j_exp2_04 = {order = 175, unlocked = true, discovered = true, blueprint_compat = false, perishable_compat = true, eternal_compat = true, rarity = 1, cost = 4, name = "Pocket Watch",      pos = {x=3,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {dollars = 3, max_hands = 2}}},
        j_exp2_05 = {order = 176, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Lucky Horseshoe",   pos = {x=4,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {odds = 3, chips = 20, dollars = 2}}},
        j_exp2_06 = {order = 177, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Joker's Lantern",   pos = {x=5,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 55, mult = 4}}},
        j_exp2_07 = {order = 178, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 6, name = "Merchant's Ledger", pos = {x=6,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {val_gain = 1, mult_per = 2}}},
        j_exp2_08 = {order = 179, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 6, name = "Crystal Ball",      pos = {x=7,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips_per = 35, bonus_mult = 6}}},
        j_exp2_09 = {order = 180, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 6, name = "Casino Chip Stack", pos = {x=8,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips_per = 15, step = 5}}},
        j_exp2_10 = {order = 181, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 6, name = "Magic Hat",         pos = {x=9,y=19}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult = 10, seal_chips = 25}}},
        j_exp2_11 = {order = 182, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 7, name = "Phoenix Feather",   pos = {x=0,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult = 0, gain = 4}}},
        j_exp2_12 = {order = 183, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 7, name = "Star Map",          pos = {x=1,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult = 0, gain = 2}}},
        j_exp2_13 = {order = 184, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 7, name = "Royal Goblet",      pos = {x=2,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 15, mult = 4}}},
        j_exp2_14 = {order = 185, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 7, name = "Mirror Shard",      pos = {x=3,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {reps = 1}}},
        j_exp2_15 = {order = 186, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 8, name = "Cursed Dice",       pos = {x=4,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {xmult = 1.75}}},
        j_exp2_16 = {order = 187, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 8, name = "Astral Bell",       pos = {x=5,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {xmult = 1.2}}},
        j_exp2_17 = {order = 188, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 8, name = "Dragon Hoard",      pos = {x=6,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {base = 1.5, step_x = 0.1, per_dollars = 10, max_x = 2.5}}},
        j_exp2_18 = {order = 189, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 9, name = "Eclipse Monolith",  pos = {x=7,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {xmult = 1.25}}},
        j_exp2_19 = {order = 190, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 9, name = "Prism Diamond",     pos = {x=8,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {xmult = 2.0}}},
        j_exp2_20 = {order = 191, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 9, name = "Grand Orrery",      pos = {x=9,y=20}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {xmult = 1.0, gain = 0.15}}},
        -- v9 Gold Economy Jokers (Jokers.png row 21, cols 0..4)
        j_exp_g01 = {order = 192, unlocked = true, discovered = true, blueprint_compat = false, perishable_compat = true, eternal_compat = true, rarity = 1, cost = 5, name = "Gold Digger",     pos = {x=0,y=21}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {dollars_per = 2, max_dollars = 12, boss_gold = 1}}},
        j_exp_g02 = {order = 193, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 3, cost = 8, name = "Gilded Fool",     pos = {x=1,y=21}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {per_gold = 0.25, max_x = 4.0}}},
        j_exp_g03 = {order = 194, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 7, name = "Auric Alchemist", pos = {x=2,y=21}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {mult_per = 3, odds = 4}}},
        j_exp_g04 = {order = 195, unlocked = true, discovered = true, blueprint_compat = true,  perishable_compat = true, eternal_compat = true, rarity = 2, cost = 7, name = "Relic Keeper",    pos = {x=3,y=21}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {chips = 40, mult = 12}}},
        j_exp_g05 = {order = 196, unlocked = true, discovered = true, blueprint_compat = false, perishable_compat = true, eternal_compat = true, rarity = 3, cost = 9, name = "Midas Tax",       pos = {x=4,y=21}, set = "Joker", effect = "Exp", cost_mult = 1.0, config = {extra = {t1 = 25, t2 = 60}}},
    }
    for k, v in pairs(jokers) do P[k] = v end

    -- 10 NEW VOUCHERS (Vouchers.png rows 4..5, cols 0..4)
    local vouchers = {
        v_exp_pack1  = {order = 34, discovered = true, unlocked = true, available = true, cost = 10, name = "Pack Rat",        pos = {x=0,y=4}, set = "Voucher", config = {extra = 1}},
        v_exp_pack2  = {order = 35, discovered = true, unlocked = true, available = true, cost = 10, name = "Pack Hoarder",    pos = {x=0,y=5}, set = "Voucher", config = {extra = 1}, requires = {'v_exp_pack1'}},
        v_exp_luck1  = {order = 36, discovered = true, unlocked = true, available = true, cost = 10, name = "Lucky Clover",    pos = {x=1,y=4}, set = "Voucher", config = {extra = 25}},
        v_exp_luck2  = {order = 37, discovered = true, unlocked = true, available = true, cost = 10, name = "Four-Leaf Crown", pos = {x=1,y=5}, set = "Voucher", config = {extra = 5}, requires = {'v_exp_luck1'}},
        v_exp_shop1  = {order = 38, discovered = true, unlocked = true, available = true, cost = 10, name = "Silver Tongue",   pos = {x=2,y=4}, set = "Voucher", config = {extra = 1}},
        v_exp_shop2  = {order = 39, discovered = true, unlocked = true, available = true, cost = 10, name = "Golden Tongue",   pos = {x=2,y=5}, set = "Voucher", config = {extra = 1}, requires = {'v_exp_shop1'}},
        v_exp_cons1  = {order = 40, discovered = true, unlocked = true, available = true, cost = 10, name = "Pocket Atlas",    pos = {x=3,y=4}, set = "Voucher", config = {extra = 1}},
        v_exp_cons2  = {order = 41, discovered = true, unlocked = true, available = true, cost = 10, name = "Grand Grimoire",  pos = {x=3,y=5}, set = "Voucher", config = {extra = 1}, requires = {'v_exp_cons1'}},
        v_exp_score1 = {order = 42, discovered = true, unlocked = true, available = true, cost = 10, name = "Card Sharpener",  pos = {x=4,y=4}, set = "Voucher", config = {extra = 5}},
        v_exp_score2 = {order = 43, discovered = true, unlocked = true, available = true, cost = 10, name = "Master Engraver", pos = {x=4,y=5}, set = "Voucher", config = {extra = 10, mult = 1}, requires = {'v_exp_score1'}},
        v_exp_sixth  = {order = 1,  discovered = true, unlocked = true, available = true, cost = 9,  name = "Sixth Grasp",         pos = {x=5,y=5}, soul_pos = {x=6,y=5}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('48ecff'), relic_c2 = HEX('ffd058'), relic_mote = 2, config = {extra = 6}},
        -- 16 New 3D Pixel-Art Endgame Relics (Vouchers.png rows 6..9, cols 0..7 — rare Gold prices 5G..12G!)
        v_exp_rel_01 = {order = 2,  discovered = true, unlocked = true, available = true, cost = 6,  name = "Ashen Hourglass",     pos = {x=0,y=6}, soul_pos = {x=1,y=6}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('ff9a3c'), relic_c2 = HEX('ff4a5a'), relic_mote = 1, config = {extra = 6, discards = 1}},
        v_exp_rel_02 = {order = 3,  discovered = true, unlocked = true, available = true, cost = 10, name = "Twin Crown",          pos = {x=2,y=6}, soul_pos = {x=3,y=6}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('ffd84c'), relic_c2 = HEX('f04868'), relic_mote = 1, config = {extra = 2}},
        v_exp_rel_03 = {order = 4,  discovered = true, unlocked = true, available = true, cost = 6,  name = "Astral Astrolabe",    pos = {x=4,y=6}, soul_pos = {x=5,y=6}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('5ce4ff'), relic_c2 = HEX('6c8aff'), relic_mote = 2, config = {extra = 2}},
        v_exp_rel_04 = {order = 5,  discovered = true, unlocked = true, available = true, cost = 8,  name = "Philosopher's Prism", pos = {x=6,y=6}, soul_pos = {x=7,y=6}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('d67aff'), relic_c2 = HEX('5eeeff'), relic_mote = 3, config = {extra = 2, h_size = 1}},
        v_exp_rel_05 = {order = 6,  discovered = true, unlocked = true, available = true, cost = 7,  name = "Sovereign Vault",     pos = {x=0,y=7}, soul_pos = {x=1,y=7}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('48e88c'), relic_c2 = HEX('ffd858'), relic_mote = 1, config = {extra = 100, interest_inc = 1}},
        v_exp_rel_06 = {order = 7,  discovered = true, unlocked = true, available = true, cost = 8,  name = "Chrono Core",         pos = {x=2,y=7}, soul_pos = {x=3,y=7}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('54f2dc'), relic_c2 = HEX('ffc864'), relic_mote = 2, config = {extra = 1, hands = 1}},
        v_exp_rel_07 = {order = 8,  discovered = true, unlocked = true, available = true, cost = 8,  name = "Crimson Chalice",     pos = {x=4,y=7}, soul_pos = {x=5,y=7}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('ff3858'), relic_c2 = HEX('ffc854'), relic_mote = 3, config = {extra = 1.5}},
        v_exp_rel_08 = {order = 9,  discovered = true, unlocked = true, available = true, cost = 5,  name = "Emerald Tablet",      pos = {x=6,y=7}, soul_pos = {x=7,y=7}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('4cf098'), relic_c2 = HEX('ffe066'), relic_mote = 1, config = {extra = 2, cons_slot = 1}},
        v_exp_rel_09 = {order = 10, discovered = true, unlocked = true, available = true, cost = 7,  name = "Void Monocle",        pos = {x=0,y=8}, soul_pos = {x=1,y=8}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('b458ff'), relic_c2 = HEX('ffdc64'), relic_mote = 3, config = {extra = 1}},
        v_exp_rel_10 = {order = 11, discovered = true, unlocked = true, available = true, cost = 10, name = "Obsidian Aegis",      pos = {x=2,y=8}, soul_pos = {x=3,y=8}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('6ca8ff'), relic_c2 = HEX('ffd86a'), relic_mote = 2, config = {extra = 1}},
        v_exp_rel_11 = {order = 12, discovered = true, unlocked = true, available = true, cost = 9,  name = "Solar Scepter",       pos = {x=4,y=8}, soul_pos = {x=5,y=8}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('ffbe38'), relic_c2 = HEX('ff6a28'), relic_mote = 1, config = {extra = 150, mult = 25}},
        v_exp_rel_12 = {order = 13, discovered = true, unlocked = true, available = true, cost = 6,  name = "Gilded Scales",       pos = {x=6,y=8}, soul_pos = {x=7,y=8}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('ffd44c'), relic_c2 = HEX('5ce8a4'), relic_mote = 1, config = {extra = 30, payout = 3}},
        v_exp_rel_13 = {order = 14, discovered = true, unlocked = true, available = true, cost = 7,  name = "Frost Reliquary",     pos = {x=0,y=9}, soul_pos = {x=1,y=9}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('8ce8ff'), relic_c2 = HEX('d8f8ff'), relic_mote = 2, config = {extra = 2}},
        v_exp_rel_14 = {order = 15, discovered = true, unlocked = true, available = true, cost = 11, name = "Phoenix Idol",        pos = {x=2,y=9}, soul_pos = {x=3,y=9}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('ff7628'), relic_c2 = HEX('ffe052'), relic_mote = 1, config = {extra = 25}},
        v_exp_rel_15 = {order = 16, discovered = true, unlocked = true, available = true, cost = 6,  name = "Runic Anvil",         pos = {x=4,y=9}, soul_pos = {x=5,y=9}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('5ee8ff'), relic_c2 = HEX('ffba52'), relic_mote = 2, config = {extra = 20, mult = 4}},
        v_exp_rel_16 = {order = 17, discovered = true, unlocked = true, available = true, cost = 12, name = "Infinity Die",        pos = {x=6,y=9}, soul_pos = {x=7,y=9}, soul_atlas = 'Voucher', set = "Voucher", exp_relic = true, exp_gold_cost = true, skip_pool = true, relic_c1 = HEX('84eaff'), relic_c2 = HEX('e8b8ff'), relic_mote = 3, config = {extra = 1, xmult = 1.3}},
        -- v9 Gold Economy Vouchers (Vouchers.png row 10, cols 0..4)
        v_exp_g01 = {order = 44, discovered = true, unlocked = true, available = true, cost = 10, name = "Prospector's Pick", pos = {x=0,y=10}, set = "Voucher", config = {extra = 1}},
        v_exp_g02 = {order = 45, discovered = true, unlocked = true, available = true, cost = 10, name = "Auric Refinery",    pos = {x=1,y=10}, set = "Voucher", config = {extra = 2}, requires = {'v_exp_g01'}},
        v_exp_g03 = {order = 46, discovered = true, unlocked = true, available = true, cost = 10, name = "Bullion Exchange",  pos = {x=2,y=10}, set = "Voucher", config = {extra = 1, dollars = 3}},
        v_exp_g04 = {order = 47, discovered = true, unlocked = true, available = true, cost = 10, name = "Relic Broker",      pos = {x=3,y=10}, set = "Voucher", config = {extra = 1}},
        v_exp_g05 = {order = 48, discovered = true, unlocked = true, available = true, cost = 10, name = "Royal Appraiser",   pos = {x=4,y=10}, set = "Voucher", config = {extra = 2}, requires = {'v_exp_g04'}},
    }
    for k, v in pairs(vouchers) do P[k] = v end

    -- 30 NEW ANIMATED ENHANCEMENTS (Enhancers.png rows 5..6 & rows 10..12)
    -- 12 distinct subtle Balatro-style pixel animation modes (0..11 in enh_anim.fs):
    -- 0=metallic glint, 1=ember glow+sparks, 2=pinpoint stars, 3=pearl rim sheen,
    -- 4=chasing border pixel, 5=falling droplets, 6=frost corner twinkle, 7=scanline bar,
    -- 8=arcane center ripple, 9=diamond border twinkle, 10=golden sunbeam, 11=chromatic rim aura
    local enhancements = {
        -- v3 (10)
        m_exp_jade     = {max = 500, order = 11, name = "Jade Card",     set = "Enhanced", pos = {x=1,y=5}, exp_anim = 0,  effect = "Jade Card",     label = "Jade Card",     config = {bonus = 20, p_dollars = 1}},
        m_exp_ruby     = {max = 500, order = 12, name = "Ruby Card",     set = "Enhanced", pos = {x=2,y=5}, exp_anim = 9,  effect = "Ruby Card",     label = "Ruby Card",     config = {mult = 6}},
        m_exp_sapphire = {max = 500, order = 13, name = "Sapphire Card", set = "Enhanced", pos = {x=3,y=5}, exp_anim = 5,  effect = "Sapphire Card", label = "Sapphire Card", config = {bonus = 45}},
        m_exp_amber    = {max = 500, order = 14, name = "Amber Card",    set = "Enhanced", pos = {x=4,y=5}, exp_anim = 10, effect = "Amber Card",    label = "Amber Card",    config = {bonus = 15, h_dollars = 2}},
        m_exp_quartz   = {max = 500, order = 15, name = "Quartz Card",   set = "Enhanced", pos = {x=5,y=5}, exp_anim = 6,  effect = "Quartz Card",   label = "Quartz Card",   config = {bonus = 30, mult = 3}},
        m_exp_frost    = {max = 500, order = 16, name = "Frost Card",    set = "Enhanced", pos = {x=6,y=5}, exp_anim = 6,  effect = "Frost Card",    label = "Frost Card",    config = {h_mult = 8}},
        m_exp_ember    = {max = 500, order = 17, name = "Ember Card",    set = "Enhanced", pos = {x=0,y=6}, exp_anim = 1,  exp_dark_card = true, effect = "Ember Card",    label = "Ember Card",    config = {Xmult = 1.25}},
        m_exp_velvet   = {max = 500, order = 18, name = "Velvet Card",   set = "Enhanced", pos = {x=1,y=6}, exp_anim = 8,  effect = "Velvet Card",   label = "Velvet Card",   config = {bonus = 15, mult = 2, p_dollars = 1}},
        m_exp_prism    = {max = 500, order = 19, name = "Prism Card",    set = "Enhanced", pos = {x=2,y=6}, exp_anim = 3,  effect = "Prism Card",    label = "Prism Card",    config = {h_x_mult = 1.3}},
        m_exp_aether   = {max = 500, order = 20, name = "Aether Card",   set = "Enhanced", pos = {x=3,y=6}, exp_anim = 2,  exp_dark_card = true, effect = "Aether Card",   label = "Aether Card",   config = {bonus = 25, extra = 1}},
        -- v4/v5 (20 Authentic Varied Balatro Card Styles with Distinct Animations!)
        m_exp2_01 = {max = 500, order = 21, name = "Solar Card",     set = "Enhanced", pos = {x=0,y=10}, exp_anim = 10, effect = "Solar Card",     label = "Solar Card",     config = {bonus = 25, mult = 4, extra = 15}},
        m_exp2_02 = {max = 500, order = 22, name = "Lunar Card",     set = "Enhanced", pos = {x=1,y=10}, exp_anim = 2,  effect = "Lunar Card",     label = "Lunar Card",     config = {bonus = 35, h_mult = 5}},
        m_exp2_03 = {max = 500, order = 23, name = "Plasma Card",    set = "Enhanced", pos = {x=2,y=10}, exp_anim = 7,  effect = "Plasma Card",    label = "Plasma Card",    config = {bonus = 20, Xmult = 1.2}},
        m_exp2_04 = {max = 500, order = 24, name = "Crystal Card",   set = "Enhanced", pos = {x=3,y=10}, exp_anim = 0,  effect = "Crystal Card",   label = "Crystal Card",   config = {bonus = 40, mult = 3, extra = 4}},
        m_exp2_05 = {max = 500, order = 25, name = "Volcanic Card",  set = "Enhanced", pos = {x=4,y=10}, exp_anim = 1,  exp_dark_card = true, effect = "Volcanic Card",  label = "Volcanic Card",  config = {mult = 8, extra = 1}},
        m_exp2_06 = {max = 500, order = 26, name = "Nebula Card",    set = "Enhanced", pos = {x=5,y=10}, exp_anim = 8,  effect = "Nebula Card",    label = "Nebula Card",    config = {bonus = 20, mult = 3, extra = 10}},
        m_exp2_07 = {max = 500, order = 27, name = "Opal Card",      set = "Enhanced", pos = {x=6,y=10}, exp_anim = 3,  effect = "Opal Card",      label = "Opal Card",      config = {h_x_mult = 1.25, h_dollars = 1}},
        m_exp2_08 = {max = 500, order = 28, name = "Emerald Card",   set = "Enhanced", pos = {x=0,y=11}, exp_anim = 9,  effect = "Emerald Card",   label = "Emerald Card",   config = {bonus = 30, p_dollars = 2}},
        m_exp2_09 = {max = 500, order = 29, name = "Cobalt Card",    set = "Enhanced", pos = {x=1,y=11}, exp_anim = 0,  effect = "Cobalt Card",    label = "Cobalt Card",    config = {bonus = 55}},
        m_exp2_10 = {max = 500, order = 30, name = "Crimson Card",   set = "Enhanced", pos = {x=2,y=11}, exp_anim = 11, effect = "Crimson Card",   label = "Crimson Card",   config = {mult = 7, h_mult = 4}},
        m_exp2_11 = {max = 500, order = 31, name = "Gilded Card",    set = "Enhanced", pos = {x=3,y=11}, exp_anim = 10, effect = "Gilded Card",    label = "Gilded Card",    config = {bonus = 25, p_dollars = 1, h_dollars = 2}},
        m_exp2_12 = {max = 500, order = 32, name = "Glacier Card",   set = "Enhanced", pos = {x=4,y=11}, exp_anim = 6,  effect = "Glacier Card",   label = "Glacier Card",   config = {bonus = 45, extra = 10}},
        m_exp2_13 = {max = 500, order = 33, name = "Arcane Card",    set = "Enhanced", pos = {x=5,y=11}, exp_anim = 8,  effect = "Arcane Card",    label = "Arcane Card",    config = {bonus = 25, mult = 4, extra = 4}},
        m_exp2_14 = {max = 500, order = 34, name = "Storm Card",     set = "Enhanced", pos = {x=6,y=11}, exp_anim = 4,  effect = "Storm Card",     label = "Storm Card",     config = {bonus = 35, extra = 1}},
        m_exp2_15 = {max = 500, order = 35, name = "Starlight Card", set = "Enhanced", pos = {x=0,y=12}, exp_anim = 2,  effect = "Starlight Card", label = "Starlight Card", config = {bonus = 30, mult = 3, extra = 5}},
        m_exp2_16 = {max = 500, order = 36, name = "Shadow Card",    set = "Enhanced", pos = {x=1,y=12}, exp_anim = 11, exp_dark_card = true, effect = "Shadow Card",    label = "Shadow Card",    config = {extra = 1.35}},
        m_exp2_17 = {max = 500, order = 37, name = "Diamond Card",   set = "Enhanced", pos = {x=2,y=12}, exp_anim = 9,  effect = "Diamond Card",   label = "Diamond Card",   config = {bonus = 35, mult = 3, p_dollars = 2}},
        m_exp2_18 = {max = 500, order = 38, name = "Aurora Card",    set = "Enhanced", pos = {x=3,y=12}, exp_anim = 3,  effect = "Aurora Card",    label = "Aurora Card",    config = {bonus = 25, Xmult = 1.25}},
        m_exp2_19 = {max = 500, order = 39, name = "Inferno Card",   set = "Enhanced", pos = {x=4,y=12}, exp_anim = 1,  effect = "Inferno Card",   label = "Inferno Card",   config = {mult = 10, extra = 5}},
        m_exp2_20 = {max = 500, order = 40, name = "Chrono Card",    set = "Enhanced", pos = {x=5,y=12}, exp_anim = 4,  effect = "Chrono Card",    label = "Chrono Card",    config = {bonus = 30, extra = 1}},
        -- v9 Gold Economy Enhancements (Enhancers.png row 16, cols 0..4)
        m_exp_g01 = {max = 500, order = 41, name = "Bullion Card",   set = "Enhanced", pos = {x=0,y=16}, exp_anim = 10, effect = "Bullion Card",   label = "Bullion Card",   config = {bonus = 30, extra = 5}},
        m_exp_g02 = {max = 500, order = 42, name = "Gilt Edge Card", set = "Enhanced", pos = {x=1,y=16}, exp_anim = 9,  effect = "Gilt Edge Card", label = "Gilt Edge Card", config = {mult = 4, extra = 4}},
        m_exp_g03 = {max = 500, order = 43, name = "Aurelia Card",   set = "Enhanced", pos = {x=2,y=16}, exp_anim = 0,  effect = "Aurelia Card",   label = "Aurelia Card",   config = {extra = 0.05}},
        m_exp_g04 = {max = 500, order = 44, name = "Vaulted Card",   set = "Enhanced", pos = {x=3,y=16}, exp_anim = 3,  effect = "Vaulted Card",   label = "Vaulted Card",   config = {bonus = 45, extra = 6}},
        m_exp_g05 = {max = 500, order = 45, name = "Sovereign Card", set = "Enhanced", pos = {x=4,y=16}, exp_anim = 11, effect = "Sovereign Card", label = "Sovereign Card", config = {bonus = 20, mult = 3, p_dollars = 2, extra = 6}},
    }
    for k, v in pairs(enhancements) do P[k] = v end

    -- 20 NEW DECKS (Enhancers.png rows 7..9)
    local decks = {
        b_exp_01 = {name = "Merchant Deck",   stake = 1, unlocked = true, discovered = true, order = 17, pos = {x=0,y=7}, set = "Back", config = {dollars = 8, voucher = 'v_exp_shop1', discards = -1}},
        b_exp_02 = {name = "Scholar Deck",    stake = 1, unlocked = true, discovered = true, order = 18, pos = {x=1,y=7}, set = "Back", config = {voucher = 'v_exp_cons1', exp_random_planets = 2}},
        b_exp_03 = {name = "Vault Deck",      stake = 1, unlocked = true, discovered = true, order = 19, pos = {x=2,y=7}, set = "Back", config = {dollars = 15, voucher = 'v_seed_money', hands = -1}},
        b_exp_04 = {name = "Tempo Deck",      stake = 1, unlocked = true, discovered = true, order = 20, pos = {x=3,y=7}, set = "Back", config = {hands = 1, discards = 1, hand_size = -1}},
        b_exp_05 = {name = "Alchemist Deck",  stake = 1, unlocked = true, discovered = true, order = 21, pos = {x=4,y=7}, set = "Back", config = {consumable_slot = 1, exp_random_tarots = 2}},
        b_exp_06 = {name = "Astronomer Deck", stake = 1, unlocked = true, discovered = true, order = 22, pos = {x=5,y=7}, set = "Back", config = {voucher = 'v_planet_merchant', exp_start_planets = {'c_exp_p13'}}},
        b_exp_07 = {name = "Royal Deck",      stake = 1, unlocked = true, discovered = true, order = 23, pos = {x=6,y=7}, set = "Back", config = {voucher = 'v_royal_decree', discards = -1, exp_gold_kings = true}},
        b_exp_08 = {name = "Relic Deck",      stake = 1, unlocked = true, discovered = true, order = 24, pos = {x=0,y=8}, set = "Back", config = {exp_random_enh = 6}},
        b_exp_09 = {name = "Twin Deck",       stake = 1, unlocked = true, discovered = true, order = 25, pos = {x=1,y=8}, set = "Back", config = {hand_size = 1, voucher = 'v_exp_pack1', discards = -1}},
        b_exp_10 = {name = "Gambler Deck",    stake = 1, unlocked = true, discovered = true, order = 26, pos = {x=2,y=8}, set = "Back", config = {dollars = 10, reroll_discount = 2, no_interest = true}},
        b_exp_11 = {name = "Obsidian Deck",   stake = 1, unlocked = true, discovered = true, order = 27, pos = {x=3,y=8}, set = "Back", config = {consumables = {'c_eclipse'}, exp_enh_cards = {key = 'm_obsidian', count = 2}, ante_scaling = 1.15}},
        b_exp_12 = {name = "Frostbite Deck",  stake = 1, unlocked = true, discovered = true, order = 28, pos = {x=4,y=8}, set = "Back", config = {discards = 1, exp_enh_cards = {key = 'm_exp_frost', count = 4}}},
        b_exp_13 = {name = "Crimson Deck",    stake = 1, unlocked = true, discovered = true, order = 29, pos = {x=5,y=8}, set = "Back", config = {hands = 1, discards = -1, exp_enh_cards = {key = 'm_exp_ruby', count = 4}}},
        b_exp_14 = {name = "Emerald Deck",    stake = 1, unlocked = true, discovered = true, order = 30, pos = {x=6,y=8}, set = "Back", config = {dollars = 4, exp_enh_cards = {key = 'm_exp_jade', count = 4}}},
        b_exp_15 = {name = "Sapphire Deck",   stake = 1, unlocked = true, discovered = true, order = 31, pos = {x=0,y=9}, set = "Back", config = {hand_size = 1, hands = -1, exp_enh_cards = {key = 'm_exp_sapphire', count = 4}}},
        b_exp_16 = {name = "Prism Deck",      stake = 1, unlocked = true, discovered = true, order = 32, pos = {x=1,y=9}, set = "Back", config = {exp_enh_pair = {{key = 'm_exp_prism', count = 2}, {key = 'm_exp_quartz', count = 2}}}},
        b_exp_17 = {name = "Gilded Deck",     stake = 1, unlocked = true, discovered = true, order = 33, pos = {x=2,y=9}, set = "Back", config = {dollars = 6, exp_enh_cards = {key = 'm_exp_amber', count = 4}}},
        b_exp_18 = {name = "Clockwork Deck",  stake = 1, unlocked = true, discovered = true, order = 34, pos = {x=3,y=9}, set = "Back", config = {voucher = 'v_exp_score1', hands = 1, discards = -1}},
        b_exp_19 = {name = "Trickster Deck",  stake = 1, unlocked = true, discovered = true, order = 35, pos = {x=4,y=9}, set = "Back", config = {joker_slot = 1, hand_size = -1, exp_enh_cards = {key = 'm_exp_velvet', count = 4}}},
        b_exp_20 = {name = "Fool's Deck",     stake = 1, unlocked = true, discovered = true, order = 36, pos = {x=5,y=9}, set = "Back", config = {consumables = {'c_fool'}, exp_extra_fools = {'H_F', 'S_F'}, ante_scaling = 1.1}},
    }
    for k, v in pairs(decks) do P[k] = v end

    -- 20 NEW PLANET CARDS (Tarots.png rows 6..7, cols 0..9)
    local planets = {
        c_exp_p01 = {order = 13, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Phobos",    pos = {x=0,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'High Card',       exp_planet = 'moon', bonus_dollars = 1}},
        c_exp_p02 = {order = 14, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Europa",    pos = {x=1,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Pair',            exp_planet = 'moon', bonus_dollars = 1}},
        c_exp_p03 = {order = 15, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Titan",     pos = {x=2,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Two Pair',        exp_planet = 'moon', bonus_dollars = 1}},
        c_exp_p04 = {order = 16, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Io",        pos = {x=3,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Three of a Kind', exp_planet = 'moon', bonus_dollars = 1}},
        c_exp_p05 = {order = 17, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Ganymede",  pos = {x=4,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Straight',        exp_planet = 'moon', bonus_dollars = 1}},
        c_exp_p06 = {order = 18, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Callisto",  pos = {x=5,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Flush',           exp_planet = 'moon', bonus_dollars = 1}},
        c_exp_p07 = {order = 19, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Triton",    pos = {x=6,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Full House',      exp_planet = 'moon', bonus_dollars = 1}},
        c_exp_p08 = {order = 20, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Enceladus", pos = {x=7,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Four of a Kind',  exp_planet = 'moon', bonus_dollars = 1}},
        c_exp_p09 = {order = 21, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Charon",    pos = {x=8,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Straight Flush',  exp_planet = 'moon', bonus_dollars = 1}},
        c_exp_p10 = {order = 22, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Oberon",    pos = {x=9,y=6}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Five of a Kind',  exp_planet = 'moon', bonus_dollars = 1, softlock = true}},
        c_exp_p11 = {order = 23, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Titania",   pos = {x=0,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Flush House',     exp_planet = 'moon', bonus_dollars = 1, softlock = true}},
        c_exp_p12 = {order = 24, discovered = true, cost = 3, consumeable = true, freq = 1, name = "Rhea",      pos = {x=1,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {hand_type = 'Flush Five',      exp_planet = 'moon', bonus_dollars = 1, softlock = true}},
        c_exp_p13 = {order = 25, discovered = true, cost = 4, consumeable = true, freq = 1, name = "Sirius",    pos = {x=2,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {exp_planet = 'dual', exp_hand_types = {'High Card', 'Pair'}}},
        c_exp_p14 = {order = 26, discovered = true, cost = 4, consumeable = true, freq = 1, name = "Vega",      pos = {x=3,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {exp_planet = 'dual', exp_hand_types = {'Two Pair', 'Three of a Kind'}}},
        c_exp_p15 = {order = 27, discovered = true, cost = 4, consumeable = true, freq = 1, name = "Polaris",   pos = {x=4,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {exp_planet = 'dual', exp_hand_types = {'Straight', 'Flush'}}},
        c_exp_p16 = {order = 28, discovered = true, cost = 4, consumeable = true, freq = 1, name = "Orion",     pos = {x=5,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {exp_planet = 'dual', exp_hand_types = {'Full House', 'Four of a Kind'}}},
        c_exp_p17 = {order = 29, discovered = true, cost = 4, consumeable = true, freq = 1, name = "Rigel",     pos = {x=6,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {exp_planet = 'dual', exp_hand_types = {'Pair', 'Full House'}}},
        c_exp_p18 = {order = 30, discovered = true, cost = 4, consumeable = true, freq = 1, name = "Altair",    pos = {x=7,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {exp_planet = 'dual', exp_hand_types = {'High Card', 'Straight'}}},
        c_exp_p19 = {order = 31, discovered = true, cost = 4, consumeable = true, freq = 1, name = "Pulsar",    pos = {x=8,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {exp_planet = 'pulsar', bonus_dollars = 2}},
        c_exp_p20 = {order = 32, discovered = true, cost = 4, consumeable = true, freq = 1, name = "Quasar",    pos = {x=9,y=7}, set = "Planet", effect = "Hand Upgrade", cost_mult = 1.0, config = {exp_planet = 'quasar', count = 2}},
    }
    for k, v in pairs(planets) do P[k] = v end

    -- v9 5 NEW GOLD CONSUMABLES / TAROTS (Tarots.png row 8, cols 0..4)
    local gold_tarots = {
        c_exp_g01 = {order = 24, discovered = true, cost = 4, consumeable = true, freq = 1, name = "The Mint",        pos = {x=0,y=8}, set = "Tarot", effect = "Gold Tarot", cost_mult = 1.0, config = {exp_gold_tarot = 'mint', gold = 1, dollars = 5}},
        c_exp_g02 = {order = 25, discovered = true, cost = 4, consumeable = true, freq = 1, name = "The Crucible",    pos = {x=1,y=8}, set = "Tarot", effect = "Gold Tarot", cost_mult = 1.0, config = {exp_gold_tarot = 'crucible', max_highlighted = 2, mod_num = 2}},
        c_exp_g03 = {order = 26, discovered = true, cost = 5, consumeable = true, freq = 1, name = "Golden Touch",    pos = {x=2,y=8}, set = "Tarot", effect = "Gold Tarot", cost_mult = 1.0, config = {exp_gold_tarot = 'touch', max_highlighted = 1, mod_num = 1}},
        c_exp_g04 = {order = 27, discovered = true, cost = 5, consumeable = true, freq = 1, name = "The Tribute",     pos = {x=3,y=8}, set = "Tarot", effect = "Gold Tarot", cost_mult = 1.0, config = {exp_gold_tarot = 'tribute', cost_dollars = 15, gold = 2}},
        c_exp_g05 = {order = 28, discovered = true, cost = 4, consumeable = true, freq = 1, name = "Relic Appraisal", pos = {x=4,y=8}, set = "Tarot", effect = "Gold Tarot", cost_mult = 1.0, config = {exp_gold_tarot = 'appraise', per_relic_gold = 1, per_relic_dollars = 4}},
    }
    for k, v in pairs(gold_tarots) do P[k] = v end

    -- 6 NEW BOOSTER PACKS (boosters.png row 9 cols 0..3, row 10 cols 0..1)
    local packs = {
        p_exp_beta_1  = {order = 33, discovered = true, name = "Beta Joker Pack",    weight = 0.45, kind = 'ExpBeta',  cost = 6, pos = {x=0,y=9},  atlas = 'Booster', set = 'Booster', config = {extra = 3, choose = 1}},
        p_exp_beta_2  = {order = 34, discovered = true, name = "Mega Beta Pack",     weight = 0.15, kind = 'ExpBeta',  cost = 9, pos = {x=1,y=9},  atlas = 'Booster', set = 'Booster', config = {extra = 5, choose = 2}},
        p_exp_exo_1   = {order = 35, discovered = true, name = "Exoplanet Pack",     weight = 0.55, kind = 'ExpExo',   cost = 5, pos = {x=2,y=9},  atlas = 'Booster', set = 'Booster', config = {extra = 3, choose = 1}},
        p_exp_exo_2   = {order = 36, discovered = true, name = "Deep Space Pack",    weight = 0.20, kind = 'ExpExo',   cost = 8, pos = {x=3,y=9},  atlas = 'Booster', set = 'Booster', config = {extra = 5, choose = 2}},
        p_exp_relic_1 = {order = 37, discovered = true, name = "Relic Card Pack",    weight = 0.45, kind = 'ExpRelic', cost = 6, pos = {x=0,y=10}, atlas = 'Booster', set = 'Booster', config = {extra = 4, choose = 1}},
        p_exp_vault_1 = {order = 38, discovered = true, name = "Eclipse Vault Pack", weight = 0.25, kind = 'ExpVault', cost = 8, pos = {x=1,y=10}, atlas = 'Booster', set = 'Booster', config = {extra = 4, choose = 1}},
    }
    for k, v in pairs(packs) do P[k] = v end
end

-- ----------------------------------------------------------------------------
-- 2. Helper Utilities
-- ----------------------------------------------------------------------------
local function exp_count_enhanced_in_deck()
    if not G.playing_cards then return 0 end
    local n = 0
    for _, c in pairs(G.playing_cards) do
        if c.config and c.config.center and c.config.center ~= G.P_CENTERS.c_base then
            n = n + 1
        end
    end
    return n
end

local function exp_count_distinct_suits(cards)
    if not cards then return 0 end
    local suits, wilds = {}, 0
    for _, c in ipairs(cards) do
        if c.ability and c.ability.name == 'Wild Card' and not c.debuff then
            wilds = wilds + 1
        elseif c.base and c.base.suit and (not c.ability or c.ability.effect ~= 'Stone Card') then
            suits[c.base.suit] = true
        end
    end
    local count = 0
    for _ in pairs(suits) do count = count + 1 end
    return math.min(4, count + wilds)
end

local function exp_count_planets_used()
    if not G.GAME or not G.GAME.consumeable_usage then return 0 end
    local total = 0
    for _, v in pairs(G.GAME.consumeable_usage) do
        if v.set == 'Planet' then total = total + (v.count or 1) end
    end
    return total
end

function exp_pick_random_seal(seed_str)
    return pseudorandom_element(EXP_CATALOG.all_seals, pseudoseed(seed_str))
end

function exp_seal_info_queue(badge_key, info_queue)
    if EXP_SEAL_COLOURS[badge_key] then
        info_queue[#info_queue + 1] = {key = badge_key, set = 'Other'}
    end
end

-- ----------------------------------------------------------------------------
-- 3. Card Enhancement & Seal Runtime Hooks (called from card.lua & common_events)
-- ----------------------------------------------------------------------------
function exp_card_extra_chips(card)
    local extra = 0
    local eff = card.ability and card.ability.effect
    if eff == 'Solar Card' and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_played == 0 then
        extra = extra + (card.ability.extra or 15)
    elseif eff == 'Nebula Card' then
        extra = extra + math.min(60, exp_count_planets_used() * (card.ability.extra or 10))
    end
    -- Runic Anvil Relic: +20 bonus Chips on every Enhanced card!
    if G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers.v_exp_rel_15 and card.config and card.config.center and card.config.center ~= G.P_CENTERS.c_base then
        extra = extra + (G.P_CENTERS.v_exp_rel_15.config.extra or 20)
    end
    -- Seal chip bonuses when scored
    if card.seal == 'Emerald' then extra = extra + 20
    elseif card.seal == 'Silver' then extra = extra + 35
    elseif card.seal == 'Prism' then extra = extra + 20
    elseif card.seal == 'Sapphire' then extra = extra + 25
    elseif card.seal == 'Jade' then extra = extra + 15
    elseif card.seal == 'Onyx' then extra = extra + 20
    elseif card.seal == 'Neon' then extra = extra + 15
    end
    return extra
end

function exp_card_extra_mult(card)
    local extra = 0
    local eff = card.ability and card.ability.effect
    if eff == 'Shadow Card' and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_left > 0 then
        extra = extra + 5
    end
    -- Runic Anvil Relic: +4 bonus Mult on every Enhanced card!
    if G.GAME and G.GAME.used_vouchers and G.GAME.used_vouchers.v_exp_rel_15 and card.config and card.config.center and card.config.center ~= G.P_CENTERS.c_base then
        extra = extra + (G.P_CENTERS.v_exp_rel_15.config.mult or 4)
    end
    -- Seal mult bonuses when scored
    if card.seal == 'Crimson' then extra = extra + 6
    elseif card.seal == 'Prism' then extra = extra + 3
    elseif card.seal == 'Topaz' then extra = extra + 4
    elseif card.seal == 'Ruby' then extra = extra + 8
    elseif card.seal == 'Solar' then
        if G.GAME and G.GAME.current_round and G.GAME.current_round.hands_played == 0 then
            extra = extra + 10
        else
            extra = extra + 4
        end
    elseif card.seal == 'Crown' then
        local id = card:get_id()
        if not (card:is_face() or id == 14 or id == 15) then
            extra = extra + 4
        end
    end
    return extra
end

function exp_card_extra_x_mult(card, base_x)
    local mult_x = (base_x and base_x > 1) and base_x or 1
    local eff = card.ability and card.ability.effect
    if eff == 'Shadow Card' and G.GAME and G.GAME.current_round and G.GAME.current_round.hands_left == 0 then
        mult_x = mult_x * (card.ability.extra or 1.35)
    elseif eff == 'Aurelia Card' then
        local g = (G.GAME and G.GAME.exp_gold) or 0
        local ax = math.min(2.0, 1.1 + g * (card.ability.extra or 0.05))
        mult_x = mult_x * ax
    end
    if card.seal == 'Obsidian' then
        mult_x = mult_x * 1.25
    elseif card.seal == 'Onyx' then
        mult_x = mult_x * 1.2
    elseif card.seal == 'Crown' then
        local id = card:get_id()
        if card:is_face() or id == 14 or id == 15 then
            mult_x = mult_x * 1.3
        end
    end
    if mult_x <= 1 then return 0 end
    return mult_x
end

function exp_card_extra_h_mult(card)
    local extra = 0
    if card.ability and card.ability.effect == 'Glacier Card' and G.GAME and G.GAME.current_round and G.GAME.current_round.discards_left == 0 then
        extra = extra + (card.ability.extra or 10)
    end
    if card.seal == 'Rose' then extra = extra + 8
    elseif card.seal == 'Silver' then extra = extra + 4
    elseif card.seal == 'Jade' then extra = extra + 6
    elseif card.seal == 'Lunar' then extra = extra + 5
    end
    return extra
end

function exp_card_extra_h_x_mult(card, base_hx)
    local hx = (base_hx and base_hx > 1) and base_hx or 1
    if card.seal == 'Pearl' then
        hx = hx * 1.2
    end
    if hx <= 1 then return 0 end
    return hx
end

function exp_card_extra_p_dollars(card)
    local extra = 0
    local eff = card.ability and card.ability.effect
    if eff == 'Crystal Card' then
        if pseudorandom('exp_cryst_d') < (G.GAME.probabilities.normal / 6) then
            extra = extra + (card.ability.extra or 4)
        end
    elseif eff == 'Volcanic Card' and G.play and #G.play.cards >= 3 then
        extra = extra + (card.ability.extra or 1)
    elseif eff == 'Inferno Card' then
        if pseudorandom('exp_inf_d') < (G.GAME.probabilities.normal / 8) then
            extra = extra + (card.ability.extra or 5)
        end
    end
    if card.seal == 'Emerald' then extra = extra + 2
    elseif card.seal == 'Prism' then extra = extra + 1
    elseif card.seal == 'Topaz' then extra = extra + 1
    end
    return extra
end

function exp_card_extra_eor(card, ret)
    if card.seal == 'Amber' then
        ret.h_dollars = (ret.h_dollars or 0) + 4
        ret.card = card
    elseif card.seal == 'Lunar' then
        ret.h_dollars = (ret.h_dollars or 0) + 2
        ret.card = card
    end
    if card.ability and card.ability.effect == 'Gilt Edge Card' and not card.debuff then
        if pseudorandom('exp_gilt_gold') < ((G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal or 1) / (card.ability.extra or 4)) then
            if ease_gold then ease_gold(1) end
            card_eval_status_text(card, 'extra', nil, nil, nil, {message = '+1G', colour = HEX('ffd854')})
        end
    end
end

function exp_on_card_discarded(card)
    if not card or card.debuff then return end
    if card.ability and card.ability.effect == 'Vaulted Card' then
        if pseudorandom('exp_vault_gold') < ((G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal or 1) / (card.ability.extra or 6)) then
            if ease_gold then ease_gold(1) end
            card_eval_status_text(card, 'extra', nil, nil, nil, {message = '+1G', colour = HEX('ffd854')})
        end
    end
end

function exp_on_card_scored(card)
    if card.debuff then return end
    local eff = card.ability and card.ability.effect
    if eff == 'Arcane Card' and G.consumeables and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
        if pseudorandom('exp_arcane_t') < (G.GAME.probabilities.normal / (card.ability.extra or 4)) then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({trigger = 'before', delay = 0.0, func = function()
                local c = create_card('Tarot', G.consumeables, nil, nil, nil, nil, nil, 'exparc')
                c:add_to_deck()
                G.consumeables:emplace(c)
                G.GAME.consumeable_buffer = 0
                return true
            end}))
            card_eval_status_text(card, 'extra', nil, nil, nil, {message = localize('k_plus_tarot'), colour = G.C.PURPLE})
        end
    elseif eff == 'Starlight Card' and G.consumeables and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
        if pseudorandom('exp_star_p') < (G.GAME.probabilities.normal / (card.ability.extra or 5)) then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({trigger = 'before', delay = 0.0, func = function()
                local c = create_card('Planet', G.consumeables, nil, nil, nil, nil, nil, 'expst')
                c:add_to_deck()
                G.consumeables:emplace(c)
                G.GAME.consumeable_buffer = 0
                return true
            end}))
            card_eval_status_text(card, 'extra', nil, nil, nil, {message = localize('k_plus_planet'), colour = G.C.SECONDARY_SET.Planet})
        end
    elseif eff == 'Bullion Card' or eff == 'Sovereign Card' then
        local denom = card.ability.extra or (eff == 'Bullion Card' and 5 or 6)
        if pseudorandom('exp_gold_enh_'..eff) < (G.GAME.probabilities.normal / denom) then
            if ease_gold then ease_gold(1) end
            card_eval_status_text(card, 'extra', nil, nil, nil, {message = '+1G', colour = HEX('ffd854')})
        end
    end
    if card.seal == 'Sapphire' and G.consumeables and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
        if pseudorandom('exp_saph_p') < (G.GAME.probabilities.normal / 4) then
            G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
            G.E_MANAGER:add_event(Event({trigger = 'before', delay = 0.0, func = function()
                local c = create_card('Planet', G.consumeables, nil, nil, nil, nil, nil, 'expsaph')
                c:add_to_deck()
                G.consumeables:emplace(c)
                G.GAME.consumeable_buffer = 0
                return true
            end}))
            card_eval_status_text(card, 'extra', nil, nil, nil, {message = localize('k_plus_planet'), colour = G.C.SECONDARY_SET.Planet})
        end
    end
end

function exp_calculate_seal_extra(card, context)
    if context.repetition then
        local reps = 0
        local eff = card.ability and card.ability.effect
        if eff == 'Aether Card' and context.cardarea == G.play then
            reps = reps + (card.ability.extra or 1)
        elseif eff == 'Storm Card' and context.cardarea == G.play and G.play and #G.play.cards >= 4 then
            reps = reps + (card.ability.extra or 1)
        elseif eff == 'Chrono Card' and (context.cardarea == G.play or context.end_of_round) then
            reps = reps + (card.ability.extra or 1)
        end
        if card.seal == 'Cyan' and context.cardarea == G.play and G.play and G.play.cards[1] == card then
            reps = reps + 1
        elseif card.seal == 'Neon' and context.cardarea == G.play then
            if pseudorandom('exp_neon_rep') < (G.GAME.probabilities.normal / 4) then
                reps = reps + 1
            end
        end
        if context.cardarea == G.play and G.GAME and G.GAME.used_vouchers and G.play and G.play.cards then
            if G.GAME.used_vouchers.v_exp_rel_06 and G.play.cards[1] == card then
                reps = reps + 1
            end
            if G.GAME.used_vouchers.v_exp_rel_13 and G.play.cards[#G.play.cards] == card then
                reps = reps + 1
            end
        end
        return reps
    end
    if context.discard then
        if card.seal == 'Void' and G.consumeables and #G.consumeables.cards + G.GAME.consumeable_buffer < G.consumeables.config.card_limit then
            if pseudorandom('exp_void_s') < (G.GAME.probabilities.normal / 3) then
                G.GAME.consumeable_buffer = G.GAME.consumeable_buffer + 1
                local ctype = (pseudorandom('exp_void_t') > 0.65) and 'Spectral' or 'Tarot'
                G.E_MANAGER:add_event(Event({trigger = 'before', delay = 0.0, func = function()
                    local c = create_card(ctype, G.consumeables, nil, nil, nil, nil, nil, 'expvd')
                    c:add_to_deck()
                    G.consumeables:emplace(c)
                    G.GAME.consumeable_buffer = 0
                    return true
                end}))
                card_eval_status_text(card, 'extra', nil, nil, nil, {message = (ctype == 'Spectral' and '+1 Spectral' or localize('k_plus_tarot')), colour = G.C.SECONDARY_SET[ctype] or G.C.PURPLE})
            end
        elseif card.seal == 'Copper' then
            if pseudorandom('exp_cop_d') < (G.GAME.probabilities.normal / 2) then
                ease_dollars(2)
                card_eval_status_text(card, 'dollars', 2)
            end
        end
    end
    return 0
end

-- ----------------------------------------------------------------------------
-- 4. Joker Tooltip loc_vars, Dollar Bonus, & Scoring Calculations (All 40!)
-- ----------------------------------------------------------------------------
function exp_joker_loc_vars(card)
    local name = card.ability.name
    local ex = card.ability.extra
    if not ex then return nil end
    -- v3 Jokers
    if name == 'Copper Penny' then
        return {ex.dollars, ex.cards_per, ex.max_dollars, math.min(ex.max_dollars, math.floor((ex.scored or 0) / ex.cards_per) * ex.dollars)}
    elseif name == 'Silver Lining' then return {ex.chips, ex.mult}
    elseif name == 'Tallyman' then return {ex.gain, ex.chips}
    elseif name == 'Ace Collector' then return {ex.chips, ex.mult}
    elseif name == 'Lucky Penny' then return {G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal or 1, ex.odds, ex.dollars}
    elseif name == 'Tailor' then return {ex.mult}
    elseif name == 'Odd Escalator' then return {ex.mult, ex.chips}
    elseif name == 'Clockwork' then return {ex.gain, ex.mult}
    elseif name == 'Iron Vault' then
        local cur = G.GAME and math.min(ex.max_chips, math.max(0, (G.GAME.dollars or 0) * ex.chips_per)) or 0
        return {ex.chips_per, ex.max_chips, cur}
    elseif name == 'Glass Blower' then
        local enh_cnt = exp_count_enhanced_in_deck()
        return {ex.chips_per, ex.mult, enh_cnt * ex.chips_per}
    elseif name == 'Stargazer' then return {ex.gain, ex.chips}
    elseif name == 'Combo Streak' then return {ex.gain, ex.mult}
    elseif name == "Fool's Mask" then return {ex.xmult}
    elseif name == 'Alchemist' then return {ex.bonus_dollars, ex.gain, ex.mult}
    elseif name == 'Royal Tax' then return {ex.dollars, ex.mult}
    elseif name == 'Prism Keeper' then return {ex.xmult}
    elseif name == 'Obsidian Forge' then
        local obs = count_obsidian_cards and count_obsidian_cards() or 0
        return {ex.chips, ex.mult, obs * ex.chips, obs * ex.mult}
    elseif name == 'Debt Collector' then return {ex.xmult, ex.max_dollars}
    elseif name == 'The Architect' then return {card.ability.h_size or 1, ex.chips_per}
    elseif name == 'Chronomancer' then return {ex.xmult}
    -- v4 Jokers
    elseif name == 'Loaded Dice' then return {ex.chips, ex.mult, G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal or 1, ex.odds, ex.dollars}
    elseif name == 'Golden Compass' then return {ex.chips, ex.mult}
    elseif name == 'Wax Stamp' then return {ex.mult, ex.per_seal}
    elseif name == 'Pocket Watch' then return {ex.dollars, ex.max_hands}
    elseif name == 'Lucky Horseshoe' then return {G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal or 1, ex.odds, ex.chips, ex.dollars}
    elseif name == "Joker's Lantern" then return {ex.chips, ex.mult}
    elseif name == "Merchant's Ledger" then
        local sv = card.sell_cost or 3
        return {ex.val_gain, ex.mult_per, math.floor(sv / 3) * ex.mult_per}
    elseif name == 'Crystal Ball' then
        local cnt = G.consumeables and #G.consumeables.cards or 0
        return {ex.chips_per, ex.bonus_mult, cnt * ex.chips_per}
    elseif name == 'Casino Chip Stack' then
        local cur = G.GAME and math.max(0, math.floor((G.GAME.dollars or 0) / ex.step) * ex.chips_per) or 0
        return {ex.chips_per, ex.step, cur}
    elseif name == 'Magic Hat' then return {ex.mult, ex.seal_chips}
    elseif name == 'Phoenix Feather' then return {ex.gain, ex.mult}
    elseif name == 'Star Map' then return {ex.gain, ex.mult}
    elseif name == 'Royal Goblet' then return {ex.chips, ex.mult}
    elseif name == 'Mirror Shard' then return {ex.reps}
    elseif name == 'Cursed Dice' then return {ex.xmult}
    elseif name == 'Astral Bell' then return {ex.xmult}
    elseif name == 'Dragon Hoard' then
        local dol = G.GAME and math.max(0, G.GAME.dollars or 0) or 0
        local cur = math.min(ex.max_x, ex.base + math.floor(dol / ex.per_dollars) * ex.step_x)
        return {ex.base, ex.step_x, ex.per_dollars, ex.max_x, cur}
    elseif name == 'Eclipse Monolith' then return {ex.xmult}
    elseif name == 'Prism Diamond' then return {ex.xmult}
    elseif name == 'Grand Orrery' then return {ex.gain, ex.xmult}
    -- v9 Gold Jokers
    elseif name == 'Gold Digger' then
        local g = (G.GAME and G.GAME.exp_gold) or 0
        return {ex.boss_gold, ex.dollars_per, ex.max_dollars, math.min(ex.max_dollars, g * ex.dollars_per)}
    elseif name == 'Gilded Fool' then
        local g = (G.GAME and G.GAME.exp_gold) or 0
        return {ex.per_gold, ex.max_x, math.min(ex.max_x, 1 + g * ex.per_gold)}
    elseif name == 'Auric Alchemist' then
        local g = (G.GAME and G.GAME.exp_gold) or 0
        local prob = (G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal) or 1
        return {prob, ex.odds, ex.mult_per, g * ex.mult_per}
    elseif name == 'Relic Keeper' then
        local rc = (G.exp_relics and G.exp_relics.cards) and #G.exp_relics.cards or 0
        return {ex.chips, ex.mult, rc * ex.chips, rc * ex.mult}
    elseif name == 'Midas Tax' then
        return {ex.t1, ex.t2}
    end
    return nil
end

function exp_calculate_dollar_bonus(card)
    local name = card.ability.name
    local ex = card.ability.extra
    if name == 'Copper Penny' then
        local payout = math.min(ex.max_dollars, math.floor((ex.scored or 0) / ex.cards_per) * ex.dollars)
        ex.scored = 0
        if payout > 0 then return payout end
    elseif name == 'Pocket Watch' then
        if G.GAME and G.GAME.current_round and (G.GAME.current_round.hands_played or 99) <= ex.max_hands then
            return ex.dollars
        end
    elseif name == 'Gold Digger' then
        local g = (G.GAME and G.GAME.exp_gold) or 0
        local payout = math.min(ex.max_dollars, g * ex.dollars_per)
        if payout > 0 then return payout end
    end
    return nil
end

function exp_calculate_joker(card, context)
    local name = card.ability.name
    local ex = card.ability.extra
    if not ex then return nil end

    -- Retrigger Joker (Mirror Shard)
    if context.repetition and context.cardarea == G.play then
        if name == 'Mirror Shard' and context.scoring_hand and #context.scoring_hand >= 2 then
            local first_c = context.scoring_hand[1]
            local last_c  = context.scoring_hand[#context.scoring_hand]
            if (context.other_card == first_c or context.other_card == last_c) and first_c.base and last_c.base and first_c:is_suit(last_c.base.suit) then
                return {message = localize('k_again_ex'), repetitions = ex.reps, card = card}
            end
        end
        return nil
    end

    -- Individual scored card triggers
    if context.individual and context.cardarea == G.play then
        local oc = context.other_card
        local id = oc:get_id()
        if name == 'Copper Penny' and not context.blueprint then
            ex.scored = (ex.scored or 0) + 1
            return nil
        elseif name == 'Ace Collector' and (id == 14 or id == 15) then
            return {chips = ex.chips, mult = ex.mult, card = card}
        elseif name == 'Lucky Penny' then
            if pseudorandom('exp_penny') < (G.GAME.probabilities.normal / ex.odds) then
                G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + ex.dollars
                G.E_MANAGER:add_event(Event({func = function() G.GAME.dollar_buffer = 0; return true end}))
                return {dollars = ex.dollars, card = card}
            end
        elseif name == "Fool's Mask" and id == 15 then
            return {x_mult = ex.xmult, card = card}
        elseif name == 'Royal Tax' and (id == 11 or id == 12 or id == 13) then
            G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + ex.dollars
            G.E_MANAGER:add_event(Event({func = function() G.GAME.dollar_buffer = 0; return true end}))
            return {dollars = ex.dollars, mult = ex.mult, card = card}
        elseif name == 'Loaded Dice' and id == 6 then
            local res = {chips = ex.chips, mult = ex.mult, card = card}
            if pseudorandom('exp_ldice') < (G.GAME.probabilities.normal / ex.odds) then
                G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + ex.dollars
                G.E_MANAGER:add_event(Event({func = function() G.GAME.dollar_buffer = 0; return true end}))
                res.dollars = ex.dollars
            end
            return res
        elseif name == 'Lucky Horseshoe' and oc.config and oc.config.center ~= G.P_CENTERS.c_base then
            if pseudorandom('exp_hshoe') < (G.GAME.probabilities.normal / ex.odds) then
                G.GAME.dollar_buffer = (G.GAME.dollar_buffer or 0) + ex.dollars
                G.E_MANAGER:add_event(Event({func = function() G.GAME.dollar_buffer = 0; return true end}))
                return {chips = ex.chips, dollars = ex.dollars, card = card}
            end
        elseif name == 'Royal Goblet' and (id == 12 or id == 13 or id == 15) then
            return {chips = ex.chips, mult = ex.mult, card = card}
        elseif name == 'Astral Bell' and (oc.seal or (oc.config and oc.config.center ~= G.P_CENTERS.c_base)) then
            return {x_mult = ex.xmult, card = card}
        elseif name == 'Eclipse Monolith' then
            local ef = oc.ability and oc.ability.effect
            if ef == 'Obsidian Card' or ef == 'Ember Card' or ef == 'Volcanic Card' or ef == 'Inferno Card' then
                return {x_mult = ex.xmult, card = card}
            end
        end
        return nil
    end

    -- Pre-hand scaling triggers
    if context.before and not context.blueprint then
        if name == 'Tallyman' then
            ex.chips = ex.chips + ex.gain
            return {message = localize('k_upgrade_ex'), colour = G.C.CHIPS, card = card}
        elseif name == 'Combo Streak' then
            if ex.last_hand == context.scoring_name then
                ex.mult = ex.mult + ex.gain
                return {message = localize('k_upgrade_ex'), colour = G.C.MULT, card = card}
            else
                local had = ex.mult > 0
                ex.last_hand = context.scoring_name
                ex.mult = ex.gain
                if had then return {message = localize('k_reset'), colour = G.C.RED, card = card} end
            end
        elseif name == 'Phoenix Feather' and G.GAME.current_round.hands_left == 0 then
            ex.mult = ex.mult + ex.gain
            return {message = localize('k_upgrade_ex'), colour = G.C.MULT, card = card}
        end
        return nil
    end

    -- Consumable used trigger (Stargazer, Star Map, Grand Orrery)
    if context.using_consumeable and not context.blueprint then
        if context.consumeable and context.consumeable.ability.set == 'Planet' then
            if name == 'Stargazer' then
                ex.chips = ex.chips + ex.gain
                card_eval_status_text(card, 'extra', nil, nil, nil, {message = localize{type='variable', key='a_chips', vars={ex.chips}}, colour = G.C.CHIPS})
            elseif name == 'Star Map' then
                ex.mult = ex.mult + ex.gain
                card_eval_status_text(card, 'extra', nil, nil, nil, {message = localize{type='variable', key='a_mult', vars={ex.mult}}, colour = G.C.MULT})
            elseif name == 'Grand Orrery' then
                ex.xmult = ex.xmult + ex.gain
                card_eval_status_text(card, 'extra', nil, nil, nil, {message = localize{type='variable', key='a_xmult', vars={ex.xmult}}, colour = G.C.MULT})
            end
        end
        return nil
    end

    -- Selling consumable trigger (Alchemist)
    if context.selling_card and not context.blueprint then
        if name == 'Alchemist' and context.card and context.card.ability and context.card.ability.consumeable then
            ex.mult = ex.mult + ex.gain
            ease_dollars(ex.bonus_dollars)
            card_eval_status_text(card, 'extra', nil, nil, nil, {message = localize('k_upgrade_ex'), colour = G.C.MULT})
        end
        return nil
    end

    -- End of round triggers
    if context.end_of_round and not context.repetition and not context.individual and not context.blueprint then
        if name == 'Clockwork' then
            ex.mult = ex.mult + ex.gain
            return {message = localize('k_upgrade_ex'), colour = G.C.MULT, card = card}
        elseif name == 'Tallyman' and G.GAME.blind and G.GAME.blind.boss then
            ex.chips = 0
            return {message = localize('k_reset'), colour = G.C.CHIPS, card = card}
        elseif name == "Merchant's Ledger" then
            card.ability.extra_value = (card.ability.extra_value or 0) + ex.val_gain
            card:set_cost()
            return {message = localize('k_val_up'), colour = G.C.MONEY, card = card}
        end
        return nil
    end

    -- Main Joker scoring step
    if context.joker_main then
        if name == 'Silver Lining' and G.GAME.current_round.discards_left == 0 then
            return {message = '+'..ex.chips..' / +'..ex.mult, chip_mod = ex.chips, mult_mod = ex.mult, colour = G.C.MULT}
        elseif name == 'Tallyman' and ex.chips > 0 then
            return {message = localize{type='variable', key='a_chips', vars={ex.chips}}, chip_mod = ex.chips}
        elseif name == 'Tailor' and exp_count_distinct_suits(context.scoring_hand) >= 2 then
            return {message = localize{type='variable', key='a_mult', vars={ex.mult}}, mult_mod = ex.mult}
        elseif name == 'Odd Escalator' then
            local has_odd, has_face = false, false
            for _, c in ipairs(context.scoring_hand or {}) do
                local id = c:get_id()
                if id == 14 or id == 9 or id == 7 or id == 5 or id == 3 then has_odd = true end
                if c:is_face() or id == 15 then has_face = true end
            end
            if has_odd and has_face then
                return {message = '+'..ex.chips..' / +'..ex.mult, chip_mod = ex.chips, mult_mod = ex.mult, colour = G.C.BLUE}
            elseif has_odd then
                return {message = localize{type='variable', key='a_mult', vars={ex.mult}}, mult_mod = ex.mult}
            end
        elseif name == 'Clockwork' and ex.mult > 0 then
            return {message = localize{type='variable', key='a_mult', vars={ex.mult}}, mult_mod = ex.mult}
        elseif name == 'Iron Vault' then
            local chips = math.min(ex.max_chips, math.max(0, (G.GAME.dollars + (G.GAME.dollar_buffer or 0)) * ex.chips_per))
            if chips > 0 then return {message = localize{type='variable', key='a_chips', vars={chips}}, chip_mod = chips} end
        elseif name == 'Glass Blower' then
            local cnt = exp_count_enhanced_in_deck()
            if cnt > 0 then
                local chips = cnt * ex.chips_per
                return {message = '+'..chips..' / +'..ex.mult, chip_mod = chips, mult_mod = ex.mult, colour = G.C.CHIPS}
            end
        elseif name == 'Stargazer' and ex.chips > 0 then
            return {message = localize{type='variable', key='a_chips', vars={ex.chips}}, chip_mod = ex.chips}
        elseif name == 'Combo Streak' and ex.mult > 0 then
            return {message = localize{type='variable', key='a_mult', vars={ex.mult}}, mult_mod = ex.mult}
        elseif name == 'Alchemist' and ex.mult > 0 then
            return {message = localize{type='variable', key='a_mult', vars={ex.mult}}, mult_mod = ex.mult}
        elseif name == 'Prism Keeper' and exp_count_distinct_suits(context.scoring_hand) >= 3 then
            return {message = localize{type='variable', key='a_xmult', vars={ex.xmult}}, Xmult_mod = ex.xmult}
        elseif name == 'Obsidian Forge' then
            local obs = count_obsidian_cards and count_obsidian_cards() or 0
            if obs > 0 then
                return {message = '+'..(obs * ex.chips)..' / +'..(obs * ex.mult), chip_mod = obs * ex.chips, mult_mod = obs * ex.mult, colour = G.C.MULT}
            end
        elseif name == 'Debt Collector' and (G.GAME.dollars + (G.GAME.dollar_buffer or 0)) <= ex.max_dollars then
            return {message = localize{type='variable', key='a_xmult', vars={ex.xmult}}, Xmult_mod = ex.xmult}
        elseif name == 'The Architect' and G.hand and #G.hand.cards > 0 then
            local chips = #G.hand.cards * ex.chips_per
            return {message = localize{type='variable', key='a_chips', vars={chips}}, chip_mod = chips}
        elseif name == 'Chronomancer' and G.GAME.current_round.hands_left == 0 then
            return {message = localize{type='variable', key='a_xmult', vars={ex.xmult}}, Xmult_mod = ex.xmult}
        -- v4 Main Joker scoring
        elseif name == 'Golden Compass' and context.poker_hands and (next(context.poker_hands['Straight']) or next(context.poker_hands['Flush'])) then
            return {message = '+'..ex.chips..' / +'..ex.mult, chip_mod = ex.chips, mult_mod = ex.mult, colour = G.C.CHIPS}
        elseif name == 'Wax Stamp' then
            local seals = 0
            for _, c in ipairs(context.scoring_hand or {}) do if c.seal then seals = seals + 1 end end
            if seals > 0 then
                local m = ex.mult + (seals - 1) * ex.per_seal
                return {message = localize{type='variable', key='a_mult', vars={m}}, mult_mod = m}
            end
        elseif name == "Joker's Lantern" and G.GAME.current_round.hands_played == 0 then
            return {message = '+'..ex.chips..' / +'..ex.mult, chip_mod = ex.chips, mult_mod = ex.mult, colour = G.C.CHIPS}
        elseif name == "Merchant's Ledger" then
            local m = math.floor((card.sell_cost or 0) / 3) * ex.mult_per
            if m > 0 then return {message = localize{type='variable', key='a_mult', vars={m}}, mult_mod = m} end
        elseif name == 'Crystal Ball' and G.consumeables and #G.consumeables.cards > 0 then
            local chips = #G.consumeables.cards * ex.chips_per
            local mult = (#G.consumeables.cards >= 2) and ex.bonus_mult or 0
            if mult > 0 then
                return {message = '+'..chips..' / +'..mult, chip_mod = chips, mult_mod = mult, colour = G.C.PURPLE}
            end
            return {message = localize{type='variable', key='a_chips', vars={chips}}, chip_mod = chips}
        elseif name == 'Casino Chip Stack' then
            local dol = math.max(0, (G.GAME.dollars + (G.GAME.dollar_buffer or 0)))
            local chips = math.floor(dol / ex.step) * ex.chips_per
            if chips > 0 then return {message = localize{type='variable', key='a_chips', vars={chips}}, chip_mod = chips} end
        elseif name == 'Magic Hat' then
            local m = (context.poker_hands and (next(context.poker_hands['Pair']) or next(context.poker_hands['Two Pair']))) and ex.mult or 0
            local sc = 0
            for _, c in ipairs(G.hand and G.hand.cards or {}) do if c.seal then sc = sc + 1 end end
            local chips = sc * ex.seal_chips
            if m > 0 and chips > 0 then
                return {message = '+'..chips..' / +'..m, chip_mod = chips, mult_mod = m, colour = G.C.MULT}
            elseif m > 0 then
                return {message = localize{type='variable', key='a_mult', vars={m}}, mult_mod = m}
            elseif chips > 0 then
                return {message = localize{type='variable', key='a_chips', vars={chips}}, chip_mod = chips}
            end
        elseif name == 'Phoenix Feather' and ex.mult > 0 then
            return {message = localize{type='variable', key='a_mult', vars={ex.mult}}, mult_mod = ex.mult}
        elseif name == 'Star Map' and ex.mult > 0 then
            return {message = localize{type='variable', key='a_mult', vars={ex.mult}}, mult_mod = ex.mult}
        elseif name == 'Cursed Dice' and context.poker_hands and next(context.poker_hands['Pair']) then
            return {message = localize{type='variable', key='a_xmult', vars={ex.xmult}}, Xmult_mod = ex.xmult}
        elseif name == 'Dragon Hoard' then
            local dol = math.max(0, (G.GAME.dollars + (G.GAME.dollar_buffer or 0)))
            local xm = math.min(ex.max_x, ex.base + math.floor(dol / ex.per_dollars) * ex.step_x)
            return {message = localize{type='variable', key='a_xmult', vars={xm}}, Xmult_mod = xm}
        elseif name == 'Prism Diamond' then
            local mods, cnt = {}, 0
            for _, c in ipairs(context.scoring_hand or {}) do
                if c.config and c.config.center ~= G.P_CENTERS.c_base then
                    local k = 'e_'..c.config.center.key
                    if not mods[k] then mods[k] = true; cnt = cnt + 1 end
                end
                if c.seal then
                    local k = 's_'..c.seal
                    if not mods[k] then mods[k] = true; cnt = cnt + 1 end
                end
            end
            if cnt >= 2 then
                return {message = localize{type='variable', key='a_xmult', vars={ex.xmult}}, Xmult_mod = ex.xmult}
            end
        elseif name == 'Grand Orrery' and ex.xmult > 1 then
            return {message = localize{type='variable', key='a_xmult', vars={ex.xmult}}, Xmult_mod = ex.xmult}
        elseif name == 'Gilded Fool' then
            local g = (G.GAME and G.GAME.exp_gold) or 0
            local xm = math.min(ex.max_x, 1 + g * ex.per_gold)
            if xm > 1 then
                return {message = localize{type='variable', key='a_xmult', vars={xm}}, Xmult_mod = xm}
            end
        elseif name == 'Auric Alchemist' then
            local g = (G.GAME and G.GAME.exp_gold) or 0
            local m = g * ex.mult_per
            if m > 0 then
                return {message = localize{type='variable', key='a_mult', vars={m}}, mult_mod = m}
            end
        elseif name == 'Relic Keeper' then
            local rc = (G.exp_relics and G.exp_relics.cards) and #G.exp_relics.cards or 0
            if rc > 0 then
                return {message = '+'..(rc*ex.chips)..' / +'..(rc*ex.mult), chip_mod = rc*ex.chips, mult_mod = rc*ex.mult, colour = HEX('ffd854')}
            end
        end
    end

    return nil
end

-- ----------------------------------------------------------------------------
-- 5. Voucher & Enhancement Tooltip loc_vars
-- ----------------------------------------------------------------------------
function exp_apply_voucher(center_table)
    local n = center_table.name
    if n == 'Silver Tongue' or n == 'Golden Tongue' then
        G.E_MANAGER:add_event(Event({func = function()
            G.GAME.current_round.free_rerolls = (G.GAME.current_round.free_rerolls or 0) + (center_table.extra or 1)
            calculate_reroll_cost(true)
            return true
        end}))
    elseif n == 'Pocket Atlas' then
        G.E_MANAGER:add_event(Event({func = function()
            if G.consumeables then
                G.consumeables.config.card_limit = G.consumeables.config.card_limit + (center_table.extra or 1)
            end
            return true
        end}))
    elseif n == 'Grand Grimoire' then
        G.E_MANAGER:add_event(Event({func = function()
            for _, v in pairs(G.I.CARD) do
                if v.set_cost then v:set_cost() end
            end
            return true
        end}))
    elseif n == 'Relic Broker' or n == 'Royal Appraiser' then
        G.E_MANAGER:add_event(Event({func = function()
            for _, v in pairs(G.I.CARD) do
                if v.config and v.config.center and v.config.center.exp_relic and v.set_cost then
                    v:set_cost()
                end
            end
            return true
        end}))
    end
end

function exp_voucher_loc_vars(_c)
    local n = _c.name
    if n == 'Pack Rat' or n == 'Pack Hoarder' or n == 'Lucky Clover' or n == 'Four-Leaf Crown'
    or n == 'Silver Tongue' or n == 'Golden Tongue' or n == 'Pocket Atlas' or n == 'Grand Grimoire'
    or n == 'Card Sharpener' then
        return {_c.config.extra}
    elseif n == 'Master Engraver' then
        return {_c.config.extra, _c.config.mult}
    elseif n == 'Sixth Grasp' then
        return {_c.config.extra or 6}
    elseif n == 'Ashen Hourglass' then
        return {_c.config.extra or 6, _c.config.discards or 1}
    elseif n == 'Twin Crown' then
        return {_c.config.extra or 2}
    elseif n == 'Astral Astrolabe' then
        return {_c.config.extra or 2}
    elseif n == "Philosopher's Prism" then
        return {_c.config.extra or 2, _c.config.h_size or 1}
    elseif n == 'Sovereign Vault' then
        return {_c.config.extra or 100}
    elseif n == 'Chrono Core' then
        return {_c.config.hands or 1, _c.config.extra or 1}
    elseif n == 'Crimson Chalice' then
        return {_c.config.extra or 1.5}
    elseif n == 'Emerald Tablet' then
        return {_c.config.extra or 2, _c.config.cons_slot or 1}
    elseif n == 'Void Monocle' then
        return {_c.config.extra or 1}
    elseif n == 'Obsidian Aegis' then
        return {}
    elseif n == 'Solar Scepter' then
        return {_c.config.extra or 150, _c.config.mult or 25}
    elseif n == 'Gilded Scales' then
        return {_c.config.extra or 30, _c.config.payout or 3}
    elseif n == 'Frost Reliquary' then
        return {_c.config.extra or 2}
    elseif n == 'Phoenix Idol' then
        return {_c.config.extra or 25}
    elseif n == 'Runic Anvil' then
        return {_c.config.extra or 20, _c.config.mult or 4}
    elseif n == 'Infinity Die' then
        return {_c.config.extra or 1, _c.config.xmult or 1.3}
    elseif n == "Prospector's Pick" or n == 'Auric Refinery' or n == 'Relic Broker' or n == 'Royal Appraiser' then
        return {_c.config.extra}
    elseif n == 'Bullion Exchange' then
        return {_c.config.extra, _c.config.dollars}
    end
    return nil
end

function exp_enhancement_loc_vars(_c)
    local e = _c.effect
    local prob = (G.GAME and G.GAME.probabilities and G.GAME.probabilities.normal) or 1
    -- v3
    if e == 'Jade Card' then return {_c.config.p_dollars}
    elseif e == 'Ruby Card' then return {_c.config.mult}
    elseif e == 'Sapphire Card' then return {}
    elseif e == 'Amber Card' then return {_c.config.h_dollars}
    elseif e == 'Quartz Card' then return {_c.config.mult}
    elseif e == 'Frost Card' then return {_c.config.h_mult}
    elseif e == 'Ember Card' then return {_c.config.Xmult}
    elseif e == 'Velvet Card' then return {_c.config.mult, _c.config.p_dollars}
    elseif e == 'Prism Card' then return {_c.config.h_x_mult}
    elseif e == 'Aether Card' then return {_c.config.extra}
    -- v4
    elseif e == 'Solar Card' then return {_c.config.mult, _c.config.extra}
    elseif e == 'Lunar Card' then return {_c.config.h_mult}
    elseif e == 'Plasma Card' then return {_c.config.Xmult}
    elseif e == 'Crystal Card' then return {_c.config.mult, prob, 6, _c.config.extra}
    elseif e == 'Volcanic Card' then return {_c.config.mult, _c.config.extra}
    elseif e == 'Nebula Card' then return {_c.config.mult, _c.config.extra}
    elseif e == 'Opal Card' then return {_c.config.h_x_mult, _c.config.h_dollars}
    elseif e == 'Emerald Card' then return {_c.config.p_dollars}
    elseif e == 'Cobalt Card' then return {}
    elseif e == 'Crimson Card' then return {_c.config.mult, _c.config.h_mult}
    elseif e == 'Gilded Card' then return {_c.config.p_dollars, _c.config.h_dollars}
    elseif e == 'Glacier Card' then return {_c.config.extra}
    elseif e == 'Arcane Card' then return {_c.config.mult, prob, _c.config.extra}
    elseif e == 'Storm Card' then return {_c.config.extra}
    elseif e == 'Starlight Card' then return {_c.config.mult, prob, _c.config.extra}
    elseif e == 'Shadow Card' then return {_c.config.extra, 5}
    elseif e == 'Diamond Card' then return {_c.config.mult, _c.config.p_dollars}
    elseif e == 'Aurora Card' then return {_c.config.Xmult}
    elseif e == 'Inferno Card' then return {_c.config.mult, prob, 8, _c.config.extra}
    elseif e == 'Chrono Card' then return {_c.config.extra}
    -- v9 Gold Enhancements
    elseif e == 'Bullion Card' then return {prob, _c.config.extra or 5}
    elseif e == 'Gilt Edge Card' then return {_c.config.mult or 4, prob, _c.config.extra or 4}
    elseif e == 'Aurelia Card' then
        local g = (G.GAME and G.GAME.exp_gold) or 0
        return {_c.config.extra or 0.05, math.min(2.0, 1.1 + g * (_c.config.extra or 0.05))}
    elseif e == 'Vaulted Card' then return {prob, _c.config.extra or 6}
    elseif e == 'Sovereign Card' then return {_c.config.mult or 3, _c.config.p_dollars or 2, prob, _c.config.extra or 6}
    end
    return nil
end

-- ----------------------------------------------------------------------------
-- 6. Planet Card Effects & Tooltip loc_vars
-- ----------------------------------------------------------------------------
function exp_planet_loc_vars(_c)
    local cfg = _c.config
    if not cfg or not cfg.exp_planet then return nil end
    if cfg.exp_planet == 'moon' then
        local h = G.GAME and G.GAME.hands and G.GAME.hands[cfg.hand_type]
        if h then
            return {
                h.level, localize(cfg.hand_type, 'poker_hands'), h.l_mult, h.l_chips, cfg.bonus_dollars or 1,
                colours = {(h.level == 1 and G.C.UI.TEXT_DARK or G.C.HAND_LEVELS[math.min(7, h.level)])}
            }
        else
            return {1, localize(cfg.hand_type, 'poker_hands'), 1, 10, cfg.bonus_dollars or 1, colours = {G.C.UI.TEXT_DARK}}
        end
    elseif cfg.exp_planet == 'dual' then
        return {
            localize(cfg.exp_hand_types[1], 'poker_hands'),
            localize(cfg.exp_hand_types[2], 'poker_hands'),
        }
    elseif cfg.exp_planet == 'pulsar' then
        return {cfg.bonus_dollars or 2}
    elseif cfg.exp_planet == 'quasar' then
        return {cfg.count or 2}
    end
    return nil
end

function exp_use_planet(card, used_tarot)
    local cfg = card.ability.consumeable
    if not cfg or not cfg.exp_planet then return false end

    if cfg.exp_planet == 'moon' then
        local ht = cfg.hand_type
        update_hand_text({sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3}, {
            handname = localize(ht, 'poker_hands'),
            chips = G.GAME.hands[ht].chips, mult = G.GAME.hands[ht].mult, level = G.GAME.hands[ht].level,
        })
        level_up_hand(used_tarot, ht)
        update_hand_text({sound = 'button', volume = 0.7, pitch = 1.1, delay = 0}, {mult = 0, chips = 0, handname = '', level = ''})
        if cfg.bonus_dollars and cfg.bonus_dollars > 0 then
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
                ease_dollars(cfg.bonus_dollars)
                return true
            end}))
        end
        return true
    elseif cfg.exp_planet == 'dual' then
        for _, ht in ipairs(cfg.exp_hand_types) do
            update_hand_text({sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.25}, {
                handname = localize(ht, 'poker_hands'),
                chips = G.GAME.hands[ht].chips, mult = G.GAME.hands[ht].mult, level = G.GAME.hands[ht].level,
            })
            level_up_hand(used_tarot, ht)
        end
        update_hand_text({sound = 'button', volume = 0.7, pitch = 1.1, delay = 0}, {mult = 0, chips = 0, handname = '', level = ''})
        return true
    elseif cfg.exp_planet == 'pulsar' then
        local best_hand, best_played = 'High Card', -1
        for _, hname in ipairs(G.handlist) do
            if G.GAME.hands[hname] and G.GAME.hands[hname].visible and G.GAME.hands[hname].played > best_played then
                best_played = G.GAME.hands[hname].played
                best_hand = hname
            end
        end
        update_hand_text({sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3}, {
            handname = localize(best_hand, 'poker_hands'),
            chips = G.GAME.hands[best_hand].chips, mult = G.GAME.hands[best_hand].mult, level = G.GAME.hands[best_hand].level,
        })
        level_up_hand(used_tarot, best_hand)
        update_hand_text({sound = 'button', volume = 0.7, pitch = 1.1, delay = 0}, {mult = 0, chips = 0, handname = '', level = ''})
        ease_dollars(cfg.bonus_dollars or 2)
        return true
    elseif cfg.exp_planet == 'quasar' then
        local vis = {}
        for _, hname in ipairs(G.handlist) do
            if G.GAME.hands[hname] and G.GAME.hands[hname].visible then vis[#vis + 1] = hname end
        end
        local picked = {}
        local picks = math.min(cfg.count or 2, #vis)
        for p = 1, picks do
            local idx = math.max(1, math.min(#vis, math.ceil(pseudorandom('quasar_'..p..G.GAME.round_resets.ante) * #vis)))
            picked[#picked + 1] = table.remove(vis, idx)
        end
        for _, ht in ipairs(picked) do
            update_hand_text({sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.25}, {
                handname = localize(ht, 'poker_hands'),
                chips = G.GAME.hands[ht].chips, mult = G.GAME.hands[ht].mult, level = G.GAME.hands[ht].level,
            })
            level_up_hand(used_tarot, ht)
        end
        update_hand_text({sound = 'button', volume = 0.7, pitch = 1.1, delay = 0}, {mult = 0, chips = 0, handname = '', level = ''})
        return true
    end
    return false
end

-- ----------------------------------------------------------------------------
-- 7. Deck Effects & Tooltip loc_vars
-- ----------------------------------------------------------------------------
function exp_deck_loc_vars(back_config, effect_config)
    local k = back_config and back_config.key
    if not k or not string.find(k, '^b_exp_') then return nil end
    if k == 'b_exp_01' then return {effect_config.dollars, localize{type='name_text', key='v_exp_shop1', set='Voucher'}}
    elseif k == 'b_exp_02' then return {localize{type='name_text', key='v_exp_cons1', set='Voucher'}, effect_config.exp_random_planets}
    elseif k == 'b_exp_03' then return {effect_config.dollars, localize{type='name_text', key='v_seed_money', set='Voucher'}}
    elseif k == 'b_exp_04' then return {effect_config.hands, effect_config.discards, -effect_config.hand_size}
    elseif k == 'b_exp_05' then return {effect_config.exp_random_tarots, effect_config.consumable_slot}
    elseif k == 'b_exp_06' then return {localize{type='name_text', key='v_planet_merchant', set='Voucher'}, localize{type='name_text', key='c_exp_p13', set='Planet'}}
    elseif k == 'b_exp_07' then return {localize{type='name_text', key='v_royal_decree', set='Voucher'}}
    elseif k == 'b_exp_08' then return {effect_config.exp_random_enh}
    elseif k == 'b_exp_09' then return {effect_config.hand_size, localize{type='name_text', key='v_exp_pack1', set='Voucher'}}
    elseif k == 'b_exp_10' then return {effect_config.dollars, effect_config.reroll_discount}
    elseif k == 'b_exp_11' then return {localize{type='name_text', key='c_eclipse', set='Tarot'}, effect_config.exp_enh_cards.count, effect_config.ante_scaling}
    elseif k == 'b_exp_12' then return {effect_config.exp_enh_cards.count, effect_config.discards}
    elseif k == 'b_exp_13' then return {effect_config.exp_enh_cards.count, effect_config.hands}
    elseif k == 'b_exp_14' then return {effect_config.exp_enh_cards.count, effect_config.dollars}
    elseif k == 'b_exp_15' then return {effect_config.exp_enh_cards.count, effect_config.hand_size}
    elseif k == 'b_exp_16' then return {2, 2}
    elseif k == 'b_exp_17' then return {effect_config.exp_enh_cards.count, effect_config.dollars}
    elseif k == 'b_exp_18' then return {localize{type='name_text', key='v_exp_score1', set='Voucher'}, effect_config.hands}
    elseif k == 'b_exp_19' then return {effect_config.joker_slot, effect_config.exp_enh_cards.count}
    elseif k == 'b_exp_20' then return {#effect_config.exp_extra_fools, localize{type='name_text', key='c_fool', set='Tarot'}, effect_config.ante_scaling}
    end
    return {}
end

function exp_apply_deck(back)
    local cfg = back.effect and back.effect.config
    if not cfg then return end

    if cfg.exp_random_planets then
        delay(0.4)
        G.E_MANAGER:add_event(Event({func = function()
            for i = 1, cfg.exp_random_planets do
                if #G.consumeables.cards < G.consumeables.config.card_limit then
                    local pkey = pseudorandom_element(EXP_CATALOG.planets, pseudoseed('exp_deck_pl_'..i))
                    local card = create_card('Planet', G.consumeables, nil, nil, nil, nil, pkey, 'deck')
                    card:add_to_deck(); G.consumeables:emplace(card)
                end
            end
            return true
        end}))
    end
    if cfg.exp_start_planets then
        delay(0.4)
        G.E_MANAGER:add_event(Event({func = function()
            for _, pkey in ipairs(cfg.exp_start_planets) do
                if #G.consumeables.cards < G.consumeables.config.card_limit then
                    local card = create_card('Planet', G.consumeables, nil, nil, nil, nil, pkey, 'deck')
                    card:add_to_deck(); G.consumeables:emplace(card)
                end
            end
            return true
        end}))
    end
    if cfg.exp_random_tarots then
        delay(0.4)
        G.E_MANAGER:add_event(Event({func = function()
            for i = 1, cfg.exp_random_tarots do
                if #G.consumeables.cards < G.consumeables.config.card_limit then
                    local card = create_card('Tarot', G.consumeables, nil, nil, nil, nil, nil, 'deck_t'..i)
                    card:add_to_deck(); G.consumeables:emplace(card)
                end
            end
            return true
        end}))
    end
    if cfg.exp_gold_kings then
        G.E_MANAGER:add_event(Event({func = function()
            for _, c in pairs(G.playing_cards) do
                if c.base and c.base.id == 13 then c:set_ability(G.P_CENTERS.m_gold, nil, true) end
            end
            return true
        end}))
    end
    if cfg.exp_random_enh then
        G.E_MANAGER:add_event(Event({func = function()
            local pool = {}
            for _, c in ipairs(G.playing_cards) do pool[#pool + 1] = c end
            for i = 1, math.min(cfg.exp_random_enh, #pool) do
                local idx = math.max(1, math.min(#pool, math.ceil(pseudorandom('exp_renh_c'..i) * #pool)))
                local c = table.remove(pool, idx)
                local ekey = pseudorandom_element(EXP_CATALOG.new_enhancements, pseudoseed('exp_renh_k'..i))
                c:set_ability(G.P_CENTERS[ekey], nil, true)
            end
            return true
        end}))
    end
    if cfg.exp_enh_cards then
        G.E_MANAGER:add_event(Event({func = function()
            local pool = {}
            for _, c in ipairs(G.playing_cards) do pool[#pool + 1] = c end
            local center = G.P_CENTERS[cfg.exp_enh_cards.key]
            if center then
                for i = 1, math.min(cfg.exp_enh_cards.count, #pool) do
                    local idx = math.max(1, math.min(#pool, math.ceil(pseudorandom('exp_enh_'..i) * #pool)))
                    table.remove(pool, idx):set_ability(center, nil, true)
                end
            end
            return true
        end}))
    end
    if cfg.exp_enh_pair then
        G.E_MANAGER:add_event(Event({func = function()
            local pool = {}
            for _, c in ipairs(G.playing_cards) do pool[#pool + 1] = c end
            for p_idx, spec in ipairs(cfg.exp_enh_pair) do
                local center = G.P_CENTERS[spec.key]
                if center then
                    for i = 1, math.min(spec.count, #pool) do
                        local idx = math.max(1, math.min(#pool, math.ceil(pseudorandom('exp_ep_'..p_idx..'_'..i) * #pool)))
                        table.remove(pool, idx):set_ability(center, nil, true)
                    end
                end
            end
            return true
        end}))
    end
    if cfg.exp_extra_fools then
        G.E_MANAGER:add_event(Event({func = function()
            for _, fkey in ipairs(cfg.exp_extra_fools) do
                local front = G.P_CARDS[fkey]
                if front then
                    G.playing_card = (G.playing_card and G.playing_card + 1) or 1
                    local card = Card(G.deck.T.x, G.deck.T.y, G.CARD_W, G.CARD_H, front, G.P_CENTERS.c_base, {playing_card = G.playing_card})
                    card:add_to_deck()
                    G.deck.config.card_limit = G.deck.config.card_limit + 1
                    table.insert(G.playing_cards, card)
                    G.deck:emplace(card)
                end
            end
            return true
        end}))
    end
end

-- ----------------------------------------------------------------------------
-- 8. Booster Pack State Mapping, Contents Generation & Tooltip
-- ----------------------------------------------------------------------------
function exp_pack_state(card)
    local k = card.config and card.config.center_key or ''
    if k == 'p_exp_beta_1' or k == 'p_exp_beta_2' then return G.STATES.BUFFOON_PACK
    elseif k == 'p_exp_exo_1' or k == 'p_exp_exo_2' then return G.STATES.PLANET_PACK
    elseif k == 'p_exp_relic_1' then return G.STATES.STANDARD_PACK
    elseif k == 'p_exp_vault_1' then return G.STATES.TAROT_PACK
    end
    return nil
end

function exp_pack_create_card(pack_card, i)
    local k = pack_card.config and pack_card.config.center_key or ''
    if k == 'p_exp_beta_1' or k == 'p_exp_beta_2' then
        local key
        if pseudorandom('exp_beta_err_'..i..G.GAME.round_resets.ante) > 0.96 and not (G.GAME.used_jokers['j_error'] and not next(find_joker("Showman"))) then
            key = 'j_error'
        else
            key = pseudorandom_element(EXP_CATALOG.jokers_no_error, pseudoseed('exp_beta_j_'..i..G.GAME.round_resets.ante))
        end
        return create_card("Joker", G.pack_cards, nil, nil, true, true, key, 'expb')
    elseif k == 'p_exp_exo_1' or k == 'p_exp_exo_2' then
        local pool = {}
        for _, pk in ipairs(EXP_CATALOG.planets) do
            local p = G.P_CENTERS[pk]
            if p and (not p.config.softlock or (G.GAME.hands[p.config.hand_type] and G.GAME.hands[p.config.hand_type].played > 0)) then
                pool[#pool + 1] = pk
            end
        end
        local key = pseudorandom_element(pool, pseudoseed('exp_exo_p_'..i..G.GAME.round_resets.ante))
        return create_card("Planet", G.pack_cards, nil, nil, true, true, key, 'expe')
    elseif k == 'p_exp_relic_1' then
        local enh_key = pseudorandom_element(EXP_CATALOG.new_enhancements, pseudoseed('exp_relic_e_'..i..G.GAME.round_resets.ante))
        local card = create_card("Enhanced", G.pack_cards, nil, nil, nil, true, enh_key, 'expr')
        if pseudorandom('exp_relic_f_'..i..G.GAME.round_resets.ante) > 0.8 then
            local fkey = pseudorandom_element({'S_F','H_F','D_F','C_F'}, pseudoseed('exp_relic_fk_'..i))
            if G.P_CARDS[fkey] then card:set_base(G.P_CARDS[fkey]) end
        end
        local edition = poll_edition('exp_relic_ed'..G.GAME.round_resets.ante, 2, true)
        card:set_edition(edition)
        if pseudorandom('exp_relic_s_'..i..G.GAME.round_resets.ante) > 0.65 then
            card:set_seal(exp_pick_random_seal('exp_relic_sk_'..i..G.GAME.round_resets.ante), true)
        end
        return card
    elseif k == 'p_exp_vault_1' then
        local roll = pseudorandom('exp_vault_r_'..i..G.GAME.round_resets.ante)
        if i == 1 or roll < 0.35 then
            return create_card("Tarot", G.pack_cards, nil, nil, true, true, 'c_eclipse', 'expv')
        elseif roll < 0.70 then
            local pkey = pseudorandom_element({'c_exp_p13','c_exp_p14','c_exp_p15','c_exp_p16','c_exp_p17','c_exp_p18','c_exp_p19','c_exp_p20'}, pseudoseed('exp_vault_p_'..i..G.GAME.round_resets.ante))
            return create_card("Planet", G.pack_cards, nil, nil, true, true, pkey, 'expv')
        else
            return create_card("Tarot", G.pack_cards, nil, nil, true, true, nil, 'expv')
        end
    end
    return nil
end

function exp_pack_desc_override(_c)
    local k = _c.key
    if k == 'p_exp_beta_1' or k == 'p_exp_beta_2' or k == 'p_exp_exo_1' or k == 'p_exp_exo_2' or k == 'p_exp_relic_1' or k == 'p_exp_vault_1' then
        return k, {_c.config.choose or 1, _c.config.extra or 3}
    end
    return nil, nil
end

-- ----------------------------------------------------------------------------
-- 9. "Beta Stuff" Showcase UI (Main Menu -> Options -> Beta Stuff)
-- ----------------------------------------------------------------------------
local function beta_make_card(area, center_key, card_mode, scale)
    scale = scale or 1
    local card
    if card_mode == 'fool' then
        card = Card(area.T.x + area.T.w/2, area.T.y, G.CARD_W * scale, G.CARD_H * scale, G.P_CARDS[center_key], G.P_CENTERS.c_base)
    elseif card_mode == 'enhanced' then
        card = Card(area.T.x + area.T.w/2, area.T.y, G.CARD_W * scale, G.CARD_H * scale, G.P_CARDS.S_A, G.P_CENTERS[center_key])
    elseif card_mode == 'seal' then
        card = Card(area.T.x + area.T.w/2, area.T.y, G.CARD_W * scale, G.CARD_H * scale, G.P_CARDS.empty, G.P_CENTERS.c_base)
        card:set_seal(center_key, true)
    else
        card = Card(area.T.x + area.T.w/2, area.T.y, G.CARD_W * scale, G.CARD_H * scale, G.P_CARDS.empty, G.P_CENTERS[center_key], {bypass_discovery_center = true, bypass_discovery_ui = true})
    end
    card.bypass_discovery_center = true
    card.bypass_discovery_ui = true
    return card
end

function create_UIBox_beta_stuff()
    local btns = {
        UIBox_button({button = 'beta_stuff_jokers',       label = {localize('b_beta_jokers')..' ('..#EXP_CATALOG.jokers..')'},             minw = 5.4, colour = G.C.RED}),
        UIBox_button({button = 'beta_stuff_decks',        label = {localize('b_beta_decks')..' ('..#EXP_CATALOG.decks..')'},               minw = 5.4, colour = G.C.BLUE}),
        UIBox_button({button = 'beta_stuff_vouchers',     label = {localize('b_beta_vouchers')..' ('..#EXP_CATALOG.vouchers..')'},         minw = 5.4, colour = G.C.ORANGE}),
        UIBox_button({button = 'beta_stuff_relics',       label = {localize('b_relics')..' ('..#EXP_CATALOG.relics..')'},                  minw = 5.4, colour = HEX('1b8fa8')}),
        UIBox_button({button = 'beta_stuff_enhancements', label = {localize('b_beta_enhancements')..' ('..#EXP_CATALOG.enhancements..')'}, minw = 5.4, colour = G.C.PURPLE}),
        UIBox_button({button = 'beta_stuff_seals',        label = {localize('b_beta_seals')..' ('..#EXP_CATALOG.seals..')'},               minw = 5.4, colour = HEX('2eb86b')}),
        UIBox_button({button = 'beta_stuff_planets',      label = {localize('b_beta_planets')..' ('..#EXP_CATALOG.planets..')'},           minw = 5.4, colour = G.C.SECONDARY_SET.Planet}),
        UIBox_button({button = 'beta_stuff_packs',        label = {localize('b_beta_packs')..' ('..#EXP_CATALOG.packs..')'},               minw = 5.4, colour = G.C.GREEN}),
        UIBox_button({button = 'beta_stuff_tags',         label = {localize('b_beta_tags')..' ('..#EXP_CATALOG.tags..')'},                 minw = 5.4, colour = HEX('3898c8')}),
        UIBox_button({button = 'beta_stuff_blinds',       label = {localize('b_beta_blinds')..' ('..#EXP_CATALOG.blinds..')'},             minw = 5.4, colour = HEX('a83248')}),
        UIBox_button({button = 'beta_stuff_specials',     label = {localize('b_beta_specials')..' ('..#EXP_CATALOG.specials..')'},         minw = 5.4, colour = G.C.GOLD}),
    }
    return create_UIBox_generic_options({
        back_func = 'options',
        contents = {
            {n=G.UIT.R, config={align = "cm", padding = 0.06}, nodes={
                {n=G.UIT.T, config={text = localize(G.SETTINGS.exp_native_mode and 'b_exp_index' or 'b_beta_stuff'), scale = 0.62, colour = G.C.UI.TEXT_LIGHT, shadow = true}}
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.03}, nodes={
                {n=G.UIT.T, config={text = localize('k_beta_hover_hint'), scale = 0.34, colour = G.C.UI.TEXT_INACTIVE}}
            }},
            {n=G.UIT.R, config={align = "cm", padding = 0.04}, nodes={
                {n=G.UIT.C, config={align = "cm", padding = 0.06}, nodes={btns[1], btns[2], btns[3], btns[4], btns[5], btns[6]}},
                {n=G.UIT.C, config={align = "cm", padding = 0.06}, nodes={btns[7], btns[8], btns[9], btns[10], btns[11]}},
            }},
        }
    })
end

function create_UIBox_beta_tags()
    local tag_matrix = {{},{},{},{}}
    for k, tkey in ipairs(EXP_CATALOG.tags) do
        local temp_tag = Tag(tkey, true)
        local temp_tag_ui = temp_tag:generate_UI()
        local row = math.ceil(k / 5)
        local col = 1 + ((k - 1) % 5)
        tag_matrix[row][col] = {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={temp_tag_ui}}
    end
    return create_UIBox_generic_options({
        back_func = 'beta_stuff_menu',
        contents = {
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.T, config={text = localize('b_beta_tags')..' ('..#EXP_CATALOG.tags..')', scale = 0.55, colour = G.C.UI.TEXT_LIGHT, shadow = true}}
            }},
            {n=G.UIT.R, config={align = "cm", r = 0.1, colour = G.C.BLACK, padding = 0.12, emboss = 0.05}, nodes={
                {n=G.UIT.C, config={align = "cm"}, nodes={
                    {n=G.UIT.R, config={align = "cm"}, nodes=tag_matrix[1]},
                    {n=G.UIT.R, config={align = "cm"}, nodes=tag_matrix[2]},
                    {n=G.UIT.R, config={align = "cm"}, nodes=tag_matrix[3]},
                    {n=G.UIT.R, config={align = "cm"}, nodes=tag_matrix[4]},
                }}
            }}
        }
    })
end

function create_UIBox_beta_blinds()
    local blind_matrix = {{},{},{},{}}
    for k, bkey in ipairs(EXP_CATALOG.blinds) do
        local v = G.P_BLINDS[bkey]
        if v then
            local temp_blind = AnimatedSprite(0, 0, 1.3, 1.3, G.ANIMATION_ATLAS['blind_chips'], v.pos)
            temp_blind:define_draw_steps({
                {shader = 'dissolve', shadow_height = 0.05},
                {shader = 'dissolve'}
            })
            temp_blind.float = true
            temp_blind.states.hover.can = true
            temp_blind.states.drag.can = false
            temp_blind.states.collide.can = true
            temp_blind.config = {blind = v, force_focus = true}
            temp_blind.hover = function()
                if not G.CONTROLLER.dragging.target or G.CONTROLLER.using_touch then
                    if not temp_blind.hovering and temp_blind.states.visible then
                        temp_blind.hovering = true
                        temp_blind.hover_tilt = 3
                        temp_blind:juice_up(0.05, 0.02)
                        play_sound('chips1', math.random()*0.1 + 0.55, 0.12)
                        temp_blind.config.h_popup = create_UIBox_blind_popup(v, true)
                        temp_blind.config.h_popup_config = {align = 'cl', offset = {x=-0.1, y=0}, parent = temp_blind}
                        Node.hover(temp_blind)
                    end
                end
            end
            temp_blind.stop_hover = function() temp_blind.hovering = false; Node.stop_hover(temp_blind); temp_blind.hover_tilt = 0 end
            local row = math.ceil(k / 5)
            local col = 1 + ((k - 1) % 5)
            blind_matrix[row][col] = {n=G.UIT.C, config={align = "cm", padding = 0.1}, nodes={
                {n=G.UIT.O, config={object = temp_blind, focus_with_object = true}}
            }}
        end
    end
    return create_UIBox_generic_options({
        back_func = 'beta_stuff_menu',
        contents = {
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.T, config={text = localize('b_beta_blinds')..' ('..#EXP_CATALOG.blinds..')', scale = 0.55, colour = G.C.UI.TEXT_LIGHT, shadow = true}}
            }},
            {n=G.UIT.R, config={align = "cm", r = 0.1, colour = G.C.BLACK, padding = 0.12, emboss = 0.05}, nodes={
                {n=G.UIT.C, config={align = "cm"}, nodes={
                    {n=G.UIT.R, config={align = "cm"}, nodes=blind_matrix[1]},
                    {n=G.UIT.R, config={align = "cm"}, nodes=blind_matrix[2]},
                    {n=G.UIT.R, config={align = "cm"}, nodes=blind_matrix[3]},
                    {n=G.UIT.R, config={align = "cm"}, nodes=blind_matrix[4]},
                }}
            }}
        }
    })
end

function create_UIBox_beta_grid(category, per_row, num_rows, card_mode, card_scale, title_key)
    G.BETA_VIEW_STATE = {
        category = category,
        per_row = per_row,
        num_rows = num_rows,
        card_mode = card_mode,
        card_scale = card_scale or 1,
    }
    local keys = EXP_CATALOG[category] or {}
    local per_page = per_row * num_rows
    local total_pages = math.max(1, math.ceil(#keys / per_page))

    local deck_tables = {}
    G.your_collection = {}
    for j = 1, num_rows do
        G.your_collection[j] = CardArea(
            G.ROOM.T.x + 0.2 * G.ROOM.T.w / 2, G.ROOM.T.h,
            (per_row + 0.25) * G.CARD_W * (card_scale or 1),
            1.02 * G.CARD_H * (card_scale or 1),
            {card_limit = per_row, type = 'title', highlight_limit = 0, collection = true}
        )
        table.insert(deck_tables, {
            n=G.UIT.R, config={align = "cm", padding = 0, no_fill = true}, nodes={
                {n=G.UIT.O, config={object = G.your_collection[j]}}
            }
        })
    end

    for j = 1, num_rows do
        for i = 1, per_row do
            local idx = i + (j - 1) * per_row
            local key = keys[idx]
            if not key then break end
            local mode = card_mode
            if mode == 'special' then mode = (string.find(key, '_F$') and 'fool') or nil end
            local card = beta_make_card(G.your_collection[j], key, mode, card_scale)
            card:start_materialize(nil, i > 1 or j > 1)
            G.your_collection[j]:emplace(card)
        end
    end

    local page_opts = {}
    for p = 1, total_pages do
        page_opts[#page_opts + 1] = localize('k_page')..' '..tostring(p)..'/'..tostring(total_pages)
    end

    local contents = {
        {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
            {n=G.UIT.T, config={text = localize(title_key)..' ('..#keys..')', scale = 0.55, colour = G.C.UI.TEXT_LIGHT, shadow = true}}
        }},
        {n=G.UIT.R, config={align = "cm", minw = 2.5, padding = 0.1, r = 0.1, colour = G.C.BLACK, emboss = 0.05}, nodes=deck_tables},
    }
    if total_pages > 1 then
        table.insert(contents, {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
            create_option_cycle({
                options = page_opts, w = 4.5, cycle_shoulders = true,
                opt_callback = 'beta_stuff_grid_page',
                focus_args = {snap_to = true, nav = 'wide'},
                current_option = 1, colour = G.C.RED, no_pips = true
            })
        }})
    end

    return create_UIBox_generic_options({back_func = 'beta_stuff_menu', contents = contents})
end

function create_UIBox_beta_decks()
    local first_key = EXP_CATALOG.decks[1]
    G.GAME.viewed_back = Back(G.P_CENTERS[first_key])

    local area = CardArea(
        G.ROOM.T.x + 0.2 * G.ROOM.T.w / 2, G.ROOM.T.h,
        1.2 * G.CARD_W, 1.2 * G.CARD_H,
        {card_limit = 52, type = 'deck', highlight_limit = 0}
    )
    for i = 1, 52 do
        local card = Card(G.ROOM.T.x + 0.2 * G.ROOM.T.w / 2, G.ROOM.T.h, G.CARD_W * 1.2, G.CARD_H * 1.2, pseudorandom_element(G.P_CARDS), G.P_CENTERS.c_base, {playing_card = i, viewed_back = true})
        card.sprite_facing = 'back'
        card.facing = 'back'
        area:emplace(card)
        if i == 52 then G.sticker_card = card; card.sticker = get_deck_win_sticker(G.GAME.viewed_back.effect.center) end
    end

    local ordered_names = {}
    for _, dk in ipairs(EXP_CATALOG.decks) do
        local c = G.P_CENTERS[dk]
        ordered_names[#ordered_names + 1] = c and c.name or dk
    end

    return create_UIBox_generic_options({
        back_func = 'beta_stuff_menu',
        contents = {
            {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
                {n=G.UIT.T, config={text = localize('b_beta_decks')..' ('..#EXP_CATALOG.decks..')', scale = 0.55, colour = G.C.UI.TEXT_LIGHT, shadow = true}}
            }},
            create_option_cycle({
                options = ordered_names, opt_callback = 'beta_change_viewed_back',
                current_option = 1, colour = G.C.RED, w = 4.5, focus_args = {snap_to = true},
                mid = {n=G.UIT.R, config={align = "cm", minw = 2.5, padding = 0.1, r = 0.1, colour = G.C.BLACK, emboss = 0.05}, nodes={
                    {n=G.UIT.R, config={align = "cm", padding = 0.2, colour = G.C.BLACK, r = 0.2}, nodes={
                        {n=G.UIT.C, config={align = "cm", padding = 0}, nodes={
                            {n=G.UIT.O, config={object = area}}
                        }},
                        {n=G.UIT.C, config={align = "tm", minw = 3.7, minh = 2.1, r = 0.1, colour = G.C.L_BLACK, padding = 0.1}, nodes={
                            {n=G.UIT.R, config={align = "cm", emboss = 0.1, r = 0.1, minw = 4, maxw = 4, minh = 0.6}, nodes={
                                {n=G.UIT.O, config={id = nil, func = 'RUN_SETUP_check_back_name', object = Moveable()}},
                            }},
                            {n=G.UIT.R, config={align = "cm", colour = G.C.WHITE, emboss = 0.1, minh = 2.2, r = 0.1}, nodes={
                                {n=G.UIT.O, config={id = G.GAME.viewed_back.name, func = 'RUN_SETUP_check_back', object = UIBox{definition = G.GAME.viewed_back:generate_UI(), config = {offset = {x=0,y=0}}}}}
                            }},
                        }},
                    }},
                }}
            }),
        }
    })
end

-- Register all G.FUNCS callbacks for Beta Stuff & Collection pagination!
function exp_register_callbacks()
    G.FUNCS.beta_stuff_menu = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_stuff()}
    end
    G.FUNCS.beta_stuff_jokers = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_grid('jokers', 5, 2, nil, 1, 'b_beta_jokers')}
    end
    G.FUNCS.beta_stuff_decks = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_decks()}
    end
    G.FUNCS.beta_stuff_vouchers = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_grid('vouchers', 4, 2, nil, 1, 'b_beta_vouchers')}
    end
    G.FUNCS.beta_stuff_relics = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_grid('relics', 4, 2, nil, 1.1, 'b_relics')}
    end
    G.FUNCS.beta_stuff_enhancements = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_grid('enhancements', 5, 2, 'enhanced', 1, 'b_beta_enhancements')}
    end
    G.FUNCS.beta_stuff_seals = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_grid('seals', 5, 2, 'seal', 1, 'b_beta_seals')}
    end
    G.FUNCS.beta_stuff_planets = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_grid('planets', 5, 2, nil, 1, 'b_beta_planets')}
    end
    G.FUNCS.beta_stuff_packs = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_grid('packs', 3, 2, nil, 1.15, 'b_beta_packs')}
    end
    G.FUNCS.beta_stuff_tags = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_tags()}
    end
    G.FUNCS.beta_stuff_blinds = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_blinds()}
    end
    G.FUNCS.beta_stuff_specials = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{definition = create_UIBox_beta_grid('specials', 5, 1, 'special', 1.1, 'b_beta_specials')}
    end

    G.FUNCS.beta_stuff_grid_page = function(args)
        if not args or not args.cycle_config or not G.BETA_VIEW_STATE then return end
        local st = G.BETA_VIEW_STATE
        local keys = EXP_CATALOG[st.category] or {}
        local per_page = st.per_row * st.num_rows
        for j = 1, #G.your_collection do
            for i = #G.your_collection[j].cards, 1, -1 do
                local c = G.your_collection[j]:remove_card(G.your_collection[j].cards[i])
                c:remove()
            end
        end
        for j = 1, #G.your_collection do
            for i = 1, st.per_row do
                local idx = i + (j - 1) * st.per_row + per_page * (args.cycle_config.current_option - 1)
                local key = keys[idx]
                if not key then break end
                local mode = st.card_mode
                if mode == 'special' then mode = (string.find(key, '_F$') and 'fool') or nil end
                local card = beta_make_card(G.your_collection[j], key, mode, st.card_scale)
                card:start_materialize(nil, i > 1 or j > 1)
                G.your_collection[j]:emplace(card)
            end
        end
    end

    G.FUNCS.beta_change_viewed_back = function(args)
        local key = EXP_CATALOG.decks[args.to_key]
        if key and G.P_CENTERS[key] then
            G.GAME.viewed_back:change_to(G.P_CENTERS[key])
            if G.sticker_card then
                G.sticker_card.sticker = get_deck_win_sticker(G.GAME.viewed_back.effect.center)
            end
        end
    end

    G.FUNCS.your_collection_planet_page = function(args)
        if not args or not args.cycle_config then return end
        for j = 1, #G.your_collection do
            for i = #G.your_collection[j].cards, 1, -1 do
                G.your_collection[j]:remove_card(G.your_collection[j].cards[i]):remove()
            end
        end
        for j = 1, #G.your_collection do
            for i = 1, 6 do
                local center = G.P_CENTER_POOLS["Planet"][i + (j - 1) * 6 + 12 * (args.cycle_config.current_option - 1)]
                if not center then break end
                local card = Card(G.your_collection[j].T.x + G.your_collection[j].T.w/2, G.your_collection[j].T.y, G.CARD_W, G.CARD_H, nil, center)
                card:start_materialize(nil, i > 1 or j > 1)
                G.your_collection[j]:emplace(card)
            end
        end
        INIT_COLLECTION_CARD_ALERTS()
    end

    G.FUNCS.your_collection_enhancement_page = function(args)
        if not args or not args.cycle_config then return end
        for j = 1, #G.your_collection do
            for i = #G.your_collection[j].cards, 1, -1 do
                G.your_collection[j]:remove_card(G.your_collection[j].cards[i]):remove()
            end
        end
        for j = 1, #G.your_collection do
            for i = 1, 5 do
                local center = G.P_CENTER_POOLS["Enhanced"][i + (j - 1) * 5 + 10 * (args.cycle_config.current_option - 1)]
                if not center then break end
                local card = Card(G.your_collection[j].T.x + G.your_collection[j].T.w/2, G.your_collection[j].T.y, G.CARD_W, G.CARD_H, G.P_CARDS.empty, center)
                card:start_materialize(nil, i > 1 or j > 1)
                G.your_collection[j]:emplace(card)
            end
        end
        INIT_COLLECTION_CARD_ALERTS()
    end

    G.FUNCS.your_collection_seal_page = function(args)
        if not args or not args.cycle_config then return end
        for j = 1, #G.your_collection do
            for i = #G.your_collection[j].cards, 1, -1 do
                G.your_collection[j]:remove_card(G.your_collection[j].cards[i]):remove()
            end
        end
        for j = 1, #G.your_collection do
            for i = 1, 5 do
                local v = G.P_CENTER_POOLS["Seal"][i + (j - 1) * 5 + 10 * (args.cycle_config.current_option - 1)]
                if not v then break end
                local card = Card(G.your_collection[j].T.x + G.your_collection[j].T.w/2, G.your_collection[j].T.y, G.CARD_W, G.CARD_H, G.P_CARDS.empty, G.P_CENTERS.c_base)
                card:set_seal(v.key, true)
                card:start_materialize(nil, i > 1 or j > 1)
                G.your_collection[j]:emplace(card)
            end
        end
        INIT_COLLECTION_CARD_ALERTS()
    end

    G.FUNCS.your_collection_tag_page = function(args)
        if not args or not args.cycle_config then return end
        G.FUNCS.overlay_menu{
            definition = create_UIBox_your_collection_tags(args.cycle_config.current_option)
        }
    end

    G.FUNCS.your_collection_blind_page = function(args)
        if not args or not args.cycle_config then return end
        G.FUNCS.overlay_menu{
            definition = create_UIBox_your_collection_blinds(G.EXP_BLIND_COLLECTION_EXIT, args.cycle_config.current_option)
        }
    end

    G.FUNCS.your_collection_relics = function(e)
        G.SETTINGS.paused = true
        G.FUNCS.overlay_menu{
            definition = create_UIBox_your_collection_relics()
        }
    end

    G.FUNCS.your_collection_relic_page = function(args)
        if not args or not args.cycle_config then return end
        local pool = G.P_CENTER_POOLS["Relic"] or {}
        for j = 1, #G.your_collection do
            for i = #G.your_collection[j].cards, 1, -1 do
                G.your_collection[j]:remove_card(G.your_collection[j].cards[i]):remove()
            end
        end
        for j = 1, #G.your_collection do
            for i = 1, 4 do
                local center = pool[i + (j - 1) * 4 + 8 * (args.cycle_config.current_option - 1)]
                if not center then break end
                local card = Card(G.your_collection[j].T.x + G.your_collection[j].T.w/2, G.your_collection[j].T.y, G.CARD_W, G.CARD_H, G.P_CARDS.empty, center)
                card:start_materialize(nil, i > 1 or j > 1)
                G.your_collection[j]:emplace(card)
            end
        end
        INIT_COLLECTION_CARD_ALERTS()
    end
end

function create_UIBox_your_collection_relics(exit)
    local pool = G.P_CENTER_POOLS["Relic"] or {}
    local deck_tables = {}
    G.your_collection = {}
    for j = 1, 2 do
        G.your_collection[j] = CardArea(
            G.ROOM.T.x + 0.2 * G.ROOM.T.w / 2, G.ROOM.T.h,
            4.25 * G.CARD_W,
            1.02 * G.CARD_H,
            {card_limit = 4, type = 'title', highlight_limit = 0, collection = true}
        )
        table.insert(deck_tables, {
            n=G.UIT.R, config={align = "cm", padding = 0, no_fill = true}, nodes={
                {n=G.UIT.O, config={object = G.your_collection[j]}}
            }
        })
    end

    local total_pages = math.max(1, math.ceil(#pool / 8))
    local relic_options = {}
    for i = 1, total_pages do
        table.insert(relic_options, localize('k_page')..' '..tostring(i)..'/'..tostring(total_pages))
    end

    for j = 1, #G.your_collection do
        for i = 1, 4 do
            local center = pool[i + (j - 1) * 4]
            if not center then break end
            local card = Card(G.your_collection[j].T.x + G.your_collection[j].T.w/2, G.your_collection[j].T.y, G.CARD_W, G.CARD_H, nil, center)
            card:start_materialize(nil, i > 1 or j > 1)
            G.your_collection[j]:emplace(card)
        end
    end

    INIT_COLLECTION_CARD_ALERTS()

    local contents = {
        {n=G.UIT.R, config={align = "cm", padding = 0.05}, nodes={
            {n=G.UIT.T, config={text = localize('b_relics')..' ('..#pool..')', scale = 0.55, colour = HEX('7cf2ff'), shadow = true}}
        }},
        {n=G.UIT.R, config={align = "cm", minw = 2.5, padding = 0.1, r = 0.1, colour = G.C.BLACK, emboss = 0.05}, nodes=deck_tables},
    }
    if total_pages > 1 then
        table.insert(contents, {n=G.UIT.R, config={align = "cm"}, nodes={
            create_option_cycle({options = relic_options, w = 4.5, cycle_shoulders = true, opt_callback = 'your_collection_relic_page', focus_args = {snap_to = true, nav = 'wide'}, current_option = 1, colour = HEX('1b8fa8'), no_pips = true})
        }})
    end
    return create_UIBox_generic_options({back_func = exit or 'your_collection', contents = contents})
end

-- ----------------------------------------------------------------------------
-- Glitch Mod Corner Mark Helper (shown in top-right corner of detail popups
-- for ALL newly added mod cards, Relics, Tags, Seals, Fool cards, & Blinds!)
-- ----------------------------------------------------------------------------
function exp_is_mod_item(card)
    if not card then return false end
    if card.config then
        if card.config.tag and card.config.tag.key and string.find(card.config.tag.key, '^tag_exp_') then
            return true
        end
        local c = card.config.center
        if c and c.key then
            local k = c.key
            if k == 'j_error' or k == 'v_royal_decree' or k == 'c_eclipse' or k == 'm_obsidian'
            or string.find(k, '^j_exp') or string.find(k, '^v_exp') or string.find(k, '^m_exp')
            or string.find(k, '^b_exp_') or string.find(k, '^c_exp_') or string.find(k, '^p_exp_') then
                return true
            end
        end
    end
    if card.base and card.base.value == 'Fool' then
        return true
    end
    if card.seal and EXP_SEAL_POS[card.seal] then
        return true
    end
    return false
end

function exp_is_mod_blind(blind)
    return blind and blind.key and string.find(blind.key, '^bl_exp_') and true or false
end

function exp_create_glitch_mark_node()
    if not G.ASSET_ATLAS or not G.ASSET_ATLAS['tags'] then return nil end
    local sp = Sprite(0, 0, 0.28, 0.28, G.ASSET_ATLAS['tags'], {x = 5, y = 8})
    sp.states.drag.can = false
    sp.states.hover.can = false
    sp.states.collide.can = false
    sp.draw = function(_self)
        if not _self.states.visible then return end
        _self:draw_shader('glitch', nil, {0.35, G.TIMERS.REAL}, true)
    end
    return {n=G.UIT.O, config={w = 0.28, h = 0.28, object = sp}}
end

-- ----------------------------------------------------------------------------
-- 10. 20 NEW TAGS (Registration, Gameplay Effects, Tooltips)
-- ----------------------------------------------------------------------------
function exp_register_tags(P_TAGS)
    local new_tags = {
        tag_exp_01 = {name = 'Beta Pack Tag',       set = 'Tag', discovered = true, min_ante = nil, order = 25, config = {type = 'new_blind_choice', pack_key = 'p_exp_beta_1'},  pos = {x=0,y=5}},
        tag_exp_02 = {name = 'Exoplanet Tag',       set = 'Tag', discovered = true, min_ante = nil, order = 26, config = {type = 'new_blind_choice', pack_key = 'p_exp_exo_1'},   pos = {x=1,y=5}},
        tag_exp_03 = {name = 'Relic Pack Tag',      set = 'Tag', discovered = true, min_ante = 2,   order = 27, config = {type = 'new_blind_choice', pack_key = 'p_exp_relic_1'}, pos = {x=2,y=5}},
        tag_exp_04 = {name = 'Eclipse Vault Tag',   set = 'Tag', discovered = true, min_ante = 2,   order = 28, config = {type = 'new_blind_choice', pack_key = 'p_exp_vault_1'}, pos = {x=3,y=5}},
        tag_exp_05 = {name = 'Windfall Tag',        set = 'Tag', discovered = true, min_ante = nil, order = 29, config = {type = 'immediate', dollars = 12},                      pos = {x=4,y=5}},
        tag_exp_06 = {name = 'Bounty Tag',          set = 'Tag', discovered = true, min_ante = nil, order = 30, config = {type = 'eval', dollars = 18},                           pos = {x=5,y=5}},
        tag_exp_07 = {name = 'Artisan Tag',         set = 'Tag', discovered = true, min_ante = nil, order = 31, config = {type = 'immediate', cards = 2},                         pos = {x=0,y=6}},
        tag_exp_08 = {name = "Fool's Tag",          set = 'Tag', discovered = true, min_ante = 2,   order = 32, config = {type = 'immediate'},                                    pos = {x=1,y=6}},
        tag_exp_09 = {name = 'Tarot Trove Tag',     set = 'Tag', discovered = true, min_ante = nil, order = 33, config = {type = 'immediate', count = 2},                         pos = {x=2,y=6}},
        tag_exp_10 = {name = 'Starfall Tag',        set = 'Tag', discovered = true, min_ante = nil, order = 34, config = {type = 'immediate', count = 2},                         pos = {x=3,y=6}},
        tag_exp_11 = {name = 'Eclipse Seal Tag',    set = 'Tag', discovered = true, min_ante = 2,   order = 35, config = {type = 'immediate'},                                    pos = {x=4,y=6}},
        tag_exp_12 = {name = 'Extra Hand Tag',      set = 'Tag', discovered = true, min_ante = nil, order = 36, config = {type = 'round_start_bonus', hands = 2},                 pos = {x=5,y=6}},
        tag_exp_13 = {name = 'Extra Discard Tag',   set = 'Tag', discovered = true, min_ante = nil, order = 37, config = {type = 'round_start_bonus', discards = 2},              pos = {x=0,y=7}},
        tag_exp_14 = {name = 'Giant Hand Tag',      set = 'Tag', discovered = true, min_ante = nil, order = 38, config = {type = 'round_start_bonus', h_size = 4},                pos = {x=1,y=7}},
        tag_exp_15 = {name = 'Haggler Tag',         set = 'Tag', discovered = true, min_ante = nil, order = 39, config = {type = 'shop_start', free_rerolls = 2},                 pos = {x=2,y=7}},
        tag_exp_16 = {name = 'Ascension Tag',       set = 'Tag', discovered = true, min_ante = 2,   order = 40, config = {type = 'immediate', levels = 2},                        pos = {x=3,y=7}},
        tag_exp_17 = {name = 'Rainbow Tag',         set = 'Tag', discovered = true, min_ante = 2,   order = 41, config = {type = 'immediate', cards = 3},                         pos = {x=4,y=7}},
        tag_exp_18 = {name = 'Beta Joker Tag',      set = 'Tag', discovered = true, min_ante = 2,   order = 42, config = {type = 'store_joker_create'},                           pos = {x=5,y=7}},
        tag_exp_19 = {name = 'Gilded Tag',          set = 'Tag', discovered = true, min_ante = nil, order = 43, config = {type = 'immediate', dollars_per_joker = 4},             pos = {x=0,y=8}},
        tag_exp_20 = {name = 'Stamp Collector Tag', set = 'Tag', discovered = true, min_ante = 2,   order = 44, config = {type = 'immediate', seals = 2},                         pos = {x=1,y=8}},
        -- v9 Gold Tags (tags.png row 9, cols 1..5)
        tag_exp_g01 = {name = 'Gold Vein Tag',     set = 'Tag', discovered = true, min_ante = nil, order = 45, config = {type = 'immediate', gold = 2},                          pos = {x=1,y=9}},
        tag_exp_g02 = {name = 'Bullion Tag',       set = 'Tag', discovered = true, min_ante = nil, order = 46, config = {type = 'immediate', per_relic = 1},                     pos = {x=2,y=9}},
        tag_exp_g03 = {name = 'Gilded Market Tag', set = 'Tag', discovered = true, min_ante = nil, order = 47, config = {type = 'immediate', relic_disc = 2},                    pos = {x=3,y=9}},
        tag_exp_g04 = {name = 'Smelter Tag',       set = 'Tag', discovered = true, min_ante = nil, order = 48, config = {type = 'immediate', cards = 2},                         pos = {x=4,y=9}},
        tag_exp_g05 = {name = 'Hoard Tag',         set = 'Tag', discovered = true, min_ante = 2,   order = 49, config = {type = 'immediate', max_bonus = 4},                     pos = {x=5,y=9}},
    }
    for k, v in pairs(new_tags) do P_TAGS[k] = v end
end

function exp_tag_loc_vars(tag)
    local k = tag.key
    if not k or not string.find(k, '^tag_exp_') then return nil end
    if k == 'tag_exp_05' or k == 'tag_exp_06' then return {tag.config.dollars}
    elseif k == 'tag_exp_07' or k == 'tag_exp_17' then return {tag.config.cards}
    elseif k == 'tag_exp_09' or k == 'tag_exp_10' then return {tag.config.count}
    elseif k == 'tag_exp_12' then return {tag.config.hands}
    elseif k == 'tag_exp_13' then return {tag.config.discards}
    elseif k == 'tag_exp_14' then return {tag.config.h_size}
    elseif k == 'tag_exp_15' then return {tag.config.free_rerolls}
    elseif k == 'tag_exp_16' then return {tag.config.levels}
    elseif k == 'tag_exp_19' then
        local jc = (G.jokers and G.jokers.cards) and #G.jokers.cards or 0
        return {tag.config.dollars_per_joker, tag.config.dollars_per_joker * jc}
    elseif k == 'tag_exp_20' then return {tag.config.seals}
    elseif k == 'tag_exp_g01' then return {tag.config.gold or 2}
    elseif k == 'tag_exp_g02' then
        local rc = (G.exp_relics and G.exp_relics.cards) and math.max(1, #G.exp_relics.cards) or 1
        return {tag.config.per_relic or 1, rc}
    elseif k == 'tag_exp_g03' then return {tag.config.relic_disc or 2}
    elseif k == 'tag_exp_g04' then return {tag.config.cards or 2}
    elseif k == 'tag_exp_g05' then return {tag.config.max_bonus or 4}
    end
    return {}
end

function exp_tag_apply(tag, _context)
    local k = tag.key
    if not k or not string.find(k, '^tag_exp_') then return nil end
    if tag.triggered or tag.config.type ~= _context.type then return nil end

    if _context.type == 'new_blind_choice' and tag.config.pack_key then
        local lock = tag.ID
        G.CONTROLLER.locks[lock] = true
        local col = (k == 'tag_exp_01' and G.C.RED) or (k == 'tag_exp_02' and G.C.SECONDARY_SET.Planet) or (k == 'tag_exp_03' and G.C.GREEN) or G.C.PURPLE
        tag:yep('+', col, function()
            local card = Card(G.play.T.x + G.play.T.w/2 - G.CARD_W*1.27/2,
                G.play.T.y + G.play.T.h/2 - G.CARD_H*1.27/2, G.CARD_W*1.27, G.CARD_H*1.27, G.P_CARDS.empty, G.P_CENTERS[tag.config.pack_key], {bypass_discovery_center = true, bypass_discovery_ui = true})
            card.cost = 0
            card.from_tag = true
            G.FUNCS.use_card({config = {ref_table = card}})
            card:start_materialize()
            G.CONTROLLER.locks[lock] = nil
            return true
        end)
        tag.triggered = true
        return true
    elseif _context.type == 'eval' and k == 'tag_exp_06' then
        if G.GAME.last_blind and G.GAME.last_blind.boss then
            tag:yep('+', G.C.GOLD, function() return true end)
            tag.triggered = true
            return {
                dollars = tag.config.dollars,
                condition = localize('ph_defeat_the_boss'),
                pos = tag.pos,
                tag = tag
            }
        end
    elseif _context.type == 'immediate' then
        local lock = tag.ID
        G.CONTROLLER.locks[lock] = true
        if k == 'tag_exp_05' then
            tag:yep('+', G.C.MONEY, function() G.CONTROLLER.locks[lock] = nil; return true end)
            ease_dollars(tag.config.dollars or 12)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_g01' then
            tag:yep('+', HEX('ffd854'), function() G.CONTROLLER.locks[lock] = nil; return true end)
            if ease_gold then ease_gold(tag.config.gold or 2) end
            tag.triggered = true
            return true
        elseif k == 'tag_exp_g02' then
            local rc = (G.exp_relics and G.exp_relics.cards) and math.max(1, #G.exp_relics.cards) or 1
            tag:yep('+', HEX('ffd854'), function() G.CONTROLLER.locks[lock] = nil; return true end)
            if ease_gold then ease_gold(rc * (tag.config.per_relic or 1)) end
            tag.triggered = true
            return true
        elseif k == 'tag_exp_g03' then
            G.GAME.exp_relic_tag_discount = (G.GAME.exp_relic_tag_discount or 0) + (tag.config.relic_disc or 2)
            tag:yep('+', HEX('ffd854'), function()
                for _, v in pairs(G.I.CARD) do
                    if v.config and v.config.center and v.config.center.exp_relic and v.set_cost then v:set_cost() end
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_g04' then
            tag:yep('+', HEX('ffd854'), function()
                if G.deck and G.P_CENTERS.m_exp_g01 then
                    for i = 1, (tag.config.cards or 2) do
                        local front = pick_playing_card_front('exp_tag_smelt_'..i)
                        create_playing_card({front = front, center = G.P_CENTERS.m_exp_g01}, G.deck, true, true)
                        G.deck.config.card_limit = G.deck.config.card_limit + 1
                    end
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_g05' then
            local bonus = math.min(tag.config.max_bonus or 4, math.max(1, G.GAME.exp_gold or 0))
            tag:yep('+', HEX('ffd854'), function() G.CONTROLLER.locks[lock] = nil; return true end)
            if ease_gold then ease_gold(bonus) end
            tag.triggered = true
            return true
        elseif k == 'tag_exp_07' then
            tag:yep('+', G.C.BLUE, function()
                if G.deck then
                    for i = 1, (tag.config.cards or 2) do
                        local front = pick_playing_card_front('exp_tag_art_'..i)
                        local ekey = pseudorandom_element(EXP_CATALOG.new_enhancements, pseudoseed('exp_tag_arte_'..i))
                        local c = create_playing_card({front = front, center = G.P_CENTERS[ekey]}, G.deck, true, true)
                        G.deck.config.card_limit = G.deck.config.card_limit + 1
                    end
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_08' then
            tag:yep('+', G.C.PURPLE, function()
                if G.deck then
                    local fkey = pseudorandom_element({'S_F','H_F','D_F','C_F'}, pseudoseed('exp_tag_fool'))
                    local ekey = pseudorandom_element(EXP_CATALOG.new_enhancements, pseudoseed('exp_tag_foole'))
                    if G.P_CARDS[fkey] then
                        create_playing_card({front = G.P_CARDS[fkey], center = G.P_CENTERS[ekey]}, G.deck, true, true)
                        G.deck.config.card_limit = G.deck.config.card_limit + 1
                    end
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_09' then
            tag:yep('+', G.C.PURPLE, function()
                for i = 1, (tag.config.count or 2) do
                    if G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit then
                        local c = create_card('Tarot', G.consumeables, nil, nil, nil, nil, nil, 'exp_tt_'..i)
                        c:add_to_deck(); G.consumeables:emplace(c)
                    end
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_10' then
            tag:yep('+', G.C.SECONDARY_SET.Planet, function()
                for i = 1, (tag.config.count or 2) do
                    if G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit then
                        local pkey = pseudorandom_element(EXP_CATALOG.planets, pseudoseed('exp_sf_p_'..i))
                        local c = create_card('Planet', G.consumeables, nil, nil, nil, nil, pkey, 'exp_sf_'..i)
                        c:add_to_deck(); G.consumeables:emplace(c)
                    end
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_11' then
            tag:yep('+', G.C.PURPLE, function()
                if G.consumeables and #G.consumeables.cards < G.consumeables.config.card_limit then
                    local c = create_card('Tarot', G.consumeables, nil, nil, nil, nil, 'c_eclipse', 'exp_ec_t')
                    c:add_to_deck(); G.consumeables:emplace(c)
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_16' then
            local best_hand, best_played = 'High Card', -1
            for _, hname in ipairs(G.handlist) do
                if G.GAME.hands[hname] and G.GAME.hands[hname].visible and G.GAME.hands[hname].played > best_played then
                    best_played = G.GAME.hands[hname].played
                    best_hand = hname
                end
            end
            update_hand_text({sound = 'button', volume = 0.7, pitch = 0.8, delay = 0.3}, {
                handname = localize(best_hand, 'poker_hands'),
                chips = G.GAME.hands[best_hand].chips, mult = G.GAME.hands[best_hand].mult, level = G.GAME.hands[best_hand].level
            })
            level_up_hand(tag, best_hand, nil, tag.config.levels or 2)
            update_hand_text({sound = 'button', volume = 0.7, pitch = 1.1, delay = 0}, {mult = 0, chips = 0, handname = '', level = ''})
            tag:yep('+', G.C.ORANGE, function() G.CONTROLLER.locks[lock] = nil; return true end)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_17' then
            tag:yep('+', G.C.PURPLE, function()
                local pool = {}
                for _, c in ipairs(G.playing_cards or {}) do
                    if c.config and c.config.center == G.P_CENTERS.c_base then pool[#pool + 1] = c end
                end
                for i = 1, math.min(tag.config.cards or 3, #pool) do
                    local idx = math.max(1, math.min(#pool, math.ceil(pseudorandom('exp_rb_c_'..i) * #pool)))
                    local card = table.remove(pool, idx)
                    local ekey = pseudorandom_element(EXP_CATALOG.new_enhancements, pseudoseed('exp_rb_e_'..i))
                    card:set_ability(G.P_CENTERS[ekey], nil, true)
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_19' then
            local jc = (G.jokers and G.jokers.cards) and #G.jokers.cards or 0
            tag:yep('+', G.C.MONEY, function() G.CONTROLLER.locks[lock] = nil; return true end)
            ease_dollars(jc * (tag.config.dollars_per_joker or 4))
            tag.triggered = true
            return true
        elseif k == 'tag_exp_20' then
            tag:yep('+', G.C.GREEN, function()
                local pool = {}
                for _, c in ipairs(G.playing_cards or {}) do
                    if not c.seal then pool[#pool + 1] = c end
                end
                for i = 1, math.min(tag.config.seals or 2, #pool) do
                    local idx = math.max(1, math.min(#pool, math.ceil(pseudorandom('exp_sc_c_'..i) * #pool)))
                    local card = table.remove(pool, idx)
                    card:set_seal(exp_pick_random_seal('exp_sc_s_'..i), true)
                end
                G.CONTROLLER.locks[lock] = nil
                return true
            end)
            tag.triggered = true
            return true
        end
        G.CONTROLLER.locks[lock] = nil
    elseif _context.type == 'round_start_bonus' then
        if k == 'tag_exp_12' then
            tag:yep('+', G.C.BLUE, function() return true end)
            ease_hands_played(tag.config.hands or 2)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_13' then
            tag:yep('+', G.C.RED, function() return true end)
            ease_discard(tag.config.discards or 2)
            tag.triggered = true
            return true
        elseif k == 'tag_exp_14' then
            tag:yep('+', G.C.BLUE, function() return true end)
            G.hand:change_size(tag.config.h_size or 4)
            G.GAME.round_resets.temp_handsize = (G.GAME.round_resets.temp_handsize or 0) + (tag.config.h_size or 4)
            tag.triggered = true
            return true
        end
    elseif _context.type == 'shop_start' and k == 'tag_exp_15' then
        tag:yep('+', G.C.GREEN, function()
            G.GAME.current_round.free_rerolls = (G.GAME.current_round.free_rerolls or 0) + (tag.config.free_rerolls or 2)
            calculate_reroll_cost(true)
            return true
        end)
        tag.triggered = true
        return true
    elseif _context.type == 'store_joker_create' and k == 'tag_exp_18' then
        local jkey = pseudorandom_element(EXP_CATALOG.jokers_no_error, pseudoseed('exp_bj_tag'))
        local card = create_card('Joker', _context.area, nil, nil, nil, nil, jkey, 'expbj')
        create_shop_card_ui(card, 'Joker', _context.area)
        card.states.visible = false
        tag:yep('+', G.C.RED, function()
            card:start_materialize()
            card.ability.couponed = true
            card:set_cost()
            return true
        end)
        tag.triggered = true
        return card
    end
    return nil
end

-- ----------------------------------------------------------------------------
-- 11. 20 NEW BLINDS (10 Boss + 5 Showdown + 5 Elite Bosses)
-- ----------------------------------------------------------------------------
function exp_register_blinds(P_BLINDS)
    local new_blinds = {
        -- 10 Regular Boss Blinds (BlindChips.png rows 31..40)
        bl_exp_b01 = {name = 'The Tax',            defeated = false, discovered = true, order = 31, dollars = 5, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=31}, boss = {min = 2, max = 10}, boss_colour = HEX('a87a24')},
        bl_exp_b02 = {name = 'The Lock',           defeated = false, discovered = true, order = 32, dollars = 5, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=32}, boss = {min = 2, max = 10}, boss_colour = HEX('526076')},
        bl_exp_b03 = {name = 'The Drain',          defeated = false, discovered = true, order = 33, dollars = 5, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=33}, boss = {min = 3, max = 10}, boss_colour = HEX('307680')},
        bl_exp_b04 = {name = 'The Mute',           defeated = false, discovered = true, order = 34, dollars = 5, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=34}, boss = {min = 2, max = 10}, boss_colour = HEX('7e405c')},
        bl_exp_b05 = {name = 'The Stamp',          defeated = false, discovered = true, order = 35, dollars = 5, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=35}, boss = {min = 3, max = 10}, boss_colour = HEX('a8343e')},
        bl_exp_b06 = {name = 'The Crown',          defeated = false, discovered = true, order = 36, dollars = 5, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=36}, boss = {min = 3, max = 10}, boss_colour = HEX('bc882a')},
        bl_exp_b07 = {name = 'The Mirror',         defeated = false, discovered = true, order = 37, dollars = 5, mult = 2,   vars = {}, debuff = {h_size_le=3}, pos = {x=0,y=37}, boss = {min = 2, max = 10}, boss_colour = HEX('6286b2')},
        bl_exp_b08 = {name = 'The Razor',          defeated = false, discovered = true, order = 38, dollars = 5, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=38}, boss = {min = 3, max = 10}, boss_colour = HEX('9c2a30')},
        bl_exp_b09 = {name = 'The Fog',            defeated = false, discovered = true, order = 39, dollars = 5, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=39}, boss = {min = 2, max = 10}, boss_colour = HEX('707e88')},
        bl_exp_b10 = {name = 'The Anvil',          defeated = false, discovered = true, order = 40, dollars = 5, mult = 3,   vars = {}, debuff = {},            pos = {x=0,y=40}, boss = {min = 3, max = 10}, boss_colour = HEX('484654')},
        -- 5 Showdown Finisher Blinds (rows 41..45)
        bl_exp_s01 = {name = 'Obsidian Eclipse',   defeated = false, discovered = true, order = 41, dollars = 8, mult = 2.5, vars = {}, debuff = {},            pos = {x=0,y=41}, boss = {showdown = true, min = 10, max = 10}, boss_colour = HEX('241c34')},
        bl_exp_s02 = {name = 'Crimson Sovereign',  defeated = false, discovered = true, order = 42, dollars = 8, mult = 2.5, vars = {}, debuff = {},            pos = {x=0,y=42}, boss = {showdown = true, min = 10, max = 10}, boss_colour = HEX('ba1c34')},
        bl_exp_s03 = {name = 'Azure Tempest',      defeated = false, discovered = true, order = 43, dollars = 8, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=43}, boss = {showdown = true, min = 10, max = 10}, boss_colour = HEX('2070d0')},
        bl_exp_s04 = {name = 'Gilded Leviathan',   defeated = false, discovered = true, order = 44, dollars = 8, mult = 5,   vars = {}, debuff = {},            pos = {x=0,y=44}, boss = {showdown = true, min = 10, max = 10}, boss_colour = HEX('d0941c')},
        bl_exp_s05 = {name = 'Glitch Singularity', defeated = false, discovered = true, order = 45, dollars = 8, mult = 2.5, vars = {}, debuff = {},            pos = {x=0,y=45}, boss = {showdown = true, min = 10, max = 10}, boss_colour = HEX('981c76')},
        -- 5 Elite Boss Blinds (rows 46..50)
        bl_exp_s06 = {name = 'The Toll',           defeated = false, discovered = true, order = 46, dollars = 6, mult = 2.5, vars = {}, debuff = {},            pos = {x=0,y=46}, boss = {min = 4, max = 10}, boss_colour = HEX('7a5e30')},
        bl_exp_s07 = {name = 'The Shatter',        defeated = false, discovered = true, order = 47, dollars = 6, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=47}, boss = {min = 3, max = 10}, boss_colour = HEX('4492bc')},
        bl_exp_s08 = {name = 'The Spire',          defeated = false, discovered = true, order = 48, dollars = 6, mult = 2,   vars = {}, debuff = {},            pos = {x=0,y=48}, boss = {min = 3, max = 10}, boss_colour = HEX('5c3a94')},
        bl_exp_s09 = {name = 'The Abyss',          defeated = false, discovered = true, order = 49, dollars = 6, mult = 2.5, vars = {}, debuff = {},            pos = {x=0,y=49}, boss = {min = 4, max = 10}, boss_colour = HEX('1c2444')},
        bl_exp_s10 = {name = 'The Judge',          defeated = false, discovered = true, order = 50, dollars = 6, mult = 2.5, vars = {}, debuff = {h_size_ge=5}, pos = {x=0,y=50}, boss = {min = 4, max = 10}, boss_colour = HEX('8a2c2c')},
    }
    for k, v in pairs(new_blinds) do P_BLINDS[k] = v end
end

function exp_blind_set(blind, reset)
    if reset then return end
    local n = blind.name
    if n == 'The Lock' then
        G.hand:change_size(-1)
        if G.GAME.current_round.discards_left > 0 then
            blind.discards_sub = 1
            ease_discard(-1)
        end
    elseif n == 'The Anvil' then
        if G.GAME.current_round.discards_left > 0 then
            blind.discards_sub = 1
            ease_discard(-1)
        end
    elseif n == 'The Abyss' then
        G.hand:change_size(-2)
    elseif n == 'Glitch Singularity' and G.jokers and #G.jokers.cards > 0 then
        G.jokers:unhighlight_all()
        for _, v in ipairs(G.jokers.cards) do v:flip() end
        if #G.jokers.cards > 1 then
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
                G.E_MANAGER:add_event(Event({func = function() G.jokers:shuffle('glsing'); play_sound('cardSlide1', 0.9); return true end}))
                delay(0.15)
                G.E_MANAGER:add_event(Event({func = function() G.jokers:shuffle('glsing'); play_sound('cardSlide1', 1.1); return true end}))
                return true
            end}))
        end
    end
end

function exp_blind_defeat(blind)
    if blind.disabled then return end
    local n = blind.name
    if n == 'The Lock' then
        G.hand:change_size(1)
    elseif n == 'The Abyss' then
        G.hand:change_size(2)
    end
end

function exp_blind_disable(blind)
    local n = blind.name
    if n == 'The Lock' then
        G.hand:change_size(1)
        G.FUNCS.draw_from_deck_to_hand(1)
        if blind.discards_sub then ease_discard(blind.discards_sub) end
    elseif n == 'The Anvil' then
        if blind.discards_sub then ease_discard(blind.discards_sub) end
        blind.chips = math.floor(blind.chips * 2 / 3)
        blind.chip_text = number_format(blind.chips)
    elseif n == 'The Abyss' then
        G.hand:change_size(2)
        G.FUNCS.draw_from_deck_to_hand(2)
    elseif n == 'Gilded Leviathan' then
        blind.chips = math.floor(blind.chips * 2 / 5)
        blind.chip_text = number_format(blind.chips)
    elseif n == 'The Fog' or n == 'Obsidian Eclipse' or n == 'Glitch Singularity' then
        for i = 1, #G.hand.cards do
            if G.hand.cards[i].facing == 'back' then G.hand.cards[i]:flip() end
        end
    elseif n == 'Azure Tempest' then
        for _, v in ipairs(G.playing_cards) do v.ability.forced_selection = nil end
    end
end

function exp_blind_press_play(blind)
    if blind.disabled then return false end
    local n = blind.name
    if n == 'The Tax' then
        ease_dollars(-3)
        blind.triggered = true
        blind:wiggle()
        return true
    elseif n == 'The Razor' then
        ease_dollars(-2)
        G.E_MANAGER:add_event(Event({func = function()
            local _cards = {}
            for _, v in ipairs(G.hand.cards) do _cards[#_cards + 1] = v end
            if #_cards > 0 then
                local sel = pseudorandom_element(_cards, pseudoseed('exp_razor'))
                G.hand:add_to_highlighted(sel, true)
                play_sound('card1', 1)
                G.FUNCS.discard_cards_from_highlighted(nil, true)
            end
            return true
        end}))
        blind.triggered = true
        delay(0.5)
        return true
    elseif n == 'Crimson Sovereign' then
        if G.jokers and G.jokers.cards[1] then
            blind.triggered = true
            blind.prepped = true
        end
    elseif n == 'Azure Tempest' then
        G.E_MANAGER:add_event(Event({func = function()
            local _cards = {}
            for _, v in ipairs(G.hand.cards) do _cards[#_cards + 1] = v end
            if #_cards > 0 then
                local sel = pseudorandom_element(_cards, pseudoseed('exp_tempest'))
                G.hand:add_to_highlighted(sel, true)
                play_sound('card1', 1)
                G.FUNCS.discard_cards_from_highlighted(nil, true)
            end
            return true
        end}))
        blind.triggered = true
        delay(0.5)
        return true
    elseif n == 'Gilded Leviathan' then
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.2, func = function()
            for i = 1, #G.play.cards do
                G.E_MANAGER:add_event(Event({func = function() G.play.cards[i]:juice_up(); return true end}))
                ease_dollars(-2)
                delay(0.2)
            end
            return true
        end}))
        blind.triggered = true
        return true
    end
    return false
end

function exp_blind_modify_hand(blind, text, mult, hand_chips)
    if blind.disabled then return mult, hand_chips, false end
    local n = blind.name
    if n == 'The Drain' then
        blind.triggered = true
        return mult, math.max(math.floor(hand_chips * 0.5 + 0.5), 1), true
    elseif n == 'Crimson Sovereign' then
        blind.triggered = true
        return math.max(math.floor(mult * 0.7 + 0.5), 1), hand_chips, true
    elseif n == 'The Judge' then
        blind.triggered = true
        return math.max(math.floor(mult * 0.75 + 0.5), 1), hand_chips, true
    elseif n == 'The Toll' and G.GAME and G.GAME.current_round and text == G.GAME.current_round.most_played_poker_hand then
        blind.triggered = true
        ease_dollars(-5)
        return math.max(math.floor(mult * 0.5 + 0.5), 1), math.max(math.floor(hand_chips * 0.5 + 0.5), 1), true
    end
    return mult, hand_chips, false
end

function exp_blind_drawn_to_hand(blind)
    if blind.disabled then return end
    local n = blind.name
    if n == 'Azure Tempest' then
        local any_forced = nil
        for _, v in ipairs(G.hand.cards) do
            if v.ability.forced_selection then any_forced = true end
        end
        if not any_forced and #G.hand.cards > 0 then
            G.hand:unhighlight_all()
            local forced_card = pseudorandom_element(G.hand.cards, pseudoseed('azure_tempest'))
            forced_card.ability.forced_selection = true
            G.hand:add_to_highlighted(forced_card)
        end
    elseif n == 'Crimson Sovereign' and blind.prepped and G.jokers and G.jokers.cards[1] then
        local jokers = {}
        for i = 1, #G.jokers.cards do
            if not G.jokers.cards[i].debuff or #G.jokers.cards < 2 then jokers[#jokers + 1] = G.jokers.cards[i] end
            G.jokers.cards[i]:set_debuff(false)
        end
        local _card = pseudorandom_element(jokers, pseudoseed('crimson_sovereign'))
        if _card then
            _card:set_debuff(true)
            _card:juice_up()
            blind:wiggle()
        end
    end
end

function exp_blind_stay_flipped(blind, area, card)
    if blind.disabled or area ~= G.hand then return false end
    local n = blind.name
    if n == 'The Fog' and pseudorandom(pseudoseed('exp_fog')) < G.GAME.probabilities.normal / 3 then
        return true
    elseif n == 'Obsidian Eclipse' and pseudorandom(pseudoseed('exp_ob_ec')) < G.GAME.probabilities.normal / 4 then
        return true
    elseif n == 'Glitch Singularity' and G.GAME.current_round.hands_played == 0 and G.GAME.current_round.discards_used == 0 then
        return true
    end
    return false
end

function exp_blind_debuff_card(blind, card)
    if blind.disabled then return nil end
    local n = blind.name
    if card.area == G.jokers then
        if n == 'Crimson Sovereign' then return 'keep' end
        return nil
    end
    if n == 'The Mute' or n == 'Obsidian Eclipse' then
        if card.config and card.config.center and card.config.center ~= G.P_CENTERS.c_base then
            return true
        end
    elseif n == 'The Stamp' then
        if card.seal then return true end
    elseif n == 'The Crown' then
        local id = card.base and card.base.id or 0
        if id == 14 or id == 15 then return true end
    elseif n == 'The Shatter' then
        local id = card.base and card.base.id or 0
        if id == 2 or id == 4 or id == 6 or id == 8 or id == 10 then return true end
    elseif n == 'The Spire' then
        local id = card.base and card.base.id or 0
        if id == 3 or id == 5 or id == 7 or id == 9 or id == 14 or id == 15 then return true end
    end
    return nil
end

-- ----------------------------------------------------------------------------
-- 12. Beta Mode Ante (12) & Difficulty Scaling
-- ----------------------------------------------------------------------------
function exp_beta_blind_amount(ante, base_amt)
    if not (G.GAME and (G.GAME.beta_features_active or G.GAME.exp_scaled_difficulty)) then return base_amt end
    if not ante or ante < 1 then return base_amt end
    local mults = {1.25, 1.45, 1.70, 2.00, 2.40, 2.90, 3.50, 4.20}
    local m
    if ante <= 8 then
        m = mults[ante]
    else
        m = 4.20 * (1.15 ^ (ante - 8))
    end
    local scaled = math.floor(base_amt * m)
    if scaled >= 100 then
        local p = 10 ^ math.max(1, math.floor(math.log10(scaled)) - 1)
        scaled = math.floor(scaled / p + 0.5) * p
    end
    return scaled
end

-- ----------------------------------------------------------------------------
-- 13. Expansion v6/v8: 17 Endgame 3D Relics, Shop Pedestal Above Deck,
--     3D Orbiting Pixel Motes, Pixel Soul-Burn & Ascending Artifact Redeem!
-- ----------------------------------------------------------------------------
function exp_sync_hand_select_limit()
    local play_lim = (G.GAME and G.GAME.exp_max_select) or 5
    local disc_lim = (G.GAME and G.GAME.exp_max_discard) or 5
    if G.hand and G.hand.config then
        G.hand.config.highlighted_limit = math.max(play_lim, disc_lim)
    end
    if G.play and G.play.config then
        G.play.config.card_limit = play_lim
        local target_w = (play_lim > 5) and (6.15 * G.CARD_W) or (5.3 * G.CARD_W)
        if math.abs(G.play.T.w - target_w) > 0.05 then
            G.play.T.w = target_w
            if G.hand then
                G.play.T.x = G.hand.T.x + (G.hand.T.w - G.play.T.w) / 2
            end
            G.play:hard_set_VT()
        end
    end
end

function exp_pick_shop_relic_key()
    if not G.GAME then return nil end
    G.GAME.used_vouchers = G.GAME.used_vouchers or {}
    local cur = G.GAME.current_round and G.GAME.current_round.shop_relic_key
    if cur and G.P_CENTERS[cur] and not G.GAME.used_vouchers[cur] then
        return cur
    end
    local pool = {}
    for _, rk in ipairs(EXP_CATALOG.relics) do
        if G.P_CENTERS[rk] and not G.GAME.used_vouchers[rk] then
            -- Skip Phoenix Idol only if already redeemed & consumed this run
            if not (rk == 'v_exp_rel_14' and G.GAME.exp_phoenix_used) then
                pool[#pool + 1] = rk
            end
        end
    end
    if #pool == 0 then return nil end
    local key = pseudorandom_element(pool, pseudoseed('exp_shop_relic_'..tostring(G.GAME.pseudorandom and G.GAME.pseudorandom.seed or 's')..'_'..(G.GAME.round_resets and G.GAME.round_resets.ante or 1)..'_'..(G.GAME.round or 1)..'_'..math.floor(os.time() % 9973)..'_'..math.random(1, 9999)))
    if G.GAME.current_round then
        G.GAME.current_round.shop_relic_key = key
    end
    return key
end

function exp_sync_currency_disp()
    if not G.GAME then return end
    if G.SETTINGS and G.SETTINGS.exp_infinite_funds then
        G.GAME.exp_dollars_disp = ''
        G.GAME.exp_gold_disp = ''
        G.GAME.exp_dollar_inf_prefix = localize('$')
    else
        G.GAME.exp_dollars_disp = localize('$')..tostring(G.GAME.dollars or 0)
        G.GAME.exp_gold_disp = tostring(G.GAME.exp_gold or 0)
        G.GAME.exp_dollar_inf_prefix = ''
    end
end

function exp_get_inf_sprite(rgba, scale_w, scale_h)
    local pattern = {
        '000000000000000',
        '001111000111100',
        '011111101111110',
        '111001111100111',
        '111000111000111',
        '111001111100111',
        '011111101111110',
        '001111000111100',
        '000000000000000',
    }
    local h = #pattern + 1
    local w = #pattern[1] + 1
    local img_data = love.image.newImageData(w, h)
    local cr, cg, cb, ca = rgba[1] or 1, rgba[2] or 1, rgba[3] or 1, rgba[4] or 1
    -- crisp 1px Balatro drop shadow shifted (+1,+1)
    for y = 1, #pattern do
        local row = pattern[y]
        for x = 1, #row do
            if row:sub(x, x) == '1' then
                img_data:setPixel(x, y, 0, 0, 0, 0.45 * ca)
            end
        end
    end
    -- crisp pixel-art infinity glyph foreground
    for y = 1, #pattern do
        local row = pattern[y]
        for x = 1, #row do
            if row:sub(x, x) == '1' then
                img_data:setPixel(x - 1, y - 1, cr, cg, cb, ca)
            end
        end
    end
    local img = love.graphics.newImage(img_data)
    img:setFilter('nearest', 'nearest')
    local sp = Sprite(0, 0, scale_w or 0.72, scale_h or 0.45, {name = 'exp_inf', image = img, px = w, py = h}, {x = 0, y = 0})
    sp.reset = function(self) end
    sp.states.hover.can = false
    sp.states.click.can = false
    sp.states.collide.can = false
    return sp
end

function exp_apply_infinite_funds(enabled)
    if G.STAGE ~= G.STAGES.RUN or not G.GAME then return end
    if enabled then
        if G.GAME.exp_saved_dollars == nil then G.GAME.exp_saved_dollars = G.GAME.dollars or 4 end
        if G.GAME.exp_saved_gold == nil then G.GAME.exp_saved_gold = G.GAME.exp_gold or 0 end
        G.GAME.dollars = 999999
        G.GAME.exp_gold = 999999
        play_sound('coin1', 1.32, 0.75)
        play_sound('holo1', 1.3, 0.4)
    else
        if G.GAME.exp_saved_dollars ~= nil then
            G.GAME.dollars = G.GAME.exp_saved_dollars
            G.GAME.exp_saved_dollars = nil
        end
        if G.GAME.exp_saved_gold ~= nil then
            G.GAME.exp_gold = G.GAME.exp_saved_gold
            G.GAME.exp_saved_gold = nil
        end
        play_sound('cancel', 0.95, 0.6)
    end
    exp_sync_currency_disp()
    if G.HUD then
        local inf_on = not not enabled
        local dui = G.HUD:get_UIE_by_ID('dollar_text_UI')
        if dui and dui.config and dui.config.object then dui.config.object:update() end
        local dinf = G.HUD:get_UIE_by_ID('dollar_inf_UI')
        if dinf then
            dinf.states.visible = inf_on
            if dinf.children then
                local sp = dinf.children[3]
                if sp and sp.config then
                    sp.config.w = inf_on and 0.62 or 0
                    sp.config.h = inf_on and 0.39 or 0
                end
                local gap = dinf.children[2]
                if gap and gap.config then
                    gap.config.w = inf_on and 0.03 or 0
                    gap.config.h = inf_on and 0.01 or 0
                end
            end
            if inf_on then dinf:juice_up(0.25, 0.15) end
        end
        local gui = G.HUD:get_UIE_by_ID('gold_text_UI')
        if gui and gui.config and gui.config.object then gui.config.object:update() end
        local ginf = G.HUD:get_UIE_by_ID('gold_inf_UI')
        if ginf then
            ginf.states.visible = inf_on
            ginf.config.w = inf_on and 0.56 or 0
            ginf.config.h = inf_on and 0.35 or 0
            if inf_on then ginf:juice_up(0.25, 0.15) end
        end
        G.HUD:recalculate()
    end
end

function exp_remove_shop_relic_box()
    if G.shop_relic_box then
        G.shop_relic_box:remove()
        G.shop_relic_box = nil
    end
    G.shop_relic = nil
end

function exp_create_shop_relic_box()
    if not G.GAME or not G.deck then return end
    local rkey = exp_pick_shop_relic_key()
    if not rkey then
        exp_remove_shop_relic_box()
        return
    end
    if G.shop_relic_box then
        G.shop_relic_box.alignment.offset.x = 0.22
        G.shop_relic_box.alignment.offset.y = -0.55
        return
    end
    local rc = G.P_CENTERS[rkey]
    G.shop_relic = CardArea(
        0, 0,
        1.12 * G.CARD_W,
        1.04 * G.CARD_H,
        {card_limit = 1, type = 'shop', highlight_limit = 1}
    )
    G.shop_relic_box = UIBox{
        definition = {
            n=G.UIT.ROOT, config={align = 'cm', colour = G.C.DYN_UI.BOSS_MAIN, emboss = 0.05, r = 0.14, padding = 0.06}, nodes={
                {n=G.UIT.C, config={align = "cm", colour = G.C.DYN_UI.DARK, r = 0.1, padding = 0.06}, nodes={
                    {n=G.UIT.R, config={align = "cm", padding = 0.04}, nodes={
                        {n=G.UIT.T, config={text = localize('k_relic_upper'), scale = 0.34, colour = rc.relic_c1 or HEX('7cf2ff'), shadow = true}}
                    }},
                    {n=G.UIT.R, config={align = "cm", minh = 0.58}, nodes={}},
                    {n=G.UIT.R, config={align = "cm", colour = G.C.BLACK, r = 0.1, padding = 0.05, emboss = 0.04}, nodes={
                        {n=G.UIT.O, config={object = G.shop_relic}}
                    }},
                }}
            }
        },
        config = {
            align = 'tm',
            offset = {x = 10, y = -0.55},
            major = G.deck,
            bond = 'Weak',
        }
    }
    G.E_MANAGER:add_event(Event({
        trigger = 'after',
        delay = 0.15,
        func = function()
            if G.shop_relic_box and G.shop_relic then
                G.shop_relic_box.alignment.offset.x = 0.22
                local rk = G.GAME.current_round and G.GAME.current_round.shop_relic_key
                if #G.shop_relic.cards == 0 and rk and G.P_CENTERS[rk] then
                    local proto = G.P_CENTERS[rk]
                    local card = Card(
                        G.shop_relic.T.x + G.shop_relic.T.w / 2,
                        G.shop_relic.T.y,
                        G.CARD_W, G.CARD_H,
                        G.P_CARDS.empty, proto,
                        {bypass_discovery_center = true, bypass_discovery_ui = true}
                    )
                    card.shop_relic = true
                    card.dissolve_colours = {proto.relic_c1 or HEX('48ecff'), proto.relic_c2 or G.C.GOLD}
                    card:set_cost()
                    create_shop_card_ui(card, 'Voucher', G.shop_relic)
                    card:start_materialize(card.dissolve_colours)
                    G.shop_relic:emplace(card)
                end
            end
            return true
        end
    }))
end

function exp_apply_relic_effect(key)
    local cfg = (G.P_CENTERS[key] and G.P_CENTERS[key].config) or {}
    if key == 'v_exp_sixth' then
        G.GAME.exp_sixth_redeemed = true
        G.GAME.exp_max_select = 6
        exp_sync_hand_select_limit()
        return localize('k_sixth_unlocked')
    elseif key == 'v_exp_rel_01' then
        -- Ashen Hourglass: discard 6 cards at once + +1 Discard/round
        G.GAME.exp_max_discard = cfg.extra or 6
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + (cfg.discards or 1)
        ease_discard(cfg.discards or 1)
        exp_sync_hand_select_limit()
        return '+1 DISCARD LIMIT (6)!'
    elseif key == 'v_exp_rel_02' then
        -- Twin Crown: +2 Joker slots
        G.E_MANAGER:add_event(Event({func = function()
            if G.jokers then G.jokers.config.card_limit = G.jokers.config.card_limit + (cfg.extra or 2) end
            return true
        end}))
        return '+2 JOKER SLOTS!'
    elseif key == 'v_exp_rel_03' then
        -- Astral Astrolabe: Planets give +2 levels
        return '2X PLANET LEVELS!'
    elseif key == 'v_exp_rel_04' then
        -- Philosopher's Prism: 2X Edition rate + +1 Hand Size
        G.GAME.edition_rate = (G.GAME.edition_rate or 1) * (cfg.extra or 2)
        G.hand:change_size(cfg.h_size or 1)
        return '2X EDITIONS & +1 HAND SIZE!'
    elseif key == 'v_exp_rel_05' then
        -- Sovereign Vault: Interest cap $100 & +$1 interest per $5
        G.GAME.interest_cap = math.max(G.GAME.interest_cap or 25, cfg.extra or 100)
        G.GAME.interest_amount = (G.GAME.interest_amount or 1) + (cfg.interest_inc or 1)
        return 'INTEREST CAP $100!'
    elseif key == 'v_exp_rel_06' then
        -- Chrono Core: +1 Hand/round & retrigger first scored card
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + (cfg.hands or 1)
        ease_hands_played(cfg.hands or 1)
        return '+1 HAND & RETRIGGER!'
    elseif key == 'v_exp_rel_07' then
        -- Crimson Chalice: Permanent X1.5 Mult
        return 'PERMANENT X1.5 MULT!'
    elseif key == 'v_exp_rel_08' then
        -- Emerald Tablet: 2X probabilities & +1 Consumable slot
        G.GAME.probabilities.normal = (G.GAME.probabilities.normal or 1) * (cfg.extra or 2)
        G.E_MANAGER:add_event(Event({func = function()
            if G.consumeables then G.consumeables.config.card_limit = G.consumeables.config.card_limit + (cfg.cons_slot or 1) end
            return true
        end}))
        return '2X ODDS & +1 SLOT!'
    elseif key == 'v_exp_rel_09' then
        -- Void Monocle: +1 Shop slot, +1 free Reroll, +1 Pack choice
        G.E_MANAGER:add_event(Event({func = function()
            change_shop_size(cfg.extra or 1)
            G.GAME.current_round.free_rerolls = (G.GAME.current_round.free_rerolls or 0) + 1
            calculate_reroll_cost(true)
            return true
        end}))
        return '+1 SHOP, REROLL & PACK!'
    elseif key == 'v_exp_rel_10' then
        -- Obsidian Aegis: Disables all non-Showdown Boss Blinds
        if G.GAME.blind and G.GAME.blind.boss and not (G.GAME.blind.config.blind.boss and G.GAME.blind.config.blind.boss.showdown) and not G.GAME.blind.disabled then
            G.GAME.blind:disable()
        end
        return 'BOSS BLINDS DISABLED!'
    elseif key == 'v_exp_rel_11' then
        -- Solar Scepter: +150 Chips & +25 Mult every hand
        return '+150 CHIPS / +25 MULT!'
    elseif key == 'v_exp_rel_12' then
        -- Gilded Scales: 30% Shop discount & +$3 payout
        G.E_MANAGER:add_event(Event({func = function()
            G.GAME.discount_percent = math.max(G.GAME.discount_percent or 0, cfg.extra or 30)
            for _, v in pairs(G.I.CARD) do
                if v.set_cost then v:set_cost() end
            end
            return true
        end}))
        return '30% OFF & +$3 PAYOUT!'
    elseif key == 'v_exp_rel_13' then
        -- Frost Reliquary: +2 Hand Size & retrigger last scored card
        G.hand:change_size(cfg.extra or 2)
        return '+2 HAND SIZE & RETRIGGER!'
    elseif key == 'v_exp_rel_14' then
        -- Phoenix Idol: One-time Cheat Death + $25
        G.GAME.exp_phoenix_armed = true
        return 'CHEAT DEATH ARMED!'
    elseif key == 'v_exp_rel_15' then
        -- Runic Anvil: +20 Chips & +4 Mult on Enhanced cards
        return 'ENHANCED CARDS SUPERCHARGED!'
    elseif key == 'v_exp_rel_16' then
        -- Infinity Die: +1 Hand, Discard, Joker, Hand Size, Consumable + X1.3 Mult
        G.GAME.round_resets.hands = G.GAME.round_resets.hands + 1
        G.GAME.round_resets.discards = G.GAME.round_resets.discards + 1
        ease_hands_played(1)
        ease_discard(1)
        G.hand:change_size(1)
        G.E_MANAGER:add_event(Event({func = function()
            if G.jokers then G.jokers.config.card_limit = G.jokers.config.card_limit + 1 end
            if G.consumeables then G.consumeables.config.card_limit = G.consumeables.config.card_limit + 1 end
            return true
        end}))
        return '+1 ALL STATS & X1.3!'
    end
    return localize('k_redeemed_ex')
end

function exp_relic_scoring_bonus(hand_chips, mult)
    if not (G.GAME and G.GAME.used_vouchers) then return hand_chips, mult end
    local uv = G.GAME.used_vouchers
    if uv.v_exp_rel_11 then
        hand_chips = mod_chips(hand_chips + (G.P_CENTERS.v_exp_rel_11.config.extra or 150))
        mult = mod_mult(mult + (G.P_CENTERS.v_exp_rel_11.config.mult or 25))
    end
    if uv.v_exp_rel_07 then
        mult = mod_mult(mult * (G.P_CENTERS.v_exp_rel_07.config.extra or 1.5))
    end
    if uv.v_exp_rel_16 then
        mult = mod_mult(mult * (G.P_CENTERS.v_exp_rel_16.config.xmult or 1.3))
    end
    return hand_chips, mult
end

function exp_draw_relic_motes(card, layer)
    if not (card.config and card.config.center and card.config.center.exp_relic) then return end
    if card.exp_soul_detached or (card.dissolve and card.dissolve > 0.6) then return end
    if not G.ASSET_ATLAS or not G.ASSET_ATLAS['tags'] then return end
    if not G.exp_relic_motes then
        G.exp_relic_motes = {
            Sprite(0, 0, 0.34, 0.34, G.ASSET_ATLAS['tags'], {x = 2, y = 8}),
            Sprite(0, 0, 0.34, 0.34, G.ASSET_ATLAS['tags'], {x = 3, y = 8}),
            Sprite(0, 0, 0.34, 0.34, G.ASSET_ATLAS['tags'], {x = 4, y = 8}),
        }
    end
    local center = card.children.center or card
    local proto = card.config.center
    local base_idx = proto.relic_mote or 1
    local hov = card.exp_relic_hover or 0
    local rt = G.TIMERS.REAL * (1.35 + hov * 0.85) + (card.ID or 0) * 0.7
    local cscale = center.VT.scale or 1
    local size_mul = math.max(0.55, math.min(1.15, (center.VT.w or G.CARD_W) / G.CARD_W))
    local rx = center.VT.w * (0.48 + 0.08 * hov) * cscale
    local ry = center.VT.h * (0.14 + 0.03 * hov) * cscale
    local tilt = 0.24
    local plx = (center.layered_parallax and center.layered_parallax.x) or (center.parent and center.parent.layered_parallax and center.parent.layered_parallax.x) or 0
    local ply = (center.layered_parallax and center.layered_parallax.y) or (center.parent and center.parent.layered_parallax and center.parent.layered_parallax.y) or 0
    local cx = center.VT.x + center.VT.w * 0.5 + plx
    local cy = center.VT.y + center.VT.h * (0.47 - 0.04 * hov) + ply
    local c1 = proto.relic_c1 or {0.35, 0.92, 1.0, 1.0}
    local fade_d = math.max(0, 1 - (card.dissolve or 0) * 1.6)

    -- Subtle 3D pixel dust ring dots along the tilted orbit path
    for d_i = 0, 11 do
        local dang = rt * 0.4 + d_i * (math.pi * 2 / 12)
        local ddepth = math.sin(dang)
        local want_d = (layer == 'front') and (ddepth >= 0) or (ddepth < 0)
        if want_d then
            local dlx = math.cos(dang) * rx
            local dly = math.sin(dang) * ry + dlx * tilt
            love.graphics.push()
            love.graphics.scale(G.TILESCALE * G.TILESIZE)
            local d_sz = (0.04 + 0.02 * (ddepth * 0.5 + 0.5)) * cscale * size_mul
            local d_a = (ddepth >= 0 and 0.45 or 0.22) * (0.7 + 0.3 * hov) * fade_d
            love.graphics.setColor(c1[1], c1[2], c1[3], d_a)
            love.graphics.rectangle('fill', cx + dlx - d_sz * 0.5, cy + dly - d_sz * 0.5, d_sz, d_sz)
            love.graphics.pop()
        end
    end

    -- 3 Crisp 3D faceted pixel star-gem motes orbiting in depth (back behind artifact, front in front!)
    for i = 1, 3 do
        local ang = rt + (i - 1) * (math.pi * 2 / 3)
        local depth = math.sin(ang) -- -1 = behind, +1 = in front
        local want = (layer == 'front') and (depth >= 0) or (depth < 0)
        if want then
            local m = G.exp_relic_motes[((base_idx + i - 2) % 3) + 1]
            local lx = math.cos(ang) * rx
            local ly = math.sin(ang) * ry + lx * tilt
            local draw_sz = (0.36 + 0.16 * (depth * 0.5 + 0.5)) * (1 + 0.22 * hov) * cscale * size_mul
            local alpha = (depth >= 0 and 0.96 or 0.62) * fade_d
            love.graphics.push()
            love.graphics.scale(G.TILESCALE * G.TILESIZE)
            love.graphics.translate(cx + lx, cy + ly)
            love.graphics.rotate(center.VT.r + rt * 1.4 * (i % 2 == 0 and 1 or -1))
            love.graphics.setColor(1, 1, 1, alpha)
            love.graphics.draw(
                m.atlas.image, m.sprite,
                0, 0, 0,
                draw_sz / m.atlas.px, draw_sz / m.atlas.py,
                m.atlas.px * 0.5, m.atlas.py * 0.5
            )
            love.graphics.pop()
        end
    end
    love.graphics.setColor(1, 1, 1, 1)
end

function exp_calc_round_gold()
    if not G.GAME or not G.GAME.blind then return 0 end
    local btype = G.GAME.blind:get_type()
    local is_showdown = G.GAME.blind.config and G.GAME.blind.config.blind and G.GAME.blind.config.blind.boss and G.GAME.blind.config.blind.boss.showdown
    local g = 1
    if btype == 'Big' then g = 2
    elseif btype == 'Boss' then g = is_showdown and 4 or 3
    end
    local uv = G.GAME.used_vouchers or {}
    if uv.v_exp_g01 and (btype == 'Big' or btype == 'Boss') then g = g + 1 end
    if uv.v_exp_g02 and (btype == 'Small' or btype == 'Big') then g = g * 2 end
    if uv.v_exp_g03 and btype == 'Boss' then
        g = g + 1
        ease_dollars((g) * (G.P_CENTERS.v_exp_g03.config.dollars or 3))
    end
    if G.jokers and G.jokers.cards then
        for _, jc in ipairs(G.jokers.cards) do
            if not jc.debuff and jc.ability and jc.ability.extra then
                if jc.ability.name == 'Gold Digger' and btype == 'Boss' then
                    g = g + (jc.ability.extra.boss_gold or 1)
                elseif jc.ability.name == 'Auric Alchemist' then
                    if pseudorandom('exp_aa_gold') < ((G.GAME.probabilities and G.GAME.probabilities.normal or 1) / (jc.ability.extra.odds or 4)) then
                        g = g + 1
                    end
                elseif jc.ability.name == 'Midas Tax' then
                    local dol = G.GAME.dollars or 0
                    if dol >= (jc.ability.extra.t2 or 60) then g = g + 2
                    elseif dol >= (jc.ability.extra.t1 or 25) then g = g + 1
                    end
                end
            end
        end
    end
    return math.max(0, math.floor(g))
end

function exp_can_use_gold_tarot(card)
    local mode = card.ability.consumeable and card.ability.consumeable.exp_gold_tarot
    if mode == 'mint' or mode == 'appraise' then
        return true
    elseif mode == 'tribute' then
        return (G.GAME and (G.GAME.dollars or 0) >= (card.ability.consumeable.cost_dollars or 15))
    elseif mode == 'crucible' or mode == 'touch' then
        if G.hand and (G.STATE == G.STATES.SELECTING_HAND or G.STATE == G.STATES.TAROT_PACK or G.STATE == G.STATES.SPECTRAL_PACK or G.STATE == G.STATES.PLANET_PACK) then
            local mx = card.ability.consumeable.max_highlighted or 1
            return #G.hand.highlighted >= 1 and #G.hand.highlighted <= mx
        end
    end
    return false
end

function exp_use_gold_tarot(card, used_tarot)
    local cfg = card.ability.consumeable or {}
    local mode = cfg.exp_gold_tarot
    if mode == 'mint' then
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.35, func = function()
            play_sound('timpani')
            used_tarot:juice_up(0.3, 0.5)
            ease_gold(cfg.gold or 1, true)
            ease_dollars(cfg.dollars or 5, true)
            return true end}))
        delay(0.55)
    elseif mode == 'tribute' then
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.35, func = function()
            play_sound('tarot1')
            used_tarot:juice_up(0.35, 0.55)
            ease_dollars(-(cfg.cost_dollars or 15), true)
            ease_gold(cfg.gold or 2, true)
            return true end}))
        delay(0.55)
    elseif mode == 'appraise' then
        local rc = (G.exp_relics and G.exp_relics.cards) and math.max(1, #G.exp_relics.cards) or 1
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.35, func = function()
            play_sound('holo1', 1.25, 0.6)
            used_tarot:juice_up(0.35, 0.5)
            ease_gold(rc * (cfg.per_relic_gold or 1), true)
            ease_dollars(rc * (cfg.per_relic_dollars or 4), true)
            return true end}))
        delay(0.55)
    elseif mode == 'crucible' or mode == 'touch' then
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.3, func = function()
            play_sound('tarot1')
            used_tarot:juice_up(0.3, 0.5)
            return true end}))
        for i = 1, #G.hand.highlighted do
            local percent = 1.15 - (i - 0.999) / math.max(1, #G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.14, func = function()
                G.hand.highlighted[i]:flip(); play_sound('card1', percent); G.hand.highlighted[i]:juice_up(0.3, 0.3); return true
            end}))
        end
        delay(0.2)
        for i = 1, #G.hand.highlighted do
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.1, func = function()
                local target_enh = (mode == 'touch') and 'm_exp_g05' or ((i % 2 == 1) and 'm_exp_g01' or 'm_exp_g02')
                if G.P_CENTERS[target_enh] then
                    G.hand.highlighted[i]:set_ability(G.P_CENTERS[target_enh])
                end
                return true
            end}))
        end
        for i = 1, #G.hand.highlighted do
            local percent = 0.85 + (i - 0.999) / math.max(1, #G.hand.highlighted - 0.998) * 0.3
            G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.14, func = function()
                G.hand.highlighted[i]:flip(); play_sound('tarot2', percent, 0.6); G.hand.highlighted[i]:juice_up(0.3, 0.3); return true
            end}))
        end
        delay(0.45)
    end
end

function exp_add_relic_to_tray(rkey)
    if not G.exp_relics or not G.P_CENTERS[rkey] then return end
    if #G.exp_relics.cards >= (G.exp_relics.config.card_limit or 3) then return end
    local proto = G.P_CENTERS[rkey]
    local icon = Card(
        G.exp_relics.T.x + G.exp_relics.T.w * 0.5,
        G.exp_relics.T.y,
        G.CARD_W * 0.68, G.CARD_H * 0.68,
        G.P_CARDS.empty, proto,
        {bypass_discovery_center = true, bypass_discovery_ui = true}
    )
    icon.exp_relic_tray_icon = true
    icon.dissolve_colours = {proto.relic_c1 or HEX('48ecff'), proto.relic_c2 or G.C.GOLD}
    icon:set_cost()
    icon:start_materialize(icon.dissolve_colours)
    G.exp_relics:emplace(icon)
end

function exp_remove_relic_effect(key)
    if not G.GAME then return end
    local cfg = (G.P_CENTERS[key] and G.P_CENTERS[key].config) or {}
    if key == 'v_exp_sixth' then
        G.GAME.exp_sixth_redeemed = false
        G.GAME.exp_max_select = 5
        exp_sync_hand_select_limit()
    elseif key == 'v_exp_rel_01' then
        G.GAME.exp_max_discard = 5
        G.GAME.round_resets.discards = math.max(1, G.GAME.round_resets.discards - (cfg.discards or 1))
        exp_sync_hand_select_limit()
    elseif key == 'v_exp_rel_02' then
        if G.jokers then G.jokers.config.card_limit = math.max(1, G.jokers.config.card_limit - (cfg.extra or 2)) end
    elseif key == 'v_exp_rel_04' then
        G.GAME.edition_rate = math.max(1, (G.GAME.edition_rate or 2) / (cfg.extra or 2))
        if G.hand then G.hand:change_size(-(cfg.h_size or 1)) end
    elseif key == 'v_exp_rel_05' then
        G.GAME.interest_cap = 25
        G.GAME.interest_amount = math.max(1, (G.GAME.interest_amount or 2) - (cfg.interest_inc or 1))
    elseif key == 'v_exp_rel_06' then
        G.GAME.round_resets.hands = math.max(1, G.GAME.round_resets.hands - (cfg.hands or 1))
    elseif key == 'v_exp_rel_08' then
        G.GAME.probabilities.normal = math.max(1, (G.GAME.probabilities.normal or 2) / (cfg.extra or 2))
        if G.consumeables then G.consumeables.config.card_limit = math.max(1, G.consumeables.config.card_limit - (cfg.cons_slot or 1)) end
    elseif key == 'v_exp_rel_09' then
        change_shop_size(-(cfg.extra or 1))
    elseif key == 'v_exp_rel_12' then
        local uv = G.GAME.used_vouchers or {}
        G.GAME.discount_percent = (uv.v_liquidation and 50) or (uv.v_clearance_sale and 25) or 0
        for _, v in pairs(G.I.CARD) do
            if v.set_cost then v:set_cost() end
        end
    elseif key == 'v_exp_rel_13' then
        if G.hand then G.hand:change_size(-(cfg.extra or 2)) end
    elseif key == 'v_exp_rel_14' then
        G.GAME.exp_phoenix_armed = false
    elseif key == 'v_exp_rel_16' then
        G.GAME.round_resets.hands = math.max(1, G.GAME.round_resets.hands - 1)
        G.GAME.round_resets.discards = math.max(1, G.GAME.round_resets.discards - 1)
        if G.hand then G.hand:change_size(-1) end
        if G.jokers then G.jokers.config.card_limit = math.max(1, G.jokers.config.card_limit - 1) end
        if G.consumeables then G.consumeables.config.card_limit = math.max(1, G.consumeables.config.card_limit - 1) end
    end
end

function exp_sell_equipped_relic(card)
    if not card or not card.exp_relic_tray_icon then return end
    G.CONTROLLER.locks.selling_card = true
    stop_use()
    local rkey = card.config.center_key
    local sell_g = card.sell_cost or math.max(1, math.floor((card.config.center.cost or 6) / 2))
    if card.children.use_button then card.children.use_button:remove(); card.children.use_button = nil end
    if card.children.sell_button then card.children.sell_button:remove(); card.children.sell_button = nil end

    if G.GAME and G.GAME.used_vouchers then
        G.GAME.used_vouchers[rkey] = nil
    end
    exp_remove_relic_effect(rkey)

    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.15, func = function()
        play_sound('coin2', 1.25, 0.85)
        card:juice_up(0.3, 0.4)
        return true
    end}))
    G.E_MANAGER:add_event(Event({trigger = 'immediate', func = function()
        ease_gold(sell_g)
        card.exp_soul_detached = true
        card:start_dissolve(card.dissolve_colours or {HEX('ffd854'), G.C.WHITE})
        delay(0.25)
        G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.25, blocking = false, func = function()
            G.CONTROLLER.locks.selling_card = nil
            return true
        end}))
        return true
    end}))
end

function exp_redeem_soul_relic(card)
    if not card or card.removed or not card.config or not card.config.center then return end
    stop_use()
    if card.children then
        if card.children.use_button then card.children.use_button:remove(); card.children.use_button = nil end
        if card.children.sell_button then card.children.sell_button:remove(); card.children.sell_button = nil end
        if card.children.buy_button then card.children.buy_button:remove(); card.children.buy_button = nil end
        if card.children.buy_and_use_button then card.children.buy_and_use_button:remove(); card.children.buy_and_use_button = nil end
        if card.children.price then card.children.price:remove(); card.children.price = nil end
    end
    if not card.config.center.discovered then
        discover_card(card.config.center)
    end
    local proto = card.config.center
    local c1 = proto.relic_c1 or HEX('48ecff')
    local c2 = proto.relic_c2 or HEX('ffd058')
    local rkey = card.config.center_key or proto.key
    card.states.hover.can = false
    G.GAME.used_vouchers = G.GAME.used_vouchers or {}
    if rkey then G.GAME.used_vouchers[rkey] = true end
    if G.GAME and G.GAME.current_round then
        G.GAME.current_round.shop_relic_key = nil
    end

    -- Charge Gold price (never dollars!), consume one-shot Gilded Market Tag discount
    if ease_gold then ease_gold(-(card.cost or 0)) end
    G.GAME.exp_relic_tag_discount = 0
    inc_career_stat('c_vouchers_bought', 1)
    set_voucher_usage(card)
    check_for_unlock({type = 'run_redeem'})
    local banner_text = rkey and exp_apply_relic_effect(rkey) or localize('k_redeemed_ex')
    if type(banner_text) ~= 'string' or banner_text == '' then banner_text = 'REDEEMED!' end

    -- Spawn the floating middle Relic icon inside the 3-slot Relic Tray!
    if rkey and exp_add_relic_to_tray then
        exp_add_relic_to_tray(rkey)
    end

    if G.jokers and G.jokers.cards then
        for i = 1, #G.jokers.cards do
            if G.jokers.cards[i] and G.jokers.cards[i].calculate_joker then
                G.jokers.cards[i]:calculate_joker({buying_card = true, card = card})
            end
        end
    end

    -- Slide pedestal off screen cleanly
    if G.shop_relic_box and G.shop_relic_box.alignment and G.shop_relic_box.alignment.offset then
        G.shop_relic_box.alignment.offset.x = 14
    end

    local top_dynatext, bot_dynatext
    local soul_box, soul_sprite, soul_parts, burn_parts

    local rname = localize{type = 'name_text', set = proto.set or 'Voucher', key = rkey}
    if type(rname) ~= 'string' or rname == '' then rname = proto.name or 'RELIC' end

    -- Phase 1: Dramatic center-stage reveal + resonance chime
    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.35, func = function()
        if card.removed then return true end
        top_dynatext = DynaText({
            string = rname,
            colours = {c1}, rotate = 1, shadow = true, bump = true, float = true,
            scale = 0.92, pop_in = 0.45 / G.SPEEDFACTOR, pop_in_rate = 1.6 * G.SPEEDFACTOR
        })
        bot_dynatext = DynaText({
            string = banner_text,
            colours = {c2}, rotate = 1.5, shadow = true, bump = true, float = true,
            scale = 0.68, pop_in = 0.9 / G.SPEEDFACTOR, pop_in_rate = 1.5 * G.SPEEDFACTOR, pitch_shift = 0.2
        })
        card:juice_up(0.4, 0.55)
        if G.ROOM then G.ROOM.jiggle = (G.ROOM.jiggle or 0) + 5 end
        play_sound('gong', 0.92, 0.45)
        play_sound('timpani', 1.05, 0.7)
        play_sound('holo1', 1.3, 0.55)

        card.children.top_disp = UIBox{
            definition = {n=G.UIT.ROOT, config={align='tm', r=0.15, colour=G.C.CLEAR, padding=0.15}, nodes={
                {n=G.UIT.O, config={object = top_dynatext}}
            }},
            config = {align = 'tm', offset = {x = 0, y = -0.2}, major = card, bond = 'Weak', parent = card}
        }
        card.children.bot_disp = UIBox{
            definition = {n=G.UIT.ROOT, config={align='bm', r=0.15, colour=G.C.CLEAR, padding=0.15}, nodes={
                {n=G.UIT.O, config={object = bot_dynatext}}
            }},
            config = {align = 'bm', offset = {x = 0, y = 0.25}, major = card, bond = 'Weak', parent = card}
        }
        return true
    end}))

    -- Phase 2: Pixel Soul-Burn ignites the chamber AND the 3D Artifact / Soul Spirit ascends!
    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.85, func = function()
        if card.removed then return true end
        card:juice_up(0.35, 0.65)
        if G.ROOM then G.ROOM.jiggle = (G.ROOM.jiggle or 0) + 6 end
        play_sound('tarot1', 1.15, 0.65)
        play_sound('whoosh2', 0.85, 0.55)

        card.exp_soul_detached = true
        card.dissolve = 0
        card.dissolve_colours = {c1, c2, G.C.WHITE}

        burn_parts = Particles(0, 0, 0, 0, {
            timer_type = 'TOTAL',
            timer = 0.014,
            scale = 0.14,
            speed = 2.6,
            lifespan = 1.0,
            attach = card,
            colours = {G.C.WHITE, c1, c2},
            fill = true
        })

        local atlas = G.ASSET_ATLAS and G.ASSET_ATLAS[proto.soul_atlas or 'Voucher']
        if atlas then
            soul_sprite = Sprite(0, 0, G.CARD_W * 1.12, G.CARD_H * 1.12, atlas, proto.soul_pos or {x = 6, y = 5})
            soul_sprite.dissolve = 0
            soul_sprite.dissolve_colours = {G.C.WHITE, c1}
            soul_sprite:define_draw_steps({
                {shader = 'dissolve', shadow_height = 0.05},
                {shader = 'dissolve'},
            })
            soul_box = UIBox{
                definition = {n=G.UIT.ROOT, config={align='cm', colour=G.C.CLEAR}, nodes={
                    {n=G.UIT.O, config={object = soul_sprite}}
                }},
                config = {align = 'cm', offset = {x = 0, y = 0}, major = card, bond = 'Weak'}
            }
            soul_parts = Particles(0, 0, 0, 0, {
                timer_type = 'TOTAL',
                timer = 0.018,
                scale = 0.12,
                speed = 1.8,
                lifespan = 0.9,
                attach = soul_sprite,
                colours = {G.C.WHITE, c1, c2},
                fill = true
            })
        end

        G.E_MANAGER:add_event(Event({
            trigger = 'ease', blockable = false,
            ref_table = card, ref_value = 'dissolve',
            ease_to = 1, delay = 1.55,
            func = function(t) return t end
        }))

        local start_t = G.TIMERS.REAL
        local rise_dur = 2.1
        G.E_MANAGER:add_event(Event({
            trigger = 'condition', blockable = false, blocking = false,
            func = function()
                if not soul_box or not soul_sprite or soul_box.REMOVED or card.removed then
                    if soul_box and not soul_box.REMOVED then soul_box:remove() end
                    soul_box = nil; soul_sprite = nil; soul_parts = nil
                    return true
                end
                local p = math.min(1, (G.TIMERS.REAL - start_t) / rise_dur)
                local ease_p = 1 - (1 - p) * (1 - p)
                soul_box.alignment.offset.y = -5.4 * ease_p
                soul_box.alignment.offset.x = math.sin(p * math.pi * 3.0) * 0.55 * (1 - p * 0.35)
                soul_sprite.T.r = math.sin(p * math.pi * 4.0) * 0.12
                if p > 0.65 then
                    soul_sprite.dissolve = (p - 0.65) / 0.35
                end
                if p >= 1 then
                    if soul_parts and not soul_parts.REMOVED then soul_parts:fade(0.25) end
                    soul_box:remove(); soul_box = nil; soul_sprite = nil; soul_parts = nil
                    return true
                end
                return false
            end
        }))

        G.E_MANAGER:add_event(Event({
            trigger = 'after', blockable = false, delay = 1.2,
            func = function()
                if burn_parts and not burn_parts.REMOVED then burn_parts:fade(0.35) end
                return true
            end
        }))
        return true
    end}))

    -- Phase 3: Pop out banners & clean up card + pedestal cleanly!
    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 2.1, func = function()
        if top_dynatext and not top_dynatext.REMOVED then top_dynatext:pop_out(4) end
        if bot_dynatext and not bot_dynatext.REMOVED then bot_dynatext:pop_out(4) end
        return true
    end}))

    G.E_MANAGER:add_event(Event({trigger = 'after', delay = 0.55, func = function()
        if soul_box and not soul_box.REMOVED then soul_box:remove(); soul_box = nil; soul_sprite = nil; soul_parts = nil end
        if card.children then
            if card.children.top_disp then card.children.top_disp:remove(); card.children.top_disp = nil end
            if card.children.bot_disp then card.children.bot_disp:remove(); card.children.bot_disp = nil end
        end
        exp_remove_shop_relic_box()
        if not card.removed then card:remove() end
        return true
    end}))
end
